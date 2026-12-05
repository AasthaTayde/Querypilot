# QueryPilot

**AI-Assisted Natural Language SQL Query System for IT Companies**

QueryPilot lets users ask questions about IT-company data in plain English. The backend discovers the live MySQL schema, asks Gemini to propose a query, validates that query with SQLGlot, then executes it and returns the rows to a React interface.

## Included

- FastAPI + Pydantic API (`/`, `/health`, `/api/schema`, `/api/query`)
- SQLAlchemy connection to your existing MySQL `querypilot_db`
- Runtime schema discovery (tables, columns, primary keys, foreign keys)
- Google Gemini natural-language-to-SQL service
- SQLGlot safety gate: one read-only SELECT only, with a 200-row cap
- React + Vite frontend with example questions and result tables
- Pytest tests for SQL validation

## Important: your existing database is preserved

This package does **not** create, drop, or modify your tables. It expects your existing database named `querypilot_db` with these tables: `departments`, `employees`, `projects`, `tasks`, and `attendance`. It reads the schema dynamically, so the live schema is the source of truth.

## Requirements

- Windows 10/11
- Python 3.10+ (your earlier setup used Python 3.13)
- Node.js 18+ and npm
- MySQL 8.0+ running with your existing `querypilot_db`
- A Google Gemini API key for natural-language SQL generation

## Setup on Windows / PowerShell

### 1. Put the project in place

Extract the ZIP. You can open the extracted `querypilot-ready` folder in VS Code. If you want to use your existing `D:\querypilot` folder, first make a backup; then copy the package contents into it. Do not overwrite your existing SQL sample-data scripts or `.env` without checking them.

### 2. Configure the backend

Open PowerShell in the project root and run:

```powershell
cd backend
py -3 -m venv venv
.\venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt
Copy-Item .env.example .env
notepad .env
```

In `backend\.env`, set your own MySQL credentials and Gemini API key:

```dotenv
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=YOUR_MYSQL_PASSWORD
DB_NAME=querypilot_db
GEMINI_API_KEY=YOUR_GEMINI_API_KEY
GEMINI_MODEL=gemini-2.5-flash
```

Do not share `.env`, commit it, or paste its secrets into chat. `.env` is ignored by Git. For a real deployment, create a dedicated MySQL account with SELECT-only permissions rather than using `root`.

### 3. Start the backend

In the same PowerShell window, from the `backend` folder:

```powershell
uvicorn main:app --reload
```

Verify:

- API docs: http://127.0.0.1:8000/docs
- Health: http://127.0.0.1:8000/health
- Schema: http://127.0.0.1:8000/api/schema

Expected health response when MySQL is available:

```json
{"status":"ok","database":"connected"}
```

### 4. Start the frontend

Open a **second** PowerShell window, move to the frontend folder, and install/start it:

```powershell
cd path\to\querypilot-ready\frontend
npm install
npm run dev
```

Vite prints a local URL, usually http://localhost:5173. Open it in your browser.

### 5. Run backend tests

From the `backend` folder, with the virtual environment active:

```powershell
python -m pytest -q
```

## How a question is processed

1. React sends the user's question to `POST /api/query`.
2. FastAPI reads the current database structure using SQLAlchemy's inspector.
3. Gemini receives the question and discovered schema and returns a JSON query plan.
4. SQLGlot parses the proposed SQL. Only one SELECT statement is accepted; write statements and multi-statement payloads are rejected.
5. The backend applies a maximum 200-row result cap and executes the SQL.
6. React displays the generated SQL and result rows.

## API quick reference

| Method | Route | Purpose |
|---|---|---|
| GET | `/` | API welcome message |
| GET | `/health` | API and MySQL health |
| GET | `/api/schema` | Dynamically discovered schema |
| POST | `/api/query` | Generate, validate and execute a natural-language query |

Example request:

```json
{"question":"Which employees earn more than 8 LPA?"}
```

## Safety notes and limitations

- Never execute model-generated SQL without validation. This project validates before execution, but SQL validation is not a substitute for database permissions.
- Configure the application with a dedicated read-only MySQL user for stronger protection. Do not use a database administrator account in a production deployment.
- The app intentionally returns a generic database execution error rather than leaking credentials or server details.
- Gemini output can be incorrect. Verify important results against trusted SQL and your data.
- Clarification support depends on the model deciding the question is ambiguous; it is not a guaranteed semantic ambiguity detector.
- Controlled automatic SQL repair, conversation memory, authentication, deployment hardening, and evaluation reporting are not included in this starter package yet.

## Project structure

```text
querypilot-ready/
├── backend/
│   ├── main.py
│   ├── database.py
│   ├── schemas.py
│   ├── schema_service.py
│   ├── llm_service.py
│   ├── sql_validator.py
│   ├── requirements.txt
│   ├── .env.example
│   └── tests/
├── frontend/
│   ├── src/App.jsx
│   ├── src/main.jsx
│   ├── src/style.css
│   ├── package.json
│   └── .env.example
├── database/README.md
├── .gitignore
└── README.md
```
