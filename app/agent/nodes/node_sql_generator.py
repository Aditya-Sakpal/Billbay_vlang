"""Text-to-SQL generation node.

Replaces the old resolver+binder report-matching. Given the user question,
the scoped corbi schema (cached) and the closest known-good example queries,
Claude writes a single read-only MySQL SELECT. On a downstream execution
error the graph routes back here with the error for self-correction.
"""

import json
import re

from langchain_core.messages import HumanMessage, SystemMessage

from app.agent.pipeline_log import log_stage
from app.agent.state import AgentState
from app.config import get_settings
from app.llm import get_chat_anthropic
from app.textsql.knowledge import format_examples, get_schema_text, retrieve_examples

SYSTEM_RULES = """You are a MySQL expert. Write ONE read-only SQL query against the `corbi` database to answer the user's business question.

Rules:
- Output a SINGLE MySQL SELECT (or WITH ... SELECT). NEVER write INSERT/UPDATE/DELETE/DROP/ALTER/CREATE/REPLACE/TRUNCATE.
- Use ONLY tables and columns that appear in the SCHEMA below. Never invent table or column names.
- Prefer the pre-aggregated `bbz_*` / `rpt_*` reporting tables shown in the EXAMPLE QUERIES.
- These tables are loosely typed (dates and numbers are often stored as text/double). Copy the date-filtering, joining and aggregation patterns from the EXAMPLE QUERIES rather than trusting the declared column types.
- Always include a LIMIT of at most {max_rows} rows, unless the query is an aggregate that returns only a few rows.
- If the question cannot be answered from this schema, set "sql" to null and put a one-sentence ask in "clarification".

Respond with a JSON object ONLY, no prose:
{{"sql": "<single SELECT or null>", "explanation": "<one sentence>", "clarification": "<only if sql is null>"}}

SCHEMA (corbi, scoped to reporting tables):
"""


def _parse_llm_json(content: str) -> dict:
    text = content.strip()
    fence = re.search(r"```(?:json)?\s*(\{.*\})\s*```", text, re.DOTALL)
    if fence:
        text = fence.group(1)
    else:
        # fall back to the first {...} span
        span = re.search(r"\{.*\}", text, re.DOTALL)
        if span:
            text = span.group(0)
    return json.loads(text)


def _llm_text(response) -> str:
    content = response.content
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        return "".join(
            block.get("text", "") if isinstance(block, dict) else str(block)
            for block in content
        )
    return str(content)


def _history(state: AgentState) -> str:
    # chat.py already trims state["messages"] to the verbatim window (last N
    # exchanges + current question); everything before the current question is
    # prior context.
    messages = state.get("messages") or []
    lines = []
    for msg in messages[:-1]:
        lines.append(f"{msg.get('role', 'user')}: {msg.get('content', '')}")
    return "\n".join(lines)


def _build_human(state: AgentState, examples_text: str) -> str:
    parts = [
        "EXAMPLE QUERIES (known-good SQL written for similar questions):",
        examples_text or "(none)",
    ]

    summary = (state.get("conversation_summary") or "").strip()
    if summary:
        parts.append("CONVERSATION SUMMARY (earlier turns):\n" + summary)

    history = _history(state)
    if history:
        parts.append("Recent conversation:\n" + history)

    # self-correction context on a retry
    prior_sql = state.get("generated_sql")
    prior_error = state.get("sql_error")
    if prior_sql and prior_error:
        parts.append(
            "Your previous query FAILED. Fix it.\n"
            f"PREVIOUS SQL:\n{prior_sql}\n"
            f"ERROR:\n{prior_error}"
        )

    parts.append(f"Question: {state.get('current_question', '')}")
    return "\n\n".join(parts)


async def sql_generator_node(state: AgentState) -> dict:
    settings = get_settings()
    attempts = state.get("sql_attempts", 0) + 1
    question = state.get("current_question", "")

    examples = retrieve_examples(question, k=settings.example_top_k)
    example_names = [
        f"{e.get('group')}/{e.get('report_name')}" for e in examples
    ]

    system_content = [
        {
            "type": "text",
            "text": SYSTEM_RULES.format(max_rows=settings.sql_max_rows),
        },
        {
            # Static schema block — marked for Anthropic prompt caching so we
            # only pay the ~9.5k tokens once per cache window.
            "type": "text",
            "text": get_schema_text(),
            "cache_control": {"type": "ephemeral"},
        },
    ]

    try:
        llm = get_chat_anthropic(model=settings.text2sql_model)
        response = await llm.ainvoke(
            [
                SystemMessage(content=system_content),
                HumanMessage(content=_build_human(state, format_examples(examples))),
            ]
        )
        parsed = _parse_llm_json(_llm_text(response))
    except Exception as exc:  # noqa: BLE001
        err = str(exc).lower()
        if "authentication" in err or "401" in err or "invalid x-api-key" in err:
            answer = (
                "Anthropic credentials are invalid. Set ANTHROPIC_API_KEY (sk-ant-...) "
                "in ai_microservice/.env and restart."
            )
        else:
            answer = "I couldn't generate a query for that. Please try rephrasing."
        log_stage("generate_sql", attempt=attempts, error=str(exc)[:200])
        return {
            "generated_sql": None,
            "error": "sql_generation_failed",
            "answer": answer,
            "sql_attempts": attempts,
        }

    sql = parsed.get("sql")
    if not sql or not str(sql).strip():
        clarification = (
            parsed.get("clarification")
            or "I couldn't map that to the available data. Can you rephrase or add detail?"
        )
        log_stage("generate_sql", attempt=attempts, sql=None, clarification=clarification[:200])
        return {
            "generated_sql": None,
            "error": "no_sql",
            "answer": clarification,
            "sql_attempts": attempts,
            "retrieved_examples": example_names,
        }

    sql = str(sql).strip()
    log_stage(
        "generate_sql",
        attempt=attempts,
        examples=example_names,
        sql=sql[:300],
    )
    return {
        "generated_sql": sql,
        "sql_explanation": parsed.get("explanation"),
        "sql_attempts": attempts,
        "retrieved_examples": example_names,
        "sql_error": None,
        "error": None,
    }
