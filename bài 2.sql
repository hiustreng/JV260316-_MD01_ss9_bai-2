CREATE TABLE Orders (
                        order_id SERIAL PRIMARY KEY,
                        customer_id INT,
                        order_date DATE,
                        total_amount DECIMAL(10, 2)
);

EXPLAIN ANALYZE
SELECT * FROM Orders WHERE customer_id = 1234;

CREATE INDEX idx_orders_customer_id ON Orders USING btree (customer_id);

EXPLAIN ANALYZE
SELECT * FROM Orders WHERE customer_id = 1234;
-- 1. Thiết lập cấu trúc bảng
CREATE TABLE Users (
                       user_id SERIAL PRIMARY KEY,
                       email VARCHAR(255),
                       username VARCHAR(100)
);

INSERT INTO Users (email, username)
SELECT
    'user' || i || '@example.com',
    'username' || i
FROM generate_series(1, 50000) s(i);

CREATE INDEX idx_users_email_hash ON Users USING hash (email);

EXPLAIN ANALYZE
SELECT * FROM Users WHERE email = 'user25000@example.com';