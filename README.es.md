# 🗄️ Pruebas de Calidad de Datos con SQL

[![SQL data quality tests](https://github.com/hernanvargas-byte/sql-data-quality-tests/actions/workflows/tests.yml/badge.svg)](https://github.com/hernanvargas-byte/sql-data-quality-tests/actions/workflows/tests.yml)

*Leer este documento en otros idiomas: [English (Inglés)](./README.md)*

## 📋 Descripción del Proyecto

Controles en SQL que encuentran datos rotos en la base de una tienda online pequeña, probados con **Pytest** sobre **SQLite**. Las tablas no tienen restricciones a propósito: representan datos recién importados de otro sistema, que es cuando un tester necesita validarlos.

Cada archivo de `checks/` es una regla de negocio. La consulta devuelve las filas que la incumplen, así que **si no devuelve filas, los datos están bien**.

| Control | Regla | SQL utilizado |
|---|---|---|
| `duplicate_emails` | Dos clientes no pueden compartir email | `GROUP BY` / `HAVING` |
| `orders_without_customer` | Todo pedido pertenece a un cliente que existe | `LEFT JOIN` |
| `orders_without_items` | Todo pedido tiene al menos un producto | `NOT EXISTS` |
| `order_total_mismatch` | El total del pedido es la suma de sus productos | `JOIN` / `SUM` |
| `invalid_quantities` | Las cantidades son 1 o más | `WHERE` / `NULL` |
| `negative_stock` | El stock nunca es negativo | `WHERE` / `NULL` |
| `invalid_order_status` | El estado es uno de los cuatro permitidos | `NOT IN` / `NULL` |
| `shipped_before_created` | Un pedido no se envía antes de crearse | Comparación de fechas |

## 🧪 Cómo se Prueba

Un control que nunca falla no sirve, así que cada uno se prueba en los dos sentidos:

1. **Datos correctos:** el control no debe devolver nada (8 tests).
2. **Datos rotos:** el test introduce un defecto, por ejemplo un total con un centavo de menos, y el control debe devolver exactamente la fila afectada (11 tests).

Un test más falla si alguien agrega un control sin un defecto que lo ponga a prueba. Cada test usa su propia base en memoria, así que no se afectan entre sí.

## 📂 Estructura

```
├── .github/workflows/tests.yml   # Corre los tests en cada push y pull request
├── checks/                       # Una consulta SQL por regla de negocio
├── data/
│   ├── schema.sql                # Tablas
│   └── seed.sql                  # Datos de ejemplo correctos
├── tests/
│   ├── conftest.py               # Fixture: una base nueva por test
│   └── test_checks.py            # Casos de prueba
└── runner.py                     # Crea la base y corre un control
```

## 🚀 Cómo Ejecutarlo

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

SQLite viene incluido con Python, así que no hay que instalar ninguna base de datos.

## 👤 Autor

**Hernán Vargas** - QA Engineer
[GitHub](https://github.com/hernanvargas-byte)
