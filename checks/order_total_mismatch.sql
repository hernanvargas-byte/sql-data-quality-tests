-- El total del pedido debe ser igual a la suma de sus productos.
-- IS NOT compara también los NULL: un total vacío se informa como error.
SELECT o.id AS order_id,
       o.total_cents,
       SUM(i.quantity * i.unit_price_cents) AS items_cents
FROM orders o
JOIN order_items i ON i.order_id = o.id
GROUP BY o.id, o.total_cents
HAVING o.total_cents IS NOT SUM(i.quantity * i.unit_price_cents);
