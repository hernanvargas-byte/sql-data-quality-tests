-- Todo pedido debe tener al menos un producto.
SELECT o.id AS order_id
FROM orders o
WHERE NOT EXISTS (SELECT 1 FROM order_items i WHERE i.order_id = o.id);
