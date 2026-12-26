-- Un pedido no puede enviarse antes de haberse creado.
SELECT id AS order_id, created_at, shipped_at
FROM orders
WHERE shipped_at < created_at;
