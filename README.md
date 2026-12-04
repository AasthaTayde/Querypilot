# QueryPilot

**AI-Assisted Natural Language SQL Query System for IT Companies**

QueryPilot lets employees and managers of an IT company ask questions about
company data in plain English instead of writing SQL by hand.

## What it will do

1. Accept a natural language question.
2. Discover the actual MySQL database schema (tables, columns, keys, relationships).
3. Ask a clarification question when the request is ambiguous.
4. Generate a MySQL query using an LLM (Gemini).
5. Validate the SQL for safety before running it (SQLGlot, read-only SELECT only).
6. Execute the validated query and show the SQL and results.
7. Attempt controlled corrections (maximum two) for eligible SQL errors.

## Tech stack

| Layer | Technology |
|---|---|
| Frontend | React, JavaScript, CSS, Axios |
| Backend | Python, FastAPI, Pydantic |
| Database | MySQL, SQLAlchemy, PyMySQL |
| AI | Google Gemini API (Google GenAI Python SDK) |
| SQL validation | SQLGlot |
| Testing | Pytest |

## Safety approach

- LLM-generated SQL is never executed without validation.
- Only read-only SELECT queries are allowed.
- The application connects with a dedicated SELECT-only MySQL user, which is
  the primary security boundary. SQL validation is an additional layer.

## Project status

Work in progress. Features will be listed as complete only after they have
been tested.

## Setup instructions

Coming soon.