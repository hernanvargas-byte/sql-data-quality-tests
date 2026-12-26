import pytest

from runner import CHECKS_DIR, run_check

ALL_CHECKS = sorted(path.stem for path in CHECKS_DIR.glob("*.sql"))

# (control, SQL que rompe los datos, filas que el control debe informar)
DEFECTS = [
    pytest.param(
        "duplicate_emails",
        "UPDATE customers SET email = ' ANA@example.com' WHERE id = 2",
        [("ana@example.com", 2)],
        id="email-repetido-con-mayusculas-y-espacio",
    ),
    pytest.param(
        "orders_without_customer",
        "DELETE FROM customers WHERE id = 3",
        [(4, 3)],
        id="cliente-borrado-con-pedido",
    ),
    pytest.param(
        "orders_without_customer",
        "UPDATE orders SET customer_id = NULL WHERE id = 1",
        [(1, None)],
        id="pedido-con-cliente-vacio",
    ),
    pytest.param(
        "orders_without_items",
        "DELETE FROM order_items WHERE order_id = 3",
        [(3,)],
        id="pedido-sin-productos",
    ),
    pytest.param(
        "order_total_mismatch",
        "UPDATE orders SET total_cents = 4597 WHERE id = 1",
        [(1, 4597, 4598)],
        id="total-con-un-centavo-de-menos",
    ),
    pytest.param(
        "order_total_mismatch",
        "UPDATE orders SET total_cents = NULL WHERE id = 1",
        [(1, None, 4598)],
        id="total-vacio",
    ),
    pytest.param(
        "invalid_quantities",
        "UPDATE order_items SET quantity = 0 WHERE id = 4",
        [(4, 3, 0)],
        id="cantidad-cero",
    ),
    pytest.param(
        "negative_stock",
        "UPDATE products SET stock = -1 WHERE id = 3",
        [(3, "Gorra", -1)],
        id="stock-negativo",
    ),
    pytest.param(
        "invalid_order_status",
        "UPDATE orders SET status = 'enviado' WHERE id = 2",
        [(2, "enviado")],
        id="estado-desconocido",
    ),
    pytest.param(
        "invalid_order_status",
        "UPDATE orders SET status = NULL WHERE id = 2",
        [(2, None)],
        id="estado-vacio",
    ),
    pytest.param(
        "shipped_before_created",
        "UPDATE orders SET shipped_at = '2026-11-30' WHERE id = 1",
        [(1, "2026-12-01", "2026-11-30")],
        id="enviado-un-dia-antes-de-crearse",
    ),
]


@pytest.mark.parametrize("check", ALL_CHECKS)
def test_datos_correctos_no_generan_alertas(db, check):
    assert run_check(db, check) == []


@pytest.mark.parametrize("check, break_data, expected", DEFECTS)
def test_control_detecta_el_defecto(db, check, break_data, expected):
    db.execute(break_data)

    assert run_check(db, check) == expected


def test_todos_los_controles_tienen_un_defecto_de_prueba():
    assert {param.values[0] for param in DEFECTS} == set(ALL_CHECKS)
