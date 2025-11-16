use ecommerce_db;
USE ecommerce_db;

-- INSERT into customers
INSERT INTO customers (first_name, last_name, email, phone)
VALUES ('Asha', 'Sharma', 'asha@example.com', '9000000001');

INSERT INTO customers (first_name, last_name, email)
VALUES ('Ravi', 'Singh', 'ravi@example.com'); -- phone NULL

INSERT INTO customers (first_name, last_name, email, phone)
VALUES ('Sita', 'Verma', 'sita@example.com', '9000000003');

-- INSERT into categories
INSERT INTO categories (name, description) VALUES ('Electronics', 'Gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'All kinds of books');

-- INSERT into products (category_id must match existing category ids)
INSERT INTO products (category_id, name, price, stock, sku)
VALUES (1, 'Bluetooth Speaker', 1499.00, 30, 'SPK-001');

INSERT INTO products (category_id, name, price, stock, sku)
VALUES (1, 'Wireless Mouse', 799.00, 100, 'MSE-002');

-- INSERT into orders (customer_id references customers)
INSERT INTO orders (customer_id, total_amount, shipping_address_id)
VALUES (1, 1499.00, NULL); -- shipping_address NULL for now

INSERT INTO orders (customer_id, total_amount, shipping_address_id)
VALUES (2, 2298.00, NULL);

-- INSERT into order_items
INSERT INTO order_items (order_id, product_id, quantity, price_each)
VALUES (1, 1, 1, 1499.00);

INSERT INTO order_items (order_id, product_id, quantity, price_each)
VALUES (2, 1, 1, 1499.00);

-- INSERT into payments
INSERT INTO payments (order_id, paid_amount, payment_method, transaction_id)
VALUES (1, 1499.00, 'UPI', 'TXN1001');

-- NULL rows dekhne ke liye run karo
SELECT customer_id, first_name, last_name, phone
FROM customers
WHERE phone IS NULL;

-- 
UPDATE customers
SET phone = '9000000002'
WHERE customer_id = 2;

-- 
ALTER TABLE customers
MODIFY phone VARCHAR(20) DEFAULT 'Not Provided';

-- update multiple rows kaise karte hain
UPDATE products
SET price = price * 1.10
WHERE category_id = 1; -- electronics

-- Delete 
DELETE FROM customers
WHERE customer_id = 3;

--
SELECT * FROM customers LIMIT 10;
SELECT * FROM products LIMIT 10;
SELECT o.order_id, o.customer_id, oi.product_id, oi.quantity
FROM orders o JOIN order_items oi ON o.order_id = oi.order_id;