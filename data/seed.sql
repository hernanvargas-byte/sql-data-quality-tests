-- Datos de ejemplo correctos: ningún control debería encontrar problemas.

INSERT INTO customers (id, name, email) VALUES
    (1, 'Ana Torres',  'ana@example.com'),
    (2, 'Bruno Díaz',  'bruno@example.com'),
    (3, 'Carla Gómez', 'carla@example.com');

INSERT INTO products (id, name, price_cents, stock) VALUES
    (1, 'Mochila', 2999, 10),
    (2, 'Remera',  1599, 25),
    (3, 'Gorra',    799,  0);

INSERT INTO orders (id, customer_id, status, total_cents, created_at, shipped_at) VALUES
    (1, 1, 'delivered', 4598, '2026-12-01', '2026-12-02'),
    (2, 2, 'shipped',   3198, '2026-12-05', '2026-12-05'),
    (3, 1, 'created',    799, '2026-12-10', NULL),
    (4, 3, 'cancelled', 2999, '2026-12-11', NULL);

INSERT INTO order_items (id, order_id, product_id, quantity, unit_price_cents) VALUES
    (1, 1, 1, 1, 2999),
    (2, 1, 2, 1, 1599),
    (3, 2, 2, 2, 1599),
    (4, 3, 3, 1,  799),
    (5, 4, 1, 1, 2999);
