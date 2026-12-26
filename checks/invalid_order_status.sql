-- El estado debe ser uno de los cuatro permitidos.
SELECT id AS order_id, status
FROM orders
WHERE status IS NULL
   OR status NOT IN ('created', 'shipped', 'delivered', 'cancelled');
