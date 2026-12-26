-- La cantidad de cada producto pedido debe ser 1 o más.
SELECT id AS item_id, order_id, quantity
FROM order_items
WHERE quantity IS NULL OR quantity < 1;
