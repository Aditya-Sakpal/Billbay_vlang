"""Safe executor for generated SQL.

Defense-in-depth on top of the read-only `bbagent` DB grant:
- single statement only
- must be a SELECT / WITH
- inject a LIMIT when absent
- per-query statement timeout (server default is unlimited)
On error, returns sql_error so the graph can route back for self-correction.
"""

import asyncio
import re

from sqlalchemy.exc import SQLAlchemyError

from app.agent.pipeline_log import log_stage
from app.agent.state import AgentState
from app.config import get_settings
from app.vcorbi import engine

_LEADING_RE = re.compile(r"^\s*(select|with)\b", re.IGNORECASE)
_LIMIT_RE = re.compile(r"\blimit\b", re.IGNORECASE)


def _validate_and_prepare(sql: str, max_rows: int) -> str:
    stmt = sql.strip().rstrip(";").strip()
    if not stmt:
        raise ValueError("empty query")
    if ";" in stmt:
        raise ValueError("multiple statements are not allowed")
    if not _LEADING_RE.match(stmt):
        raise ValueError("only SELECT queries are allowed")
    if not _LIMIT_RE.search(stmt):
        stmt = f"{stmt}\nLIMIT {max_rows}"
    return stmt


def _run_sync(sql: str, timeout_ms: int) -> list[dict]:
    # Run through the raw DBAPI cursor with NO parameter collection. mysqlclient
    # uses %-style paramstyle, so passing the SQL as a single literal (args=None)
    # keeps literal '%' (e.g. LIKE '%RMP/SG%') and ':' intact — neither is
    # mistaken for a placeholder/bindparam.
    raw = engine.raw_connection()
    try:
        cursor = raw.cursor()
        try:
            cursor.execute(f"SET SESSION max_execution_time = {int(timeout_ms)}")
            cursor.execute(sql)
            if cursor.description is None:
                return []
            columns = [col[0] for col in cursor.description]
            return [dict(zip(columns, row)) for row in cursor.fetchall()]
        finally:
            cursor.close()
    finally:
        raw.close()


async def sql_executor_node(state: AgentState) -> dict:
    settings = get_settings()
    sql = state.get("generated_sql")
    if not sql:
        return {"query_result": [], "sql_error": "no SQL to execute"}

    try:
        prepared = _validate_and_prepare(sql, settings.sql_max_rows)
    except ValueError as exc:
        log_stage("execute_sql", rejected=str(exc))
        return {"query_result": [], "sql_error": f"rejected: {exc}"}

    timeout_s = settings.sql_timeout_seconds
    try:
        rows = await asyncio.wait_for(
            asyncio.to_thread(_run_sync, prepared, timeout_s * 1000),
            timeout=timeout_s + 3,
        )
        log_stage("execute_sql", rows=len(rows), sql=prepared[:200])
        return {"query_result": rows, "sql_error": None, "generated_sql": prepared}
    except asyncio.TimeoutError:
        msg = f"query exceeded {timeout_s}s timeout"
        log_stage("execute_sql", error=msg)
        return {"query_result": [], "sql_error": msg}
    except SQLAlchemyError as exc:
        msg = str(getattr(exc, "orig", exc))[:400]
        log_stage("execute_sql", error=msg)
        return {"query_result": [], "sql_error": msg}
    except Exception as exc:  # noqa: BLE001
        msg = str(exc)[:400]
        log_stage("execute_sql", error=msg)
        return {"query_result": [], "sql_error": msg}
