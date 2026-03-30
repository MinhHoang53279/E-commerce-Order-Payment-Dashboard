-- E-commerce Order & Payment Dashboard
-- PostgreSQL-style SQL queries for KPI validation, chart datasets, and business insights.
-- Assumes a table named ecommerce_orders.
-- If you use another SQL dialect, only the date functions usually need adjustment.

-- Optional schema reference
-- CREATE TABLE ecommerce_orders (
--     order_id TEXT PRIMARY KEY,
--     order_date TIMESTAMP,
--     customer_id TEXT,
--     region TEXT,
--     product_name TEXT,
--     category TEXT,
--     quantity INT,
--     unit_price NUMERIC,
--     revenue NUMERIC,
--     payment_method TEXT,
--     payment_status TEXT,
--     order_status TEXT,
--     affiliate_source TEXT
-- );

-- 1. Core KPI summary
SELECT
    SUM(CASE WHEN payment_status = 'Success' AND order_status <> 'Cancelled' THEN revenue ELSE 0 END) AS total_revenue,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END) AS successful_payments,
    ROUND(100.0 * SUM(CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END) / COUNT(*), 2) AS payment_success_rate,
    ROUND(
        SUM(CASE WHEN payment_status = 'Success' AND order_status <> 'Cancelled' THEN revenue ELSE 0 END)
        / NULLIF(SUM(CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END), 0),
        0
    ) AS average_order_value,
    COUNT(DISTINCT customer_id) AS total_customers
FROM ecommerce_orders;

-- 2. Revenue by month
SELECT
    DATE_TRUNC('month', order_date) AS order_month,
    SUM(CASE WHEN payment_status = 'Success' AND order_status <> 'Cancelled' THEN revenue ELSE 0 END) AS total_revenue
FROM ecommerce_orders
GROUP BY 1
ORDER BY 1;

-- 3. Orders by payment method
SELECT
    payment_method,
    COUNT(*) AS total_orders
FROM ecommerce_orders
GROUP BY payment_method
ORDER BY total_orders DESC;

-- 4. Payment status breakdown
SELECT
    payment_status,
    COUNT(*) AS total_orders
FROM ecommerce_orders
GROUP BY payment_status
ORDER BY total_orders DESC;

-- 5. Top 10 products by realized revenue
SELECT
    product_name,
    SUM(CASE WHEN payment_status = 'Success' AND order_status <> 'Cancelled' THEN revenue ELSE 0 END) AS total_revenue
FROM ecommerce_orders
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 10;

-- 6. Revenue by region
SELECT
    region,
    SUM(CASE WHEN payment_status = 'Success' AND order_status <> 'Cancelled' THEN revenue ELSE 0 END) AS total_revenue
FROM ecommerce_orders
GROUP BY region
ORDER BY total_revenue DESC;

-- 7. Payment success rate by payment method
SELECT
    payment_method,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END) AS successful_payments,
    ROUND(100.0 * SUM(CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END) / COUNT(*), 2) AS payment_success_rate
FROM ecommerce_orders
GROUP BY payment_method
ORDER BY payment_success_rate DESC;

-- 8. Affiliate source quality scorecard
SELECT
    affiliate_source,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN payment_status = 'Success' AND order_status <> 'Cancelled' THEN revenue ELSE 0 END) AS total_revenue,
    SUM(CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END) AS successful_payments,
    SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND(100.0 * SUM(CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END) / COUNT(*), 2) AS payment_success_rate,
    ROUND(100.0 * SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancellation_rate
FROM ecommerce_orders
GROUP BY affiliate_source
ORDER BY total_orders DESC;

-- 9. Region operations scorecard
SELECT
    region,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN payment_status = 'Success' AND order_status <> 'Cancelled' THEN revenue ELSE 0 END) AS total_revenue,
    SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND(100.0 * SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancellation_rate,
    ROUND(100.0 * SUM(CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END) / COUNT(*), 2) AS payment_success_rate
FROM ecommerce_orders
GROUP BY region
ORDER BY total_revenue DESC;

-- 10. Monthly revenue with month-over-month growth
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', order_date) AS order_month,
        SUM(CASE WHEN payment_status = 'Success' AND order_status <> 'Cancelled' THEN revenue ELSE 0 END) AS total_revenue
    FROM ecommerce_orders
    GROUP BY 1
)
SELECT
    order_month,
    total_revenue,
    ROUND(
        100.0 * (total_revenue - LAG(total_revenue) OVER (ORDER BY order_month))
        / NULLIF(LAG(total_revenue) OVER (ORDER BY order_month), 0),
        2
    ) AS mom_growth_pct
FROM monthly_revenue
ORDER BY order_month;

-- 11. Category performance
SELECT
    category,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN payment_status = 'Success' AND order_status <> 'Cancelled' THEN revenue ELSE 0 END) AS total_revenue,
    ROUND(AVG(CASE WHEN payment_status = 'Success' AND order_status <> 'Cancelled' THEN revenue END), 0) AS avg_successful_order_value
FROM ecommerce_orders
GROUP BY category
ORDER BY total_revenue DESC;

-- 12. Order status distribution
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS order_share_pct
FROM ecommerce_orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 13. Prepaid versus COD comparison
SELECT
    CASE
        WHEN payment_method = 'COD' THEN 'COD'
        ELSE 'Prepaid'
    END AS payment_group,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END) AS successful_payments,
    ROUND(100.0 * SUM(CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END) / COUNT(*), 2) AS payment_success_rate,
    SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND(100.0 * SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancellation_rate
FROM ecommerce_orders
GROUP BY 1
ORDER BY 1;

-- 14. Repeat customer analysis
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(*) AS total_orders,
        SUM(CASE WHEN payment_status = 'Success' AND order_status <> 'Cancelled' THEN revenue ELSE 0 END) AS total_revenue
    FROM ecommerce_orders
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN total_orders = 1 THEN 1 ELSE 0 END) AS one_time_customers,
    SUM(CASE WHEN total_orders >= 2 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(100.0 * SUM(CASE WHEN total_orders >= 2 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_customer_rate
FROM customer_orders;

-- 15. Optional net revenue view excluding returns as well as cancellations
SELECT
    SUM(CASE WHEN payment_status = 'Success' AND order_status NOT IN ('Cancelled', 'Returned') THEN revenue ELSE 0 END) AS net_revenue_excluding_returns
FROM ecommerce_orders;
