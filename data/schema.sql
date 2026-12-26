-- Tablas sin restricciones (UNIQUE, CHECK, FOREIGN KEY) a propósito:
-- representan datos recién importados de otro sistema, todavía sin validar.
-- Los importes se guardan en centavos para evitar errores de redondeo.

CREATE TABLE customers (
    id    INTEGER PRIMARY KEY,
    name  TEXT,
    email TEXT
);

CREATE TABLE products (
    id          INTEGER PRIMARY KEY,
    name        TEXT,
    price_cents INTEGER,
    stock       INTEGER
);

CREATE TABLE orders (
    id          INTEGER PRIMARY KEY,
    customer_id INTEGER,
    status      TEXT,
    total_cents INTEGER,
    created_at  TEXT,
    shipped_at  TEXT
);

CREATE TABLE order_items (
    id               INTEGER PRIMARY KEY,
    order_id         INTEGER,
    product_id       INTEGER,
    quantity         INTEGER,
    unit_price_cents INTEGER
);
