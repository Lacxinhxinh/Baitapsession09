CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT,
    amount NUMERIC,
    sale_date DATE
);

--1

CREATE OR REPLACE PROCEDURE calculate_total_sales(
    IN start_date DATE,
    IN end_date DATE,
    OUT total NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    SELECT COALESCE(SUM(amount), 0)
    INTO total
    FROM sales
    WHERE sale_date BETWEEN start_date AND end_date;
END;
$$;
--2
CALL calculate_total_sales(
    '2025-01-01',
    '2025-01-31',
    NULL
);