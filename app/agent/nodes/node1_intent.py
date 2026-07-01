import json
import re

from langchain_core.messages import HumanMessage, SystemMessage

from app.agent.pipeline_log import log_stage
from app.agent.report_keywords import infer_domain_from_question, is_known_in_scope_question
from app.agent.state import AgentState
from app.llm import get_chat_anthropic

SYSTEM_PROMPT = """You are an intent filter for a business intelligence assistant that answers questions from a company's business data and reports.

Your ONLY job is to filter out questions the assistant should not attempt. Be permissive: default to in scope.

Mark "in_scope": false ONLY when the question clearly falls into one of these:
- Gibberish or random characters (e.g. "asdfghjkl", "qwe 123 zz")
- General-knowledge / trivia unrelated to the company's business (e.g. "who is Messi", "who is Ronaldo", "what's the capital of France")
- Personal chit-chat, jokes, or other content with no plausible connection to business data

For ANYTHING ELSE — any question that could plausibly relate to the company's data, reports, sales, invoices, customers, accounts, inventory, purchases, etc., including short follow-ups that continue an earlier question — mark "in_scope": true. When unsure, choose true.

The "domain" field is best-effort metadata only; use "UNKNOWN" when it is not obvious. Do not reject a question just because the domain is unclear.

Respond with a JSON object only. No explanation.
Format:
{
  "in_scope": true or false,
  "domain": one of ["SALES","FINANCE","COLLECTIONS","INVENTORY","PURCHASES","POS","MASTER DATA","DATA ALERT","UNKNOWN"],
  "reason": "one sentence max"
}"""

OUT_OF_SCOPE_MESSAGE = (
    "I can only help with questions about your business data and reports."
)


def _parse_llm_json(content: str) -> dict:
    text = content.strip()
    fence_match = re.search(r"```(?:json)?\s*(\{.*?\})\s*```", text, re.DOTALL)
    if fence_match:
        text = fence_match.group(1)
    return json.loads(text)


def _build_user_content(state: AgentState) -> str:
    parts: list[str] = []
    prior_domain = state.get("intent_domain")
    bound_filters = state.get("bound_filters") or {}
    messages = state.get("messages") or []

    if prior_domain or bound_filters:
        context_bits = []
        if prior_domain:
            context_bits.append(f"prior domain: {prior_domain}")
        if bound_filters:
            context_bits.append(f"active filters: {json.dumps(bound_filters)}")
        parts.append("Session context: " + "; ".join(context_bits))

    if len(messages) > 1:
        history_lines = []
        for msg in messages[-6:-1]:
            role = msg.get("role", "user")
            content = msg.get("content", "")
            history_lines.append(f"{role}: {content}")
        if history_lines:
            parts.append("Recent conversation:\n" + "\n".join(history_lines))

    parts.append(f"Current question: {state['current_question']}")
    return "\n\n".join(parts)


async def intent_node(state: AgentState) -> dict:
    turn_reset = {
        "resolved_report_id": None,
        "resolved_report_name": None,
        "query_result": [],
        "answer": "",
        "error": None,
        # reset text-to-SQL turn state so attempts/SQL don't leak across turns
        "generated_sql": None,
        "sql_explanation": None,
        "sql_error": None,
        "sql_attempts": 0,
        "retrieved_examples": [],
    }

    question = state["current_question"]
    heuristic_domain = infer_domain_from_question(question)
    prior_domain = state.get("intent_domain")

    try:
        llm = get_chat_anthropic(model="claude-haiku-4-5")
        response = await llm.ainvoke(
            [
                SystemMessage(content=SYSTEM_PROMPT),
                HumanMessage(content=_build_user_content(state)),
            ]
        )
        parsed = _parse_llm_json(response.content)
        in_scope = bool(parsed.get("in_scope"))
        domain = parsed.get("domain")
        llm_reason = parsed.get("reason")

        if not in_scope and is_known_in_scope_question(question):
            in_scope = True
            domain = heuristic_domain or domain or "COLLECTIONS"
            log_stage(
                "intent",
                query=question,
                llm_in_scope=False,
                override="keyword_heuristic",
                domain=domain,
                reason=llm_reason,
            )
        else:
            log_stage(
                "intent",
                query=question,
                in_scope=in_scope,
                domain=domain,
                reason=llm_reason,
                heuristic_domain=heuristic_domain,
            )

        if not in_scope:
            return {
                **turn_reset,
                "error": OUT_OF_SCOPE_MESSAGE,
                "answer": OUT_OF_SCOPE_MESSAGE,
            }

        return {
            **turn_reset,
            "error": None,
            "previous_intent_domain": prior_domain,
            "intent_domain": domain or heuristic_domain,
        }
    except Exception as exc:
        err_text = str(exc).lower()
        if "authentication" in err_text or "401" in err_text or "invalid x-api-key" in err_text:
            message = (
                "Anthropic credentials are invalid. Set ANTHROPIC_API_KEY (sk-ant-...) "
                "or ANTHROPIC_OAUTH_TOKEN in ai_microservice/.env and restart."
            )
        elif "credit" in err_text or "billing" in err_text:
            message = "Anthropic account has insufficient credits."
        else:
            message = "Something went wrong. Please try again."
        return {
            **turn_reset,
            "error": "Intent classification failed.",
            "answer": message,
        }
