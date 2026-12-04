from fastapi import FastAPI

app = FastAPI(
    title="QueryPilot API",
    description="AI-assisted natural language SQL query system for IT companies.",
    version="0.1.0",
)


@app.get("/")
def read_root() -> dict:
    return {"message": "QueryPilot API is running"}