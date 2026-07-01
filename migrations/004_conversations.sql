-- Conversation memory: durable source of truth (Postgres).
-- Redis (or the in-process fallback) is only a hot cache in front of this.

CREATE TABLE IF NOT EXISTS conversations (
    id                      UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id                 INTEGER,
    access_level            INTEGER,
    title                   TEXT,
    summary                 TEXT NOT NULL DEFAULT '',
    summarized_through_seq  BIGINT NOT NULL DEFAULT 0,
    status                  TEXT NOT NULL DEFAULT 'active',
    created_at              TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at              TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS messages (
    id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    seq              BIGSERIAL,  -- global monotonic ordering
    conversation_id  UUID NOT NULL REFERENCES conversations (id) ON DELETE CASCADE,
    role             TEXT NOT NULL,
    content          TEXT NOT NULL,
    metadata         JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at       TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_messages_conv_seq ON messages (conversation_id, seq);
CREATE INDEX IF NOT EXISTS idx_conversations_user ON conversations (user_id);
