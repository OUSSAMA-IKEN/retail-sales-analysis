-- ============================================
-- RETAIL SALES ANALYSIS
-- MONTHLY SALES PERFORMANCE
-- ============================================

-- 1. MONTHLY REVENUE ANALYSIS
-- Business question:
-- How much revenue does the store generate each month,
-- and how does monthly sales performance evolve over time?
--
SELECT
    DATE_TRUNC('month', o.order_date) AS sales_month,
    SUM(o.total_amount) AS total_revenue,
    COUNT(o.order_id) AS total_orders,
    AVG(o.total_amount) AS avg_order_value
FROM orders o
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY sales_month;


-- 2. MONTHLY REVENUE GROWTH
-- Business question:
-- How does monthly revenue change compared with the previous month?
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', o.order_date) AS sales_month,
        SUM(o.total_amount) AS total_revenue
    FROM orders o
    GROUP BY DATE_TRUNC('month', o.order_date)
),

monthly_comparison AS (
    SELECT
        sales_month,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)

SELECT
    sales_month,
    total_revenue,
    previous_month_revenue,
    total_revenue - previous_month_revenue AS revenue_difference,
    ROUND(
        (
            (total_revenue - previous_month_revenue)
            / NULLIF(previous_month_revenue, 0)
        ) * 100,
        2
    ) AS growth_percentage
FROM monthly_comparison
ORDER BY sales_month;