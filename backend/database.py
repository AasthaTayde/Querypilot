"""Database connection setup for QueryPilot (MySQL via SQLAlchemy)."""
import os
from pathlib import Path

from dotenv import load_dotenv
from sqlalchemy import URL, create_engine, text

# Load backend/.env regardless of the folder the app is started from
load_dotenv(Path(__file__).parent / ".env")


def _build_database_url() -> URL:
    """Build the MySQL connection URL from environment variables."""
    return URL.create(
        drivername="mysql+pymysql",
        username=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        host=os.getenv("DB_HOST", "localhost"),
        port=int(os.getenv("DB_PORT", "3306")),
        database=os.getenv("DB_NAME"),
    )


# Created once when this module is first imported, then reused everywhere
engine = create_engine(
    _build_database_url(),
    pool_pre_ping=True,  # test a connection before using it, avoids stale ones
)


def check_database_connection() -> bool:
    """Return True if a simple query succeeds, otherwise False."""
    try:
        with engine.connect() as conn:
            conn.execute(text("SELECT 1"))
        return True
    except Exception:
        return False