-- El stock puede ser 0, pero nunca negativo ni estar vacío.
SELECT id AS product_id, name, stock
FROM products
WHERE stock IS NULL OR stock < 0;
