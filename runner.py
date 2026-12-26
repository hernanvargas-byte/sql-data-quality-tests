import sqlite3
from pathlib import Path

ROOT = Path(__file__).parent
CHECKS_DIR = ROOT / "checks"


def create_database() -> sqlite3.Connection:
    """Crea la base en memoria con los datos de ejemplo correctos."""
    db = sqlite3.connect(":memory:")
    for name in ("schema.sql", "seed.sql"):
        db.executescript((ROOT / "data" / name).read_text(encoding="utf-8"))
    return db


def run_check(db: sqlite3.Connection, name: str) -> list[tuple]:
    """Corre checks/<name>.sql y devuelve las filas con problemas."""
    query = (CHECKS_DIR / f"{name}.sql").read_text(encoding="utf-8")
    return db.execute(query).fetchall()
