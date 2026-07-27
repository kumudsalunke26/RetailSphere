-- Customers
SELECT * FROM customers
WHERE first_name IS NULL
   OR last_name IS NULL
   OR email IS NULL
   OR phone IS NULL;

-- Products
SELECT *
FROM products
WHERE category_id IS NULL
   OR supplier_id IS NULL
   OR selling_price IS NULL;

-- Orders
SELECT *
FROM orders
WHERE total_amount IS NULL;

-- Payments
SELECT *
FROM payments
WHERE payment_amount IS NULL;

-- Reviews
SELECT *
FROM reviews
WHERE rating IS NULL;