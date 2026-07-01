from functools import lru_cache

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
    )

    database_url: str
    vcorbi_url: str
    anthropic_api_key: str = ""
    anthropic_oauth_token: str = ""

    # text-to-SQL (corbi)
    text2sql_model: str = "claude-sonnet-4-5"
    sql_max_rows: int = 500
    sql_timeout_seconds: int = 15
    sql_max_retries: int = 1
    example_top_k: int = 6

    # session / conversation memory
    redis_url: str = "redis://localhost:6379/0"
    session_history_exchanges: int = 5  # verbatim exchanges kept in per-turn context
    session_hot_cap: int = 40  # messages held in the hot cache per conversation
    session_cache_ttl: int = 3600  # seconds
    summary_model: str = "claude-haiku-4-5"


@lru_cache
def get_settings() -> Settings:
    return Settings()
