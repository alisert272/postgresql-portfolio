-- customers tablosu kurulumu
-- Kullanım: ecommerce_db veritabanında çalıştır.

CREATE TABLE customers (
    customer_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    email       VARCHAR(255) NOT NULL UNIQUE,
    phone       VARCHAR(20),
    city        VARCHAR(100),
    birth_date  DATE,
    is_active   BOOLEAN      NOT NULL DEFAULT TRUE,
    created_at  TIMESTAMPTZ  NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO customers (first_name, last_name, email, phone, city, birth_date, is_active)
VALUES
    ('Ahmet',  'Yilmaz', 'ahmet@example.com',  '5551110001', 'Ankara',   '2000-03-15', TRUE),
    ('Mehmet', 'Kaya',   'mehmet@example.com', '5551110002', 'Istanbul', '1998-07-21', TRUE),
    ('Ayse',   'Demir',  'ayse@example.com',   NULL,         'Ankara',   '2001-11-02', FALSE),
    ('Zeynep', 'Celik',  'zeynep@example.com', '5551110004', 'Izmir',    '1999-01-30', TRUE),
    ('Burak',  'Aydin',  'burak@example.com',  '5551110005', 'Istanbul', NULL,         TRUE),
    ('Elif',   'Arslan', 'elif@example.com',   NULL,         NULL,       '2002-05-09', FALSE),
    ('Can',    'Yildiz', 'can@example.com',    '5551110007', 'Ankara',   '1997-09-12', TRUE),
    ('Deniz',  'Koc',    'deniz@example.com',  '5551110008', 'Izmir',    '2000-12-25', TRUE);