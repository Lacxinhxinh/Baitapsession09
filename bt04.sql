CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT,
    product_id INT,
    sale_date DATE,
    amount NUMERIC
);
--1
CREATE VIEW CustomerSales AS
SELECT
    customer_id,
    SUM(amount) AS total_amount
FROM sales
GROUP BY customer_id;

--2
SELECT *
FROM CustomerSales
WHERE total_amount > 1000;
--3

UPDATE CustomerSales
SET total_amount = 2000
WHERE customer_id = 3;

