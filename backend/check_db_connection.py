"""Standalone check: can Python connect to MySQL?"""
import os
from pathlib import Path

from dotenv import load_dotenv
from sqlalchemy import URL, create_engine, text

# Load backend/.env no matter which folder the script is run from
load_dotenv(Path(__file__).parent / ".env")

# URL.create handles special characters in passwords safely
db_url = URL.create(
    drivername="mysql+pymysql",
    username=os.getenv("DB_USER"),
    password=os.getenv("DB_PASSWORD"),
    host=os.getenv("DB_HOST", "localhost"),
    port=int(os.getenv("DB_PORT", "3306")),
    database=os.getenv("DB_NAME"),
)

engine = create_engine(db_url)

with engine.connect() as conn:
    version = conn.execute(text("SELECT VERSION()")).scalar()
    employees = conn.execute(text("SELECT COUNT(*) FROM employees")).scalar()
    print("Connected to MySQL version:", version)
    print("Employees in querypilot_db:", employees)