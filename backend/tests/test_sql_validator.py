import pytest
from sql_validator import validate_read_only_select


def test_select_is_allowed_and_limited():
    sql = validate_read_only_select("SELECT employee_name FROM employees")
    assert "SELECT" in sql.upper()
    assert "LIMIT 200" in sql.upper()


@pytest.mark.parametrize("sql", [
    "DELETE FROM employees",
    "UPDATE employees SET salary = 0",
    "DROP TABLE employees",
    "SELECT 1; DELETE FROM employees",
])
def test_write_or_multiple_statements_are_rejected(sql):
    with pytest.raises(ValueError):
        validate_read_only_select(sql)


def test_dangerous_select_function_is_rejected():
    with pytest.raises(ValueError):
        validate_read_only_select("SELECT SLEEP(10)")
