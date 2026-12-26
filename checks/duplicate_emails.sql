-- Dos clientes no pueden compartir email (sin distinguir mayúsculas ni espacios).
SELECT LOWER(TRIM(email)) AS email, COUNT(*) AS customers
FROM customers
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1 AND LOWER(TRIM(email)) IS NOT NULL;
