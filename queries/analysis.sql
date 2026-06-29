-- ============================================================
-- Retail Sales Analysis Queries
-- Run against retail.db after loading data/seed.sql
-- ============================================================


-- ============================================================
-- SECTION 1: BASIC AGGREGATIONS
-- ============================================================

-- Query 1: Total revenue across all sales
-- Revenue = price * quantity for each line item
SELECT
    ROUND(SUM(p.price * s.quantity), 2) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id;


-- Query 2: Total revenue by product category
SELECT
    p.category,
    ROUND(SUM(p.price * s.quantity), 2) AS revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;


-- Query 3: Top 5 products by total revenue
SELECT
    p.product_name,
    p.category,
    SUM(s.quantity)                        AS units_sold,
    ROUND(SUM(p.price * s.quantity), 2)    AS revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY revenue DESC
LIMIT 5;


-- Query 4: Number of orders and total spend per customer
SELECT
    c.customer_name,
    c.segment,
    COUNT(s.sale_id)                        AS order_count,
    ROUND(SUM(p.price * s.quantity), 2)     AS total_spend
FROM customers c
JOIN sales s      ON c.customer_id = s.customer_id
JOIN products p   ON s.product_id  = p.product_id
GROUP BY c.customer_id, c.customer_name, c.segment
ORDER BY total_spend DESC;


-- Query 5: Customers who have never placed an order (LEFT JOIN)
SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL;


-- ============================================================
-- SECTION 2: FILTERING & SUBQUERIES
-- ============================================================

-- Query 6: Average revenue per sale (using subquery)
SELECT
    ROUND(AVG(sale_revenue), 2) AS avg_sale_revenue
FROM (
    SELECT
        s.sale_id,
        SUM(p.price * s.quantity) AS sale_revenue
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY s.sale_id
) AS sale_totals;


-- Query 7: Monthly revenue trend
-- SQLite: use SUBSTR for date parts; PostgreSQL: use TO_CHAR or DATE_TRUNC
SELECT
    SUBSTR(s.sale_date, 1, 7)               AS month,        -- 'YYYY-MM'
    COUNT(s.sale_id)                         AS num_sales,
    ROUND(SUM(p.price * s.quantity), 2)      AS monthly_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY month
ORDER BY month;


-- Query 8: High-value customers (total spend > $300) using HAVING
SELECT
    c.customer_name,
    ROUND(SUM(p.price * s.quantity), 2) AS total_spend
FROM customers c
JOIN sales s    ON c.customer_id = s.customer_id
JOIN products p ON s.product_id  = p.product_id
GROUP BY c.customer_id, c.customer_name
HAVING total_spend > 300
ORDER BY total_spend DESC;


-- Query 9: Product profit margin per unit and overall profit
SELECT
    p.product_name,
    p.category,
    p.cost,
    p.price,
    ROUND(p.price - p.cost, 2)                      AS margin_per_unit,
    ROUND((p.price - p.cost) / p.price * 100, 1)    AS margin_pct,
    SUM(s.quantity)                                  AS units_sold,
    ROUND((p.price - p.cost) * SUM(s.quantity), 2)  AS total_profit
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name, p.category, p.cost, p.price
ORDER BY total_profit DESC;


-- Query 10: Revenue by customer city
SELECT
    c.city,
    COUNT(DISTINCT c.customer_id)           AS num_customers,
    COUNT(s.sale_id)                         AS num_sales,
    ROUND(SUM(p.price * s.quantity), 2)      AS revenue
FROM customers c
JOIN sales s    ON c.customer_id = s.customer_id
JOIN products p ON s.product_id  = p.product_id
GROUP BY c.city
ORDER BY revenue DESC;


-- ============================================================
-- SECTION 3: WINDOW FUNCTIONS
-- ============================================================

-- Query 11: Running total revenue ordered by sale date
SELECT
    s.sale_date,
    p.product_name,
    ROUND(p.price * s.quantity, 2)                          AS sale_revenue,
    ROUND(
        SUM(p.price * s.quantity) OVER (ORDER BY s.sale_date, s.sale_id),
    2)                                                       AS running_total
FROM sales s
JOIN products p ON s.product_id = p.product_id
ORDER BY s.sale_date, s.sale_id;


-- Query 12: Rank products by total revenue using RANK()
SELECT
    p.product_name,
    p.category,
    ROUND(SUM(p.price * s.quantity), 2