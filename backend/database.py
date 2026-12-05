"""Central SQLAlchemy engine and database health check."""
import os
from pathlib import Path

from dotenv import load_dotenv
from sqlalchemy import URL, create_engine, text

load_dotenv(Path(__file__).parent / ".env")


def _database_url():
    required = ["DB_USER", "DB_PASSWORD", "DB_NAME"]
    missing = [key for key in required if os.getenv(key) is None]
    if missing:
        raise RuntimeError("Missing database configuration: " + ", ".join(missing))
    return URL.create(
        "mysql+pymysql",
        username=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        host=os.getenv("DB_HOST", "localhost"),
        port=int(os.getenv("DB_PORT", "3306")),
        database=os.getenv("DB_NAME", "querypilot_db"),
        query={"charset": "utf8mb4"},
    )


engine = create_engine(_database_url(), pool_pre_ping=True, pool_recycle=1800)


def check_database_connection() -> bool:
    try:
        with engine.connect() as connection:
            connection.execute(text("SELECT 1"))
        return True
    except Exception:
        return False
