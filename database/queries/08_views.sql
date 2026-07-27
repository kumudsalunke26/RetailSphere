/*
=====================================================
RetailSphere Analytics
Topic : SQL Views
Author : Kumud Salunke
=====================================================

Purpose:
- Simplify reporting queries
- Provide reusable business views
- Serve as the data source for Power BI dashboards
=====================================================
*/

---------------------------------------------------------
-- 1. Customer Order Summary
---------------------------------------------------------

CREATE OR REPLACE VIEW public.vw_customer_orders AS
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS total_orders,
    ROUND(COALESCE(SUM(o.total_amount),0),2) AS total_spent
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name;

---------------------------------------------------------
-- 2. Product Sales Summary
---------------------------------------------------------

CREATE OR REPLACE VIEW public.vw_product_sales AS
SELECT
    p.product_id,
    p.product_name,
    COALESCE(c.category_name, 'Unknown') AS category_name,
    COALESCE(SUM(oi.quantity), 0) AS units_sold,
    ROUND(COALESCE(SUM(oi.quantity * oi.selling_price), 0), 2) AS revenue
FROM products p
LEFT JOIN categories c
    ON p.category_id = c.category_id
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name,
    c.category_name;

---------------------------------------------------------
-- 3. Monthly Revenue
---------------------------------------------------------

CREATE OR REPLACE VIEW public.vw_monthly_revenue AS
SELECT
    DATE_TRUNC('month', order_date)::DATE AS month,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(total_amount)::NUMERIC, 2) AS revenue
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY DATE_TRUNC('month', order_date);

---------------------------------------------------------
-- 4. Revenue by State
---------------------------------------------------------

CREATE OR REPLACE VIEW public.vw_state_revenue AS
SELECT
    c.state,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.total_amount),2) AS revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.state;

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'orders';
---------------------------------------------------------
-- 5. Inventory Status
---------------------------------------------------------

CREATE OR REPLACE VIEW public.vw_inventory_status AS
SELECT
    w.warehouse_name,
    p.product_name,
    i.stock_quantity,
    i.reorder_level,
    CASE
        WHEN i.stock_quantity <= i.reorder_level THEN 'Low Stock'
        ELSE 'In Stock'
    END AS inventory_status
FROM inventory i
JOIN warehouses w
ON i.warehouse_id = w.warehouse_id
JOIN products p
ON i.product_id = p.product_id;


SELECT *
FROM pg_views
WHERE viewname = 'vw_state_revenue';


SELECT schemaname, viewname
FROM pg_views
WHERE schemaname = 'public';

SELECT * FROM public.vw_monthly_revenue;

SELECT * FROM public.vw_product_sales LIMIT 10;

SELECT * FROM public.vw_inventory_status LIMIT 10;

SELECT * FROM public.vw_customer_orders LIMIT 10;

SELECT * FROM public.vw_state_revenue;
