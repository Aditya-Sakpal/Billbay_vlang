"""Grounding assets for text-to-SQL: the scoped corbi schema + few-shot example corpus.

Artifacts are generated from corbi (see data/corbi_schema_compact.txt and
data/corbi_examples.json). Loaded once and cached.
"""

import json
import re
from functools import lru_cache
from pathlib import Path

# .../ai_microservice/app/textsql/knowledge.py -> parents[2] == ai_microservice
DATA_DIR = Path(__file__).resolve().parents[2] / "data"
SCHEMA_PATH = DATA_DIR / "corbi_schema_compact.txt"
EXAMPLES_PATH = DATA_DIR / "corbi_examples.json"

_WORD_RE = re.compile(r"[a-z0-9]+")

_STOPWORDS = {
    "the", "a", "an", "of", "for", "to", "in", "on", "and", "or", "by", "is",
    "are", "was", "were", "be", "with", "as", "at", "from", "this", "that",
    "show", "me", "my", "all", "report", "list", "get", "give", "what", "which",
    "how", "many", "much", "please", "can", "you", "i", "we", "do", "does",
}

# Groups that are internal/non-business; keep as examples but rank them lower.
_LOW_PRIORITY_GROUPS = {"HIDDEN", "CONFIGURATIONS", "DATA ALERT"}


@lru_cache(maxsize=1)
def get_schema_text() -> str:
    """Compact, LLM-ready schema for the 113 reporting tables (~9.5k tokens)."""
    return SCHEMA_PATH.read_text(encoding="utf-8")


@lru_cache(maxsize=1)
def _load_reports() -> list[dict]:
    data = json.loads(EXAMPLES_PATH.read_text(encoding="utf-8"))
    return data.get("reports", [])


def _tokens(value: str) -> set[str]:
    return set(_WORD_RE.findall((value or "").lower()))


def retrieve_examples(question: str, k: int = 6) -> list[dict]:
    """Return the top-k known-good report SQLs most similar to the question.

    Lightweight keyword overlap over each report's retrieval_text (group +
    report_name + preset names) and sql_table_name. No embeddings needed.
    """
    q_tokens = _tokens(question) - _STOPWORDS
    scored: list[tuple[float, dict]] = []
    for report in _load_reports():
        cand_tokens = _tokens(report.get("retrieval_text", "")) | _tokens(
            report.get("sql_table_name", "")
        )
        score = float(len(q_tokens & cand_tokens))
        if (report.get("active") or "").upper() == "Y":
            score += 0.1
        if (report.get("group") or "").upper() in _LOW_PRIORITY_GROUPS:
            score -= 0.2
        scored.append((score, report))

    scored.sort(key=lambda pair: pair[0], reverse=True)
    top = [report for score, report in scored[:k] if score > 0]
    if not top:
        # No keyword hits: still give the model some well-formed examples.
        top = [
            report
            for report in _load_reports()
            if (report.get("active") or "").upper() == "Y"
        ][:k]
    return top


def format_examples(examples: list[dict]) -> str:
    """Render retrieved reports as commented SQL blocks for the prompt."""
    blocks: list[str] = []
    for ex in examples:
        sql = (ex.get("base_sql") or "").strip()
        if not sql:
            continue
        group = ex.get("group") or ""
        name = ex.get("report_name") or ""
        block = f"-- [{group}] {name}\n{sql}"
        after_where = (ex.get("after_where") or "").strip()
        if after_where:
            block += f"\n-- typical filter: {after_where}"
        blocks.append(block)
    return "\n\n".join(blocks)
