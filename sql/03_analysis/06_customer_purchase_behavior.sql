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