USE retailsalesdb;

SELECT
    COUNT(*) AS total_payments,
    COUNT(payment_id) AS payments_with_id,
    COUNT(order_id) AS payments_with_order_id
FROM payments;

SELECT
    AVG(quantity) AS average_quantity,
    COUNT(*) AS total_items,
    COUNT(quantity) AS items_with_quantity
FROM order_items;

SELECT
    COUNT(*) AS total_customers,
    COUNT(city) AS customers_with_city
FROM customers;