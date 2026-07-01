"""Rolling conversation summary.

Keeps the last N exchanges verbatim (handled by the store) and folds anything
older into a running summary. Runs after the response is sent, so it never adds
latency to the user-facing turn.
"""

from langchain_core.messages import HumanMessage, SystemMessage

from app.agent.pipeline_log import log_stage
from app.config import get_settings
from app.llm import get_chat_anthropic
from app.session import store

SYSTEM_PROMPT = """You maintain a running summary of a conversation between a user and a business-data assistant.

Given the EXISTING SUMMARY and the NEW EARLIER TURNS that have just scrolled out of the recent window, produce an UPDATED summary.

Rules:
- Keep it concise (<= 200 words).
- Preserve key questions asked, entities/filters mentioned (customers, salespeople, dates, departments), and important findings/numbers.
- Merge the new turns into the existing summary; do not just append.
- Output ONLY the updated summary text, no preamble."""


def _llm_text(response) -> str:
    content = response.content
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        return "".join(
            b.get("text", "") if isinstance(b, dict) else str(b) for b in content
        )
    return str(content)


async def _summarize(existing: str, overflow_text: str) -> str:
    llm = get_chat_anthropic(model=get_settings().summary_model)
    human = (
        f"EXISTING SUMMARY:\n{existing or '(none yet)'}\n\n"
        f"NEW EARLIER TURNS:\n{overflow_text}\n\n"
        "Updated summary:"
    )
    response = await llm.ainvoke(
        [SystemMessage(content=SYSTEM_PROMPT), HumanMessage(content=human)]
    )
    return _llm_text(response).strip()


async def maybe_update_summary(conv_id: str) -> None:
    """Fold any newly-overflowed turns into the running summary. Safe to call
    after every turn; it no-ops until there is something beyond the window."""
    try:
        settings = get_settings()
        window = settings.session_history_exchanges * 2  # messages, not exchanges
        rows, boundary = await store.overflow_messages(conv_id, window)
        if not rows:
            return

        existing, _ = await store.get_summary_state(conv_id)
        overflow_text = "\n".join(f"{r['role']}: {r['content']}" for r in rows)
        new_summary = await _summarize(existing, overflow_text)
        await store.set_summary(conv_id, new_summary, boundary)
        log_stage(
            "summarizer",
            conversation=conv_id,
            folded=len(rows),
            through_seq=boundary,
            summary_chars=len(new_summary),
        )
    except Exception as exc:  # noqa: BLE001 — never break the request path
        log_stage("summarizer", conversation=conv_id, error=str(exc)[:200])
