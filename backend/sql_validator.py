"""Conservative SQLGlot gate: allow one read-only MySQL SELECT statement only."""
import sqlglot
from sqlglot import exp


def validate_read_only_select(sql: str, max_rows: int = 200) -> str:
    if not sql or not sql.strip():
        raise ValueError("SQL is empty")
    try:
        statements = sqlglot.parse(sql, read="mysql")
    except sqlglot.errors.ParseError as exc:
        raise ValueError("SQL could not be parsed") from exc
    if len(statements) != 1 or statements[0] is None:
        raise ValueError("Exactly one SQL statement is allowed")
    tree = statements[0]
    # SQLGlot's Select root includes SELECT ... and WITH ... SELECT ... statements.
    if not isinstance(tree, exp.Select):
        raise ValueError("Only SELECT statements are allowed")
    forbidden = (exp.Insert, exp.Update, exp.Delete, exp.Drop, exp.Create, exp.Alter, exp.Command, exp.Into)
    if any(tree.find(node) is not None for node in forbidden):
        raise ValueError("The query contains a prohibited operation")
    if tree.args.get("locks"):
        raise ValueError("Locking SELECT queries are not allowed")
    dangerous_functions = {"LOAD_FILE", "SLEEP", "BENCHMARK", "GET_LOCK", "RELEASE_LOCK"}
    for function in tree.find_all(exp.Func):
        function_name = getattr(function, "name", "") or function.sql_name()
        if function_name.upper() in dangerous_functions:
            raise ValueError("The query uses a prohibited function")
    # Apply a server-side row cap even when the model omits LIMIT.
    if tree.args.get("limit") is None:
        tree.set("limit", exp.Limit(expression=exp.Literal.number(max_rows)))
    else:
        limit = tree.args["limit"].expression
        if isinstance(limit, exp.Literal) and limit.is_int and int(limit.this) > max_rows:
            tree.set("limit", exp.Limit(expression=exp.Literal.number(max_rows)))
    return tree.sql(dialect="mysql")
