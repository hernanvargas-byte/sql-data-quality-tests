# 🗄️ SQL Data Quality Tests

[![SQL data quality tests](https://github.com/hernanvargas-byte/sql-data-quality-tests/actions/workflows/tests.yml/badge.svg)](https://github.com/hernanvargas-byte/sql-data-quality-tests/actions/workflows/tests.yml)

*Read this document in other languages: [Español (Spanish)](./README.es.md)*

## 📋 Project Description

SQL checks that find broken data in a small online store database, tested with **Pytest** on **SQLite**. The tables have no constraints on purpose: they represent data just imported from another system, which is when a tester needs to validate it.

Each file in `checks/` is one business rule. The query returns the rows that break it, so **no rows means the data is fine**.

| Check | Rule | SQL used |
|---|---|---|
| `duplicate_emails` | Two customers cannot share an email | `GROUP BY` / `HAVING` |
| `orders_without_customer` | Every order belongs to an existing customer | `LEFT JOIN` |
| `orders_without_items` | Every order has at least one product | `NOT EXISTS` |
| `order_total_mismatch` | The order total equals the sum of its items | `JOIN` / `SUM` |
| `invalid_quantities` | Quantities are 1 or more | `WHERE` / `NULL` |
| `negative_stock` | Stock is never negative | `WHERE` / `NULL` |
| `invalid_order_status` | The status is one of the four allowed | `NOT IN` / `NULL` |
| `shipped_before_created` | An order is not shipped before it is created | Date comparison |

## 🧪 How It Is Tested

A check that never fails is useless, so each one is tested in both directions:

1. **Correct data:** the check must return nothing (8 tests).
2. **Broken data:** the test introduces one defect, such as a total that is off by one cent, and the check must return exactly the affected row (11 tests).

One more test fails if someone adds a check without a defect to prove it. Every test uses its own in-memory database, so tests do not affect each other.

## 📂 Structure

```
├── .github/workflows/tests.yml   # Runs the tests on every push and pull request
├── checks/                       # One SQL query per business rule
├── data/
│   ├── schema.sql                # Tables
│   └── seed.sql                  # Correct sample data
├── tests/
│   ├── conftest.py               # Fixture: a fresh database per test
│   └── test_checks.py            # Test cases
└── runner.py                     # Creates the database and runs a check
```

## 🚀 Getting Started

```bash
git clone https://github.com/hernanvargas-byte/sql-data-quality-tests.git
cd sql-data-quality-tests
python -m venv .venv

# Windows (PowerShell):
.venv\Scripts\activate
# macOS/Linux:
source .venv/bin/activate

pip install -r requirements.txt
pytest -v
```

SQLite comes with Python, so there is no database to install.

## 👤 Author

**Hernán Vargas** - QA Engineer
[GitHub](https://github.com/hernanvargas-byte)
