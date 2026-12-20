USE RetailReturnsDB;

SELECT
    p.product_id,
    p.product_name,
    SUM(s.quantity_sold) AS total_sold,
    COALESCE(SUM(r.return_quantity), 0) AS total_returned,
    ROUND(
        COALESCE(SUM(r.return_quantity), 0) * 100.0 /
        SUM(s.quantity_sold), 2
    ) AS return_rate
FROM products p
JOIN sales s ON p.product_id = s.product_id
LEFT JOIN returns r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
HAVING return_rate > 10;


SELECT
    c.customer_id,
    c.customer_name,
    r.return_id,
    r.return_date,
    r.refund_amount
FROM customers c
JOIN returns r
    ON c.customer_id = r.customer_id
WHERE r.refund_amount IS NULL;


SELECT
    s.store_id,
    s.store_name,
    SUM(r.refund_amount) AS total_refund
FROM stores s
JOIN returns r
    ON s.store_id = r.store_id
GROUP BY s.store_id, s.store_name
ORDER BY total_refund DESC;


SELECT
    e.employee_id,
    e.employee_name,
    m.employee_name AS manager_name
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id;


SELECT
    c.customer_id,
    c.customer_name,
    COUNT(r.return_id) AS total_returns
FROM customers c
JOIN returns r
    ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_returns DESC;


SELECT
    p.product_id,
    p.product_name
FROM products p
LEFT JOIN returns r
    ON p.product_id = r.product_id
WHERE r.return_id IS NULL;


SELECT
    s.store_id,
    s.store_name
FROM stores s
LEFT JOIN returns r
    ON s.store_id = r.store_id
WHERE r.return_id IS NULL;


SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(r.refund_amount), 0) AS total_refund
FROM customers c
LEFT JOIN returns r
    ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_refund DESC;


SELECT
    e.employee_id,
    e.employee_name,
    COUNT(r.return_id) AS total_returns,
    COALESCE(SUM(r.refund_amount), 0) AS total_refund
FROM employees e
LEFT JOIN returns r
    ON e.employee_id = r.employee_id
GROUP BY e.employee_id, e.employee_name
ORDER BY total_returns DESC;


SELECT
    p.product_id,
    p.product_name,
    SUM(r.refund_amount) AS total_refund
FROM products p
JOIN returns r
    ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_refund DESC;