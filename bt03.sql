CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT,
    price NUMERIC,
    stock_quantity INT
);
--1
CREATE INDEX idx_products_category
ON products(category_id);

CLUSTER products USING idx_products_category;
--2

CREATE INDEX idx_products_price
ON products(price);
--3

SELECT *
FROM products
WHERE category_id = 5
ORDER BY price;