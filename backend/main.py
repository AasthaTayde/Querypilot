from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy import text
from sqlalchemy.exc import SQLAlchemyError

from database import check_database_connection, engine
from llm_service import generate_query_plan, repair_query
from schemas import HealthResponse, QueryRequest, QueryResponse
from schema_service import get_database_schema, schema_as_prompt_text
from sql_validator import validate_read_only_select

app = FastAPI(
    title="QueryPilot API",
    description="AI-assisted natural-language SQL for IT company data.",
    version="1.0.0",
)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:5173", "http://127.0.0.1:5173"],
    allow_credentials=True,
    allow_methods=["GET", "POST"],
    allow_headers=["Content-Type"],
)


@app.get("/")
def read_root():
    return {"message": "QueryPilot API is running", "docs": "/docs"}


@app.get("/health", response_model=HealthResponse)
def health():
    db_ok = check_database_connection()
    return HealthResponse(
        status="ok" if db_ok else "degraded",
        database="connected" if db_ok else "unavailable",
    )


@app.get("/api/schema")
def schema():
    if not check_database_connection():
        raise HTTPException(status_code=503, detail="Database is unavailable")
    try:
        return {"tables": get_database_schema()}
    except SQLAlchemyError:
        raise HTTPException(status_code=503, detail="Could not inspect database schema")


@app.post("/api/query", response_model=QueryResponse)
def ask_question(request: QueryRequest):
    if not check_database_connection():
        raise HTTPException(status_code=503, detail="Database is unavailable")
    try:
        schema_data = get_database_schema()
        plan = generate_query_plan(request.question, schema_as_prompt_text(schema_data))
    except RuntimeError as exc:
        raise HTTPException(status_code=503, detail=str(exc))
    except Exception:
        raise HTTPException(status_code=502, detail="The AI service could not generate a query")

    if plan.get("needs_clarification"):
        return QueryResponse(
            needs_clarification=True,
            clarification_question=plan.get("clarification_question") or "Could you clarify what information you want?",
        )

    raw_sql = plan.get("sql", "")
    try:
        safe_sql = validate_read_only_select(raw_sql)
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=f"Generated SQL was rejected: {exc}")

    # Controlled correction: at most two retries. Every corrected query passes
    # through the same SQLGlot safety gate before it can be executed.
    last_error = None
    for attempt in range(3):
        try:
            with engine.connect() as connection:
                result = connection.execute(text(safe_sql))
                columns = list(result.keys())
                rows = [dict(row._mapping) for row in result.fetchmany(201)]
                truncated = len(rows) > 200
                rows = rows[:200]
            from json import dumps, loads
            rows = loads(dumps(rows, default=str))
            return QueryResponse(
                needs_clarification=False, sql=safe_sql, columns=columns,
                rows=rows, row_count=len(rows), truncated=truncated,
            )
        except SQLAlchemyError as exc:
            last_error = exc
            if attempt >= 2:
                break
            try:
                corrected_sql = repair_query(request.question, schema_as_prompt_text(schema_data), safe_sql, str(exc)[:1200])
                safe_sql = validate_read_only_select(corrected_sql)
            except Exception:
                break
    raise HTTPException(status_code=422, detail="The query could not be executed after up to two safe correction attempts")
