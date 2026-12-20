-- TASK 2: SQL Functions

SELECT
    c.customer_id,
    UPPER(c.customer_name) AS customer_name,
    CONCAT(
        'Customer: ', c.customer_name,
        ' | City: ', c.city
    ) AS customer_details,
    o.order_id,
    o.order_date,
    DATEDIFF(CURDATE(), o.order_date) AS days_since_order,
    FORMAT(SUM(oi.quantity * oi.unit_price), 2) AS formatted_amount,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_amount
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.order_date
ORDER BY o.order_date DESC;