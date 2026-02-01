CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC
);

--1
CREATE INDEX idx_orders_customer_id
ON orders (customer_id);

--2

EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 10;