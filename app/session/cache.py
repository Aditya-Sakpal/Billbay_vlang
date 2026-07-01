"""Hot cache for the conversation working-set.

Uses Redis when REDIS_URL is reachable, otherwise an in-process fallback. The
cache is purely an accelerator: Postgres is the source of truth, so a cache miss
just falls through to the database in the ConversationStore.
"""

import json
import time
from typing import Any

from app.config import get_settings


class _MemoryHotCache:
    """Single-process fallback. Fine for dev / a single uvicorn worker."""

    backend = "memory"

    def __init__(self) -> None:
        self._data: dict[str, tuple[float, Any]] = {}

    def _get(self, key: str) -> Any | None:
        item = self._data.get(key)
        if item is None:
            return None
        expires_at, value = item
        if expires_at < time.monotonic():
            self._data.pop(key, None)
            return None
        return value

    def _set(self, key: str, value: Any, ttl: int) -> None:
        self._data[key] = (time.monotonic() + ttl, value)

    async def get_recent(self, conv_id: str) -> list[dict] | None:
        return self._get(f"conv:{conv_id}:messages")

    async def set_recent(self, conv_id: str, messages: list[dict], ttl: int) -> None:
        self._set(f"conv:{conv_id}:messages", list(messages), ttl)

    async def push(self, conv_id: str, message: dict, cap: int, ttl: int) -> None:
        key = f"conv:{conv_id}:messages"
        current = self._get(key) or []
        self._set(key, (current + [message])[-cap:], ttl)

    async def get_summary(self, conv_id: str) -> str | None:
        return self._get(f"conv:{conv_id}:summary")

    async def set_summary(self, conv_id: str, summary: str, ttl: int) -> None:
        self._set(f"conv:{conv_id}:summary", summary, ttl)

    async def evict(self, conv_id: str) -> None:
        self._data.pop(f"conv:{conv_id}:messages", None)
        self._data.pop(f"conv:{conv_id}:summary", None)


class _RedisHotCache:
    backend = "redis"

    def __init__(self, client: Any) -> None:
        self._r = client  # redis.asyncio client, decode_responses=True

    async def get_recent(self, conv_id: str) -> list[dict] | None:
        items = await self._r.lrange(f"conv:{conv_id}:messages", 0, -1)
        if not items:
            return None
        return [json.loads(x) for x in items]

    async def set_recent(self, conv_id: str, messages: list[dict], ttl: int) -> None:
        key = f"conv:{conv_id}:messages"
        pipe = self._r.pipeline()
        pipe.delete(key)
        if messages:
            pipe.rpush(key, *[json.dumps(m) for m in messages])
            pipe.expire(key, ttl)
        await pipe.execute()

    async def push(self, conv_id: str, message: dict, cap: int, ttl: int) -> None:
        key = f"conv:{conv_id}:messages"
        pipe = self._r.pipeline()
        pipe.rpush(key, json.dumps(message))
        pipe.ltrim(key, -cap, -1)
        pipe.expire(key, ttl)
        await pipe.execute()

    async def get_summary(self, conv_id: str) -> str | None:
        return await self._r.get(f"conv:{conv_id}:summary")

    async def set_summary(self, conv_id: str, summary: str, ttl: int) -> None:
        await self._r.set(f"conv:{conv_id}:summary", summary, ex=ttl)

    async def evict(self, conv_id: str) -> None:
        await self._r.delete(f"conv:{conv_id}:messages", f"conv:{conv_id}:summary")


_cache: Any | None = None
_initialised = False


async def get_hot_cache() -> Any:
    """Return the process-wide hot cache, choosing Redis if reachable once."""
    global _cache, _initialised
    if _initialised:
        return _cache

    _initialised = True
    url = get_settings().redis_url
    if url:
        try:
            import redis.asyncio as aredis

            client = aredis.from_url(
                url, decode_responses=True, socket_connect_timeout=2
            )
            await client.ping()
            _cache = _RedisHotCache(client)
            return _cache
        except Exception:  # noqa: BLE001 — any failure falls back to memory
            _cache = None

    _cache = _MemoryHotCache()
    return _cache
