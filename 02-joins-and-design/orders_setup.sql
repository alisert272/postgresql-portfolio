-- orders tablosu kurulumu
-- Önce customers_setup.sql çalıştırılmış olmalı (FK customers tablosuna bağlı).

CREATE TABLE orders (
    order_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id  INTEGER       NOT NULL REFERENCES customers(customer_id),
    order_date   TIMESTAMPTZ   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status       VARCHAR(20)   NOT NULL DEFAULT 'pending'
                 CHECK (status IN ('pending', 'paid', 'shipped', 'cancelled')),
    total_amount NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0)
);

INSERT INTO orders (customer_id, status, total_amount) VALUES
    (1, 'paid',      349.90),
    (1, 'shipped',   1299.00),
    (2, 'paid',      89.50),
    (4, 'pending',   1648.90),
    (7, 'cancelled', 349.90);