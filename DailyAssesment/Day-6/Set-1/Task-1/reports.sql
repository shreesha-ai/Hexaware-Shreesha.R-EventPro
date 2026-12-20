
CREATE DATABASE IF NOT EXISTS retailsalesdb;
USE retailsalesdb;

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE IF NOT EXISTS payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    amount DECIMAL(10,2)
);

INSERT IGNORE INTO customers VALUES
(1, 'Arun', 'Coimbatore'),
(2, 'Priya', 'Chennai'),
(3, 'Karthik', 'Pollachi'),
(4, 'Divya', 'Coimbatore'),
(5, 'Ravi', 'Chennai'),
(6, 'Meena', 'Pollachi');

INSERT IGNORE INTO products VALUES
(1, 'Laptop', 'Electronics'),
(2, 'Mobile', 'Electronics'),
(3, 'Shoes', 'Fashion'),
(4, 'Watch', 'Fashion'),
(5, 'Rice Cooker', 'Home Appliances');

INSERT IGNORE INTO orders VALUES
(101, 1, '2026-01-05'),
(102, 1, '2026-01-10'),
(103, 1, '2026-02-15'),
(104, 1, '2026-03-20'),
(105, 2, '2026-01-12'),
(106, 2, '2026-02-18'),
(107, 3, '2026-03-05'),
(108, 3, '2026-03-25'),
(109, 4, '2026-04-10'),
(110, 5, '2026-04-15');

INSERT IGNORE INTO order_items VALUES
(1, 101, 1, 1, 50000),
(2, 101, 2, 2, 15000),
(3, 102, 3, 2, 2000),
(4, 103, 4, 1, 3000),
(5, 104, 5, 1, 2500),
(6, 105, 1, 1, 50000),
(7, 106, 2, 1, 15000),
(8, 107, 3, 3, 2000),
(9, 108, 4, 2, 3000),
(10, 109, 5, 2, 2500),
(11, 110, 2, 1, 15000);

INSERT IGNORE INTO payments VALUES
(201, 101, '2026-01-05', 80000),
(202, 102, '2026-01-10', 4000),
(203, 105, '2026-01-12', 50000),
(204, 106, '2026-02-18', 15000),
(205, 107, '2026-03-05', 6000),
(206, 109, '2026-04-10', 5000);


-- QUERY 1: Top 5 Products by Revenue

SELECT
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;


-- QUERY 2: Month-wise Sales

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;


-- QUERY 3: Customers with More Than 3 Orders (HAVING)

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;


-- QUERY 4: Average Basket Value per City

SELECT
    c.city,
    ROUND(AVG(ov.order_total), 2) AS average_basket_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) ov ON o.order_id = ov.order_id
GROUP BY c.city;


-- QUERY 5: Orders Without Payment (LEFT JOIN)

SELECT
    o.order_id,
    o.customer_id,
    o.order_date
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;


-- QUERY 6: Customers with No Orders

SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- QUERY 7: Product Category Revenue Share

SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS category_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) * 100.0 /
        (SELECT SUM(quantity * unit_price) FROM order_items),
        2
    ) AS revenue_percentage
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;


-- QUERY 8: Day with Highest Sales

SELECT
    DATE(o.order_date) AS sales_day,
    SUM(oi.quantity * oi.unit_price) AS daily_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE(o.order_date)
ORDER BY daily_sales DESC
LIMIT 1;
