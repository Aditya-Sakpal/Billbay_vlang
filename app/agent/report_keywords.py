"""Keyword fallback when embedding search is unavailable (e.g. OpenAI quota)."""

from __future__ import annotations

# catalog report id → ERP domain
REPORT_ID_TO_DOMAIN: dict[int, str] = {
    1: "SALES",
    2: "FINANCE",
    3: "COLLECTIONS",
    4: "COLLECTIONS",
    5: "COLLECTIONS",
    6: "SALES",
    7: "SALES",
}

# (keyword phrases, catalog report id) — mirrors cs_dashboard_menu / dashboard widgets
# More specific phrases must appear before broader ones in the list.
REPORT_KEYWORD_RULES: list[tuple[tuple[str, ...], int]] = [
    (
        (
            "sales performance",
            "sales perf",
            "last 6 months",
            "monthly sales",
            "salesperson",
            "sales for",
            "sales of",
        ),
        1,
    ),
    (("gross margin", "margin analysis", "revenue by department"), 2),
    (
        (
            "outstanding invoice",
            "outstanding invoices",
            "open invoice",
            "open invoices",
            "unpaid invoice",
            "unpaid invoices",
            "amount due",
        ),
        4,
    ),
    (
        (
            "overdue account",
            "overdue accounts",
            "most common overdue",
            "overdue balance",
            "overdue balances",
            "customer aging",
            "aging summary",
            "accounts receivable",
            "account receivable",
            "receivables",
            "collections",
            "overdue",
            "aging",
            "ageing",
            "past due",
            "past-due",
            "max aging",
        ),
        3,
    ),
    (
        (
            "payment term",
            "payment terms",
            "credit term",
            "credit terms",
            "credit limit",
            "avg pay",
        ),
        5,
    ),
    (("quota", "target", "tracking against", "so invoiced"), 6),
    (("key account",), 7),
]

COLLECTIONS_QUESTION_PHRASES: tuple[str, ...] = (
    "overdue",
    "over due",
    "aging",
    "ageing",
    "past due",
    "past-due",
    "receivable",
    "receivables",
    "accounts receivable",
    "account receivable",
    "overdue account",
    "overdue accounts",
    "overdue balance",
    "overdue balances",
    "outstanding invoice",
    "outstanding invoices",
    "open invoice",
    "unpaid invoice",
    "unpaid invoices",
    "customer aging",
    "aging summary",
    "collections",
    "amount due",
    "credit term",
    "credit terms",
    "payment term",
    "payment terms",
    "credit limit",
)

COLLECTIONS_REPORT_IDS: tuple[int, ...] = (3, 4, 5)

COLLECTIONS_NO_MATCH_MESSAGE = (
    "I couldn't find an Accounts Receivable/Aging report in the available report catalog."
)


def match_report_id_by_keywords(question: str) -> int | None:
    q = question.lower()
    for phrases, report_id in REPORT_KEYWORD_RULES:
        if any(phrase in q for phrase in phrases):
            return report_id
    return None


def is_collections_question(question: str) -> bool:
    q = question.lower()
    return any(phrase in q for phrase in COLLECTIONS_QUESTION_PHRASES)


def infer_domain_from_question(question: str) -> str | None:
    report_id = match_report_id_by_keywords(question)
    if report_id is not None:
        return REPORT_ID_TO_DOMAIN.get(report_id)
    q = question.lower()
    if is_collections_question(q):
        return "COLLECTIONS"
    if any(
        term in q
        for term in ("sales performance", "sales perf", "quota", "key account", "salesperson")
    ):
        return "SALES"
    if any(term in q for term in ("gross margin", "margin analysis", "revenue by department")):
        return "FINANCE"
    if any(term in q for term in ("inventory", "stock on hand", "warehouse")):
        return "INVENTORY"
    if any(term in q for term in ("purchase", "purchasing", "procurement")):
        return "PURCHASES"
    return None


def is_known_in_scope_question(question: str) -> bool:
    return infer_domain_from_question(question) is not None
