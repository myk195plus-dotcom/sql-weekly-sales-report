-- =========================================================
-- UK Online Retail - Weekly Sales Snapshot Report
-- Step 2: Analysis queries
-- =========================================================
-- Business question this project answers:
-- "How is the store performing week over week - revenue,
--  orders, customers, and cancellations?"
-- =========================================================

USE kaggle_retail;

-- ---------------------------------------------------------
-- 1. Weekly revenue and order count
-- ---------------------------------------------------------
SELECT
    YEARWEEK(InvoiceDate, 1) AS sales_week,
    MIN(DATE(InvoiceDate))   AS week_start,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    SUM(Quantity * UnitPrice) AS total_revenue
FROM online_retail
WHERE InvoiceNo NOT LIKE 'C%'      -- exclude cancelled orders (gross sales view)
GROUP BY sales_week
ORDER BY sales_week;


-- ---------------------------------------------------------
-- 2. Weekly revenue + unique customers + average order value
-- ---------------------------------------------------------
SELECT
    YEARWEEK(InvoiceDate, 1) AS sales_week,
    MIN(DATE(InvoiceDate))    AS week_start,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    SUM(Quantity * UnitPrice) AS total_revenue,
    ROUND(SUM(Quantity * UnitPrice) / COUNT(DISTINCT InvoiceNo), 2) AS avg_order_value
FROM online_retail
WHERE InvoiceNo NOT LIKE 'C%'
GROUP BY sales_week
ORDER BY sales_week;


-- ---------------------------------------------------------
-- 3. Weekly cancellations / returns
-- ---------------------------------------------------------
SELECT
    YEARWEEK(InvoiceDate, 1) AS sales_week,
    COUNT(DISTINCT InvoiceNo) AS cancelled_orders,
    SUM(Quantity * UnitPrice) AS revenue_lost      -- negative: Quantity is already negative for cancellations
FROM online_retail
WHERE InvoiceNo LIKE 'C%'
GROUP BY sales_week
ORDER BY sales_week;


-- ---------------------------------------------------------
-- 4. New vs returning customers per week
-- ---------------------------------------------------------
-- Logic:
--   a) find every (customer, week) pair where they placed an order
--   b) find each customer's very first purchase week
--   c) join the two: if the week matches their first week -> "new"
--      if it's later than their first week -> "returning"
-- ---------------------------------------------------------
SELECT
    o.sales_week,
    SUM(CASE WHEN o.sales_week = f.first_week THEN 1 ELSE 0 END) AS new_customers,
    SUM(CASE WHEN o.sales_week > f.first_week THEN 1 ELSE 0 END) AS returning_customer_orders
FROM (
    SELECT DISTINCT CustomerID, YEARWEEK(InvoiceDate, 1) AS sales_week
    FROM online_retail
    WHERE InvoiceNo NOT LIKE 'C%' AND CustomerID IS NOT NULL
) o
JOIN (
    SELECT CustomerID, MIN(YEARWEEK(InvoiceDate, 1)) AS first_week
    FROM online_retail
    WHERE InvoiceNo NOT LIKE 'C%' AND CustomerID IS NOT NULL
    GROUP BY CustomerID
) f
    ON o.CustomerID = f.CustomerID
GROUP BY o.sales_week
ORDER BY o.sales_week;
