from langgraph.graph import END, StateGraph

from app.agent.nodes.node1_intent import intent_node
from app.agent.nodes.node5_narrator import narrator_node
from app.agent.nodes.node_sql_executor import sql_executor_node
from app.agent.nodes.node_sql_generator import sql_generator_node
from app.agent.state import AgentState
from app.config import get_settings

# Text-to-SQL pipeline (replaces resolver/binder report-matching):
#   intent -> generate_sql -> execute_sql -> narrator
# execute_sql loops back to generate_sql for self-correction on a SQL error.
builder = StateGraph(AgentState)

builder.add_node("intent", intent_node)
builder.add_node("generate_sql", sql_generator_node)
builder.add_node("execute_sql", sql_executor_node)
builder.add_node("narrator", narrator_node)

builder.set_entry_point("intent")


def route_after_intent(state: AgentState) -> str:
    if state.get("error"):
        return "narrator"
    return "generate_sql"


builder.add_conditional_edges(
    "intent",
    route_after_intent,
    {"narrator": "narrator", "generate_sql": "generate_sql"},
)


def route_after_generate(state: AgentState) -> str:
    # generator sets error + answer when it cannot produce SQL (clarification)
    if state.get("error") or not state.get("generated_sql"):
        return "narrator"
    return "execute_sql"


builder.add_conditional_edges(
    "generate_sql",
    route_after_generate,
    {"narrator": "narrator", "execute_sql": "execute_sql"},
)


def route_after_execute(state: AgentState) -> str:
    settings = get_settings()
    if state.get("sql_error") and state.get("sql_attempts", 0) <= settings.sql_max_retries:
        return "generate_sql"  # self-correct
    return "narrator"


builder.add_conditional_edges(
    "execute_sql",
    route_after_execute,
    {"generate_sql": "generate_sql", "narrator": "narrator"},
)

builder.add_edge("narrator", END)

graph = builder.compile()
