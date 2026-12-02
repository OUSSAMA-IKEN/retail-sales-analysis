-- 1. Top-Selling Products
-- Identify products with the highest number of units sold.
SELECT
    p.product_id,
    p.product_name,
    P.category,
    SUM(oi.quantity) AS total_units_sold
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY total_units_sold DESC
LIMIT 10;