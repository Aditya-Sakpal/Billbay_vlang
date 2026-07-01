from typing import TypedDict


class AgentIdentity(TypedDict):
    session_id: str
    user_id: int
    access_level: int


class AgentState(AgentIdentity, total=False):
    messages: list[dict]
    current_question: str
    intent_domain: str | None
    previous_intent_domain: str | None
    turn_decision: str | None
    resolved_report_id: int | None
    resolved_report_name: str | None
    session_report_id: int | None
    session_report_name: str | None
    bound_filters: dict
    selected_entities: dict
    query_result: list[dict]
    answer: str
    error: str | None
    # text-to-SQL pipeline
    generated_sql: str | None
    sql_explanation: str | None
    sql_error: str | None
    sql_attempts: int
    retrieved_examples: list[str]
    # conversation memory (rolling summary of turns older than the verbatim window)
    conversation_summary: str | None
