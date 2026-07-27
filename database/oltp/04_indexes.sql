-- Customers
CREATE INDEX idx_customer_city
ON customers(city);

CREATE INDEX idx_customer_state
ON customers(state);

-- Orders
CREATE INDEX idx_orders_customer
ON orders(customer_id);

CREATE INDEX idx_orders_date
ON orders(order_date);

CREATE INDEX idx_orders_status
ON orders(status);

-- Products
CREATE INDEX idx_products_category
ON products(category_id);

CREATE INDEX idx_products_supplier
ON products(supplier_id);

-- Order Items
CREATE INDEX idx_orderitems_order
ON order_items(order_id);

CREATE INDEX idx_orderitems_product
ON order_items(product_id);

-- Payments
CREATE INDEX idx_payments_order
ON payments(order_id);

-- Shipments
CREATE INDEX idx_shipments_order
ON shipments(order_id);

-- Reviews
CREATE INDEX idx_reviews_order
ON reviews(order_id);

-- Inventory
CREATE INDEX idx_inventory_product
ON inventory(product_id);

CREATE INDEX idx_inventory_warehouse
ON inventory(warehouse_id);