
USE RetailInventoryDB;

START TRANSACTION;

SELECT product_id, product_name, stock
FROM products
WHERE product_id = 1
FOR UPDATE;

UPDATE products
SET stock = stock - 2
WHERE product_id = 1
AND stock >= 2;

INSERT INTO orders
(customer_name, order_date, order_status)
VALUES
('Arun', NOW(), 'Paid');

SET @new_order_id = LAST_INSERT_ID();

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(@new_order_id, 1, 2, 50000);

COMMIT;

SELECT * FROM products WHERE product_id = 1;
SELECT * FROM orders;
SELECT * FROM order_items;

START TRANSACTION;

UPDATE products
SET stock = stock - 100
WHERE product_id = 1
AND stock >= 100;

SELECT ROW_COUNT() AS rows_updated;

ROLLBACK;

SELECT product_id, product_name, stock
FROM products
WHERE product_id = 1;
