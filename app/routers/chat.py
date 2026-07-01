import asyncio
import logging

from fastapi import APIRouter, Query, WebSocket, WebSocketDisconnect

from app.agent.graph import graph
from app.config import get_settings
from app.session import store, summarizer

router = APIRouter(tags=["chat"])
logger = logging.getLogger(__name__)

# keep references so fire-and-forget summary tasks aren't garbage collected
_bg_tasks: set[asyncio.Task] = set()


def _schedule(coro) -> None:
    task = asyncio.create_task(coro)
    _bg_tasks.add(task)
    task.add_done_callback(_bg_tasks.discard)


@router.websocket("/ws/chat")
async def chat_ws(
    websocket: WebSocket,
    user_id: int = Query(...),
    access_level: int = Query(...),
    conversation_id: str | None = Query(None),
) -> None:
    await websocket.accept()
    settings = get_settings()

    # resume an existing chat, or create a new one for this session
    if conversation_id and await store.conversation_exists(conversation_id):
        conv_id = conversation_id
    else:
        conv_id = await store.create_conversation(user_id, access_level)
    await websocket.send_json({"type": "session", "conversation_id": conv_id})

    # last N exchanges (verbatim) + the current question
    history_limit = settings.session_history_exchanges * 2 + 1

    try:
        while True:
            user_text = await websocket.receive_text()

            # write-through: persist the user turn before calling the LLM
            await store.append_message(conv_id, "user", user_text)

            history = await store.get_recent_messages(conv_id, history_limit)
            summary = await store.get_summary(conv_id)

            state: dict = {
                "session_id": conv_id,
                "user_id": user_id,
                "access_level": access_level,
                "messages": history,  # ends with the current user turn
                "current_question": user_text,
                "conversation_summary": summary,
                "bound_filters": {},
                "selected_entities": {},
            }

            try:
                result = await graph.ainvoke(state)
            except Exception:
                logger.exception("Graph invocation failed for conversation %s", conv_id)
                await websocket.send_json(
                    {
                        "answer": "Something went wrong. Please try again.",
                        "error": True,
                        "conversation_id": conv_id,
                    }
                )
                continue

            answer = result.get("answer", "")

            # write-through: persist the assistant turn
            await store.append_message(
                conv_id,
                "assistant",
                answer,
                metadata={
                    "sql": result.get("generated_sql"),
                    "rows": len(result.get("query_result") or []),
                },
            )

            # update the rolling summary off the critical path
            _schedule(summarizer.maybe_update_summary(conv_id))

            await websocket.send_json(
                {
                    "answer": answer,
                    "sql": result.get("generated_sql"),
                    "conversation_id": conv_id,
                }
            )
    except WebSocketDisconnect:
        logger.info("WebSocket disconnected: conversation_id=%s", conv_id)
