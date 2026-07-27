/*
=====================================================
RetailSphere Analytics
Topic : Common Table Expressions (CTEs)
=====================================================
*/

---------------------------------------------------------
-- 1. Customers Spending Above Average
---------------------------------------------------------
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        SUM(o.total_amount) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT *
FROM customer_spending
WHERE total_spent > (
    SELECT AVG(total_spent)
    FROM customer_spending
)
ORDER BY total_spent DESC;

---------------------------------------------------------
-- 2. Top 10 Customers
---------------------------------------------------------
WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.first_name,
        SUM(o.total_amount) AS revenue
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.first_name
)
SELECT *
FROM customer_sales
ORDER BY revenue DESC
LIMIT 10;

---------------------------------------------------------
-- 3. Monthly Revenue
---------------------------------------------------------
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', order_date) AS month,
        SUM(total_amount) AS revenue
    FROM orders
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT *
FROM monthly_sales
ORDER BY month;

---------------------------------------------------------
-- 4. Category Revenue
---------------------------------------------------------
WITH category_sales AS (
    SELECT
        c.category_name,
        SUM(oi.selling_price * oi.quantity) AS revenue
    FROM order_items oi
    JOIN products p
        ON oi.product_id = p.product_id
    JOIN categories c
        ON p.category_id = c.category_id
    GROUP BY c.category_name
)
SELECT *
FROM category_sales
ORDER BY revenue DESC;

---------------------------------------------------------
-- 5. Customers With More Than 5 Orders
---------------------------------------------------------
WITH order_count AS (
    SELECT
        customer_id,
        COUNT(*) AS orders
    FROM orders
    GROUP BY customer_id
)
SELECT *
FROM order_count
WHERE orders > 5
ORDER BY orders DESC;

---------------------------------------------------------
-- 6. Daily Revenue
---------------------------------------------------------
WITH daily_sales AS (
    SELECT
        order_date::DATE AS sales_date,
        SUM(total_amount) AS revenue
    FROM orders
    GROUP BY order_date::DATE
)
SELECT *
FROM daily_sales
ORDER BY sales_date;

---------------------------------------------------------
-- 7. Best Selling Products
---------------------------------------------------------
WITH product_sales AS (
    SELECT
        product_id,
        SUM(quantity) AS total_sales
    FROM order_items
    GROUP BY product_id
)
SELECT
    p.product_name,
    ps.total_sales
FROM product_sales ps
JOIN products p
    ON ps.product_id = p.product_id
ORDER BY ps.total_sales DESC
LIMIT 20;

---------------------------------------------------------
-- 8. State Revenue
---------------------------------------------------------
WITH state_sales AS (
    SELECT
        c.state,
        SUM(o.total_amount) AS revenue
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.state
)
SELECT *
FROM state_sales
ORDER BY revenue DESC;