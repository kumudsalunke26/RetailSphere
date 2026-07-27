-- =====================================================
-- RetailSphere
-- WINDOW FUNCTIONS
-- =====================================================

---------------------------------------------------------
-- 1. Rank Customers by Total Spending
---------------------------------------------------------
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(o.total_amount) AS total_spent,
    RANK() OVER (
        ORDER BY SUM(o.total_amount) DESC
    ) AS customer_rank
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

---------------------------------------------------------
-- 2. Dense Rank Products by Selling Price
---------------------------------------------------------
SELECT
    product_name,
    selling_price,
    DENSE_RANK() OVER (
        ORDER BY selling_price DESC
    ) AS price_rank
FROM products;

---------------------------------------------------------
-- 3. Row Number for Orders
---------------------------------------------------------
SELECT
    order_id,
    order_date,
    ROW_NUMBER() OVER (
        ORDER BY order_date
    ) AS order_sequence
FROM orders;

---------------------------------------------------------
-- 4. Running Revenue
---------------------------------------------------------
SELECT
    order_date::DATE,
    SUM(total_amount) AS daily_revenue,
    SUM(SUM(total_amount))
        OVER (
            ORDER BY order_date::DATE
        ) AS running_revenue
FROM orders
GROUP BY order_date::DATE
ORDER BY order_date::DATE;

---------------------------------------------------------
-- 5. Moving Average Revenue (7 Days)
---------------------------------------------------------
SELECT
    order_date::DATE,
    SUM(total_amount) AS daily_revenue,
    ROUND(
        AVG(SUM(total_amount))
        OVER (
            ORDER BY order_date::DATE
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS moving_average
FROM orders
GROUP BY order_date::DATE
ORDER BY order_date::DATE;

---------------------------------------------------------
-- 6. Top 5 Orders per State
---------------------------------------------------------
SELECT *
FROM (
    SELECT
        c.state,
        o.order_id,
        o.total_amount,
        ROW_NUMBER() OVER (
            PARTITION BY c.state
            ORDER BY o.total_amount DESC
        ) AS rn
    FROM orders o
    JOIN customers c
    ON o.customer_id = c.customer_id
) ranked
WHERE rn <= 5;

---------------------------------------------------------
-- 7. Revenue Rank by State
---------------------------------------------------------
SELECT
    state,
    revenue,
    RANK() OVER (
        ORDER BY revenue DESC
    ) AS revenue_rank
FROM (
    SELECT
        c.state,
        SUM(o.total_amount) AS revenue
    FROM orders o
    JOIN customers c
    ON o.customer_id = c.customer_id
    GROUP BY c.state
) s;

---------------------------------------------------------
-- 8. Highest Rated Reviews
---------------------------------------------------------
SELECT
    review_id,
    rating,
    DENSE_RANK() OVER (
        ORDER BY rating DESC
    ) AS rating_rank
FROM reviews;

---------------------------------------------------------
-- 9. Product Price Percentile
---------------------------------------------------------
SELECT
    product_name,
    selling_price,
    PERCENT_RANK() OVER (
        ORDER BY selling_price
    ) AS percentile_rank
FROM products;

---------------------------------------------------------
-- 10. Revenue Contribution %
---------------------------------------------------------
SELECT
    order_id,
    total_amount,
    ROUND(
        (total_amount / SUM(total_amount) OVER ()) * 100,
        2
    ) AS revenue_percent
FROM orders;