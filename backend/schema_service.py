"""Discover tables, columns, primary keys and foreign-key relationships at runtime."""
from sqlalchemy import inspect
from database import engine


def get_database_schema() -> list[dict]:
    inspector = inspect(engine)
    discovered = []
    for table_name in inspector.get_table_names():
        columns = inspector.get_columns(table_name)
        primary = inspector.get_pk_constraint(table_name).get("constrained_columns", [])
        foreign_keys = inspector.get_foreign_keys(table_name)
        discovered.append({
            "table": table_name,
            "columns": [
                {"name": col["name"], "type": str(col["type"]), "nullable": col.get("nullable", True), "primary_key": col["name"] in primary}
                for col in columns
            ],
            "foreign_keys": [
                {
                    "columns": fk.get("constrained_columns", []),
                    "references_table": fk.get("referred_table"),
                    "references_columns": fk.get("referred_columns", []),
                }
                for fk in foreign_keys
            ],
        })
    return discovered


def schema_as_prompt_text(schema: list[dict]) -> str:
    lines = []
    for table in schema:
        lines.append(f"TABLE {table['table']}")
        for col in table["columns"]:
            flags = " PRIMARY KEY" if col["primary_key"] else ""
            lines.append(f"  - {col['name']} {col['type']}{flags}")
        for fk in table["foreign_keys"]:
            lines.append(f"  - FOREIGN KEY ({', '.join(fk['columns'])}) REFERENCES {fk['references_table']} ({', '.join(fk['references_columns'])})")
    return "\n".join(lines)
