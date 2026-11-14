-- ============================================
-- RETAIL SALES ANALYSIS
-- MONTHLY SALES PERFORMANCE
-- ============================================

-- 1. MONTHLY REVENUE ANALYSIS
-- Business question:
-- How much revenue does the store generate each month,
-- and how does monthly sales performance evolve over time?
--
-- Requirements:
-- - Extract the year and month from the order date.
-- - Calculate the total recorded sales for each month.
-- - Count the number of orders per month.
-- - Calculate the average order value per month.
-- - Group results by year and month.
-- - Sort chronologically, from oldest to newest.
SELECT
    DATE_TRUNC('month', o.order_date) AS sales_month,
    SUM(o.total_amount) AS total_revenue,
    COUNT(o.order_id) AS total_orders,
    AVG(o.total_amount) AS avg_order_value
FROM orders o
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY sales_month;