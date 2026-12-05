"""Gemini integration. The model proposes SQL; sql_validator is the security gate."""
import json
import os
from pathlib import Path
from dotenv import load_dotenv
from google import genai

load_dotenv(Path(__file__).parent / ".env")


def generate_query_plan(question: str, schema_text: str) -> dict:
    api_key = os.getenv("GEMINI_API_KEY", "").strip()
    if not api_key or api_key == "your_gemini_api_key_here":
        raise RuntimeError("Gemini API key is not configured. Add GEMINI_API_KEY to backend/.env")
    client = genai.Client(api_key=api_key)
    model = os.getenv("GEMINI_MODEL", "gemini-2.5-flash")
    prompt = f'''You convert natural-language questions into read-only MySQL SELECT queries.
Return ONLY valid JSON with exactly these keys:
{{"needs_clarification": false, "clarification_question": null, "sql": "SELECT ..."}}
If the question is materially ambiguous, return needs_clarification=true, a short clarification_question, and sql=null.
Rules:
- Use only tables and columns in the schema below. Never invent schema.
- Generate exactly one MySQL SELECT statement. CTEs are allowed.
- Never generate INSERT, UPDATE, DELETE, DROP, ALTER, CREATE, GRANT, or other writes.
- Do not use markdown fences or explanatory prose.
- For salary, values are annual INR; 8 LPA means 800000.
- Prefer explicit joins and meaningful column aliases.

DATABASE SCHEMA:\n{schema_text}

USER QUESTION:\n{question}'''
    response = client.models.generate_content(
        model=model,
        contents=prompt,
        config={"response_mime_type": "application/json"},
    )
    try:
        data = json.loads(response.text or "{}")
    except json.JSONDecodeError as exc:
        raise RuntimeError("Gemini returned an unreadable response") from exc
    if not isinstance(data, dict) or "needs_clarification" not in data:
        raise RuntimeError("Gemini response did not match the expected format")
    return data


def repair_query(question: str, schema_text: str, previous_sql: str, database_error: str) -> str:
    """Ask Gemini for a corrected SELECT after a database execution error."""
    api_key = os.getenv("GEMINI_API_KEY", "").strip()
    if not api_key or api_key == "your_gemini_api_key_here":
        raise RuntimeError("Gemini API key is not configured")
    client = genai.Client(api_key=api_key)
    model = os.getenv("GEMINI_MODEL", "gemini-2.5-flash")
    prompt = f"""Return only one MySQL SELECT statement, without markdown.
Fix the SQL using the database error, but use only the supplied schema.
Do not generate writes or multiple statements.
Schema:\n{schema_text}
Question: {question}
Previous SQL: {previous_sql}
Database error: {database_error}"""
    response = client.models.generate_content(model=model, contents=prompt)
    return (response.text or "").strip().strip("`")
