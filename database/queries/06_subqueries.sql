/*
=====================================================
RetailSphere Analytics
Topic : Subqueries
=====================================================
*/

---------------------------------------------------------
-- 1. Customers Above Average Spending
---------------------------------------------------------
SELECT
    customer_id,
    first_name,
    last_name,
    total_spent
FROM (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        SUM(o.total_amount) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
) t
WHERE total_spent >
(
    SELECT AVG(total_spent)
    FROM (
        SELECT SUM(total_amount) total_spent
        FROM orders
        GROUP BY customer_id
    ) x
)
ORDER BY total_spent DESC;

---------------------------------------------------------
-- 2. Products Costing More Than Average
---------------------------------------------------------
SELECT
    product_name,
    selling_price
FROM products
WHERE selling_price >
(
    SELECT AVG(selling_price)
    FROM products
)
ORDER BY selling_price DESC;

---------------------------------------------------------
-- 3. Orders Above Average Value
---------------------------------------------------------
SELECT
    order_id,
    total_amount
FROM orders
WHERE total_amount >
(
    SELECT AVG(total_amount)
    FROM orders
)
ORDER BY total_amount DESC;

---------------------------------------------------------
-- 4. Highest Revenue State
---------------------------------------------------------
SELECT *
FROM
(
    SELECT
        c.state,
        SUM(o.total_amount) revenue
    FROM customers c
    JOIN orders o
        ON c.customer_id=o.customer_id
    GROUP BY c.state
) s
WHERE revenue =
(
    SELECT MAX(revenue)
    FROM
    (
        SELECT
            SUM(o.total_amount) revenue
        FROM customers c
        JOIN orders o
            ON c.customer_id=o.customer_id
        GROUP BY c.state
    ) x
);

---------------------------------------------------------
-- 5. Customers Who Never Ordered
---------------------------------------------------------
SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE customer_id NOT IN
(
    SELECT customer_id
    FROM orders
);

---------------------------------------------------------
-- 6. Products Never Ordered
---------------------------------------------------------
SELECT
    product_id,
    product_name
FROM products
WHERE product_id NOT IN
(
    SELECT DISTINCT product_id
    FROM order_items
);