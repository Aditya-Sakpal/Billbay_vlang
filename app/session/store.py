"""ConversationStore — durable conversation memory with a hot cache in front.

Write-through model: every message is persisted to Postgres (source of truth)
AND pushed to the hot cache. Reads hit the cache first, falling through to
Postgres on a miss (and warming the cache).
"""

import json
import uuid

from sqlalchemy import text

from app.config import get_settings
from app.database import AsyncSessionLocal
from app.session.cache import get_hot_cache

_SOURCE_DATA_MARKER = "\n\n**Source data:**"


def _context_content(role: str, content: str) -> str:
    """Trim assistant answers to the narrative (drop the raw data table) so
    follow-up turns don't drag big markdown tables into the prompt."""
    if role == "assistant" and _SOURCE_DATA_MARKER in content:
        return content.split(_SOURCE_DATA_MARKER, 1)[0].strip()
    return content


async def create_conversation(
    user_id: int, access_level: int, title: str | None = None
) -> str:
    conv_id = str(uuid.uuid4())
    async with AsyncSessionLocal() as s:
        await s.execute(
            text(
                "INSERT INTO conversations (id, user_id, access_level, title) "
                "VALUES (:id, :uid, :al, :title)"
            ),
            {"id": conv_id, "uid": user_id, "al": access_level, "title": title},
        )
        await s.commit()
    return conv_id


async def conversation_exists(conv_id: str) -> bool:
    async with AsyncSessionLocal() as s:
        row = await s.execute(
            text("SELECT 1 FROM conversations WHERE id = :id"), {"id": conv_id}
        )
        return row.first() is not None


async def append_message(
    conv_id: str, role: str, content: str, metadata: dict | None = None
) -> int:
    async with AsyncSessionLocal() as s:
        seq = (
            await s.execute(
                text(
                    "INSERT INTO messages (conversation_id, role, content, metadata) "
                    "VALUES (:cid, :role, :content, CAST(:meta AS jsonb)) RETURNING seq"
                ),
                {
                    "cid": conv_id,
                    "role": role,
                    "content": content,
                    "meta": json.dumps(metadata or {}),
                },
            )
        ).scalar()
        await s.execute(
            text("UPDATE conversations SET updated_at = now() WHERE id = :id"),
            {"id": conv_id},
        )
        await s.commit()

    settings = get_settings()
    cache = await get_hot_cache()
    await cache.push(
        conv_id,
        {"role": role, "content": content, "seq": seq},
        settings.session_hot_cap,
        settings.session_cache_ttl,
    )
    return seq


async def _load_tail_from_db(conv_id: str, limit: int) -> list[dict]:
    async with AsyncSessionLocal() as s:
        rows = (
            await s.execute(
                text(
                    "SELECT role, content, seq FROM messages "
                    "WHERE conversation_id = :cid ORDER BY seq DESC LIMIT :lim"
                ),
                {"cid": conv_id, "lim": limit},
            )
        ).mappings().all()
    return [
        {"role": r["role"], "content": r["content"], "seq": r["seq"]}
        for r in reversed(rows)
    ]


async def get_recent_messages(conv_id: str, limit: int) -> list[dict]:
    """Return up to `limit` most recent messages (chronological) as
    {role, content}, with assistant data-tables trimmed for context use."""
    settings = get_settings()
    cache = await get_hot_cache()

    cached = await cache.get_recent(conv_id)
    if cached is None:
        cached = await _load_tail_from_db(conv_id, settings.session_hot_cap)
        await cache.set_recent(conv_id, cached, settings.session_cache_ttl)

    window = cached[-limit:] if limit else cached
    return [
        {"role": m["role"], "content": _context_content(m["role"], m["content"])}
        for m in window
    ]


async def get_summary(conv_id: str) -> str:
    cache = await get_hot_cache()
    cached = await cache.get_summary(conv_id)
    if cached is not None:
        return cached
    async with AsyncSessionLocal() as s:
        value = (
            await s.execute(
                text("SELECT summary FROM conversations WHERE id = :id"),
                {"id": conv_id},
            )
        ).scalar()
    value = value or ""
    await cache.set_summary(conv_id, value, get_settings().session_cache_ttl)
    return value


async def get_summary_state(conv_id: str) -> tuple[str, int]:
    """(summary, summarized_through_seq) straight from Postgres."""
    async with AsyncSessionLocal() as s:
        row = (
            await s.execute(
                text(
                    "SELECT summary, summarized_through_seq "
                    "FROM conversations WHERE id = :id"
                ),
                {"id": conv_id},
            )
        ).mappings().first()
    if row is None:
        return "", 0
    return row["summary"] or "", row["summarized_through_seq"] or 0


async def set_summary(conv_id: str, summary: str, through_seq: int) -> None:
    async with AsyncSessionLocal() as s:
        await s.execute(
            text(
                "UPDATE conversations SET summary = :s, "
                "summarized_through_seq = :t, updated_at = now() WHERE id = :id"
            ),
            {"s": summary, "t": through_seq, "id": conv_id},
        )
        await s.commit()
    cache = await get_hot_cache()
    await cache.set_summary(conv_id, summary, get_settings().session_cache_ttl)


async def overflow_messages(conv_id: str, window: int) -> tuple[list[dict], int]:
    """Messages that have fallen outside the verbatim window and are not yet
    summarised. Returns (rows, boundary_seq); empty list if nothing to fold."""
    async with AsyncSessionLocal() as s:
        boundary = (
            await s.execute(
                text(
                    "SELECT seq FROM messages WHERE conversation_id = :cid "
                    "ORDER BY seq DESC LIMIT 1 OFFSET :w"
                ),
                {"cid": conv_id, "w": window},
            )
        ).scalar()
        if boundary is None:
            return [], 0

        _, through = await get_summary_state(conv_id)
        if boundary <= through:
            return [], boundary

        rows = (
            await s.execute(
                text(
                    "SELECT seq, role, content FROM messages "
                    "WHERE conversation_id = :cid AND seq > :through AND seq <= :boundary "
                    "ORDER BY seq"
                ),
                {"cid": conv_id, "through": through, "boundary": boundary},
            )
        ).mappings().all()
    return [dict(r) for r in rows], boundary


async def end_conversation(conv_id: str) -> None:
    """Mark ended and drop the hot-cache entry; durable history stays in Postgres."""
    async with AsyncSessionLocal() as s:
        await s.execute(
            text("UPDATE conversations SET status = 'ended', updated_at = now() WHERE id = :id"),
            {"id": conv_id},
        )
        await s.commit()
    cache = await get_hot_cache()
    await cache.evict(conv_id)
