-- ============================================
-- RETAIL SALES ANALYSIS
-- CUSTOMER PURCHASE BEHAVIOR ANALYSIS
-- ============================================

-- 1. CUSTOMER PURCHASE SUMMARY
-- Business question:
-- How many orders has each customer placed,
-- and how much have they spent in total?

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0) AS total_spent
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_spent DESC;

-- 2. CUSTOMER PURCHASE FREQUENCY
-- Business question:
-- Which customers place orders most frequently?
--
-- Requirements:
-- - Display the customer ID and customer name.
-- - Count the number of orders placed by each customer.
-- - Include customers who have never placed an order.
-- - Sort by order count in descending order.

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_orders DESC;

-- 3. AVERAGE CUSTOMER ORDER VALUE
-- Business question:
-- How much does each customer spend on average per order?
--
-- Requirements:
-- - Display the customer ID and customer name.
-- - Calculate the average recorded order amount per customer.
-- - Count the number of orders placed.
-- - Include customers who have never placed an order.
-- - Sort by average order value in descending order.

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    ROUND(AVG(o.total_amount), 2) AS avg_order_value
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY avg_order_value DESC NULLS LAST;

-- 4. TOP 10 CUSTOMERS BY TOTAL SPENDING
-- Business question:
-- Who are the 10 customers who have spent the most money?
--
-- Requirements:
-- - Display the customer ID and customer name.
-- - Calculate the total amount spent by each customer.
-- - Count the number of orders placed.
-- - Sort customers by total spending in descending order.
-- - Display only the top 10 customers.

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- 5. Customer Segmentation
-- Classify customers based on their total spending.

WITH costumer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COALESCE(SUM(o.total_amount),0) AS total_spent
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY
        c.customer_id,
        c.customer_name
)

SELECT 
    customer_id,
    customer_name,
    total_spent,
    CASE
        WHEN total_spent >= 10000 THEN 'High VAlue'
        WHEN total_spent >= 5000  THEN 'Medium Value'
        ELSE 'No purchases'
    END AS customer_segment
FROM costumer_spending
ORDER BY total_spent DESC;

