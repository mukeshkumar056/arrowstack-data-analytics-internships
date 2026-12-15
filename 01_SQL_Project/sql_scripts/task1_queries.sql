-- ============================================================
-- ARROWSTACK DATA ANALYTICS INTERNSHIP
-- Task 1: Multi-Table SQL Queries & Cohort Retention Analysis
-- Database: arrowstack_ecom
-- Tool: MySQL 8.0
-- ============================================================

USE arrowstack_ecom;

-- ============================================================
-- QUERY 1: Database Overview 
-- ============================================================
SELECT 'Total Customers' AS metric, COUNT(*) AS value FROM customers
UNION ALL
SELECT 'Total Products', COUNT(*) FROM products
UNION ALL
SELECT 'Total Orders', COUNT(*) FROM orders
UNION ALL
SELECT 'Total Order Items', COUNT(*) FROM order_items;


-- ============================================================
-- QUERY 2: Top 10 Customers by Revenue
-- ============================================================
SELECT c.customer_id, c.customer_name, c.city, COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue,
    RANK() OVER (ORDER BY SUM(oi.quantity * oi.unit_price) DESC) AS revenue_rank
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY revenue_rank
LIMIT 10;


-- ============================================================
-- QUERY 3: City-wise Revenue Analysis
-- ============================================================
SELECT  c.city, COUNT(DISTINCT c.customer_id) AS unique_customers, COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue,
    ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.city
ORDER BY total_revenue DESC;


-- ============================================================
-- QUERY 4: Acquisition Channel Performance
-- ============================================================
SELECT c.acquisition_channel, COUNT(DISTINCT c.customer_id) AS total_customers,
	COUNT(DISTINCT o.order_id) AS total_orders, 
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue,
    ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT c.customer_id), 2) AS revenue_per_customer
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.acquisition_channel
ORDER BY total_revenue DESC;


-- ============================================================
-- QUERY 5: Product Category Performance + Profit
-- ============================================================
SELECT p.category, COUNT(DISTINCT oi.order_id) AS orders_containing, SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue, ROUND(SUM(oi.quantity * p.unit_cost), 2) AS total_cost,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.unit_cost)), 2) AS total_profit,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.unit_cost)) * 100.0 / SUM(oi.quantity * oi.unit_price), 2) AS profit_margin_pct
FROM products p
INNER JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_profit DESC;


-- ============================================================
-- QUERY 6: Top 10 Best-Selling Products
-- ============================================================
SELECT p.product_id, p.product_name, p.category,
    SUM(oi.quantity) AS units_sold, 
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.unit_cost)), 2) AS profit
FROM products p
INNER JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY units_sold DESC
LIMIT 10;


-- ============================================================
-- QUERY 7: Month-over-Month Revenue Growth
-- ============================================================
WITH MonthlyRevenue AS (
    SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue, COUNT(DISTINCT o.order_id) AS orders
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT month, revenue, orders, LAG(revenue) OVER (ORDER BY month) AS prev_month_revenue,
    ROUND(((revenue - LAG(revenue) OVER (ORDER BY month)) / LAG(revenue) OVER (ORDER BY month)) * 100, 2) AS growth_pct
FROM MonthlyRevenue
ORDER BY month;


-- ============================================================
-- QUERY 8: Cohort Retention Analysis
-- ============================================================
WITH FirstOrder AS (
    SELECT o.customer_id, MIN(o.order_date) AS first_order_date
    FROM orders o
    GROUP BY o.customer_id
),
CohortData AS (
    SELECT o.customer_id, DATE_FORMAT(f.first_order_date, '%Y-%m') AS cohort_month,
	TIMESTAMPDIFF(MONTH, f.first_order_date, o.order_date) AS month_offset
    FROM orders o
    INNER JOIN FirstOrder f ON o.customer_id = f.customer_id
),
CohortSize AS (
    SELECT cohort_month, COUNT(DISTINCT customer_id) AS total_customers
    FROM CohortData
    GROUP BY cohort_month
)
SELECT cd.cohort_month, cs.total_customers AS cohort_size,
    COUNT(DISTINCT CASE WHEN month_offset = 0 THEN cd.customer_id END) AS month_0,
    COUNT(DISTINCT CASE WHEN month_offset = 1 THEN cd.customer_id END) AS month_1,
    COUNT(DISTINCT CASE WHEN month_offset = 2 THEN cd.customer_id END) AS month_2,
    COUNT(DISTINCT CASE WHEN month_offset = 3 THEN cd.customer_id END) AS month_3
FROM CohortData cd
INNER JOIN CohortSize cs ON cd.cohort_month = cs.cohort_month
GROUP BY cd.cohort_month, cs.total_customers
ORDER BY cd.cohort_month;


-- ============================================================
-- QUERY 9: Data Quality Validation
-- ============================================================
SELECT 'Orders with invalid customer' AS check_name, COUNT(*) AS issues
FROM orders o LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL
UNION ALL
SELECT 'Order items with invalid product', COUNT(*)
FROM order_items oi LEFT JOIN products p ON oi.product_id = p.product_id
WHERE p.product_id IS NULL
UNION ALL
SELECT 'Negative or zero quantity', COUNT(*)
FROM order_items WHERE quantity <= 0
UNION ALL
SELECT 'Negative or zero unit price', COUNT(*)
FROM order_items WHERE unit_price <= 0
UNION ALL
SELECT 'Duplicate customer names', COUNT(*) - COUNT(DISTINCT customer_name)
FROM customers;