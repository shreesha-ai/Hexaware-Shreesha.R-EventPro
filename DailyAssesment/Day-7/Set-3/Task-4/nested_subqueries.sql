USE RetailReturnsDB;

-- Query 1: Customers who returned products with above-average refund amounts

SELECT
    customer_id,
    customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM returns
    WHERE refund_amount > (
        SELECT AVG(refund_amount)
        FROM returns
    )
);


-- Query 2: Stores whose total refunds are above the average store refund

SELECT
    store_id,
    store_name,
    total_refund
FROM (
    SELECT
        s.store_id,
        s.store_name,
        SUM(r.refund_amount) AS total_refund
    FROM stores s
    JOIN returns r
        ON s.store_id = r.store_id
    GROUP BY s.store_id, s.store_name
) AS store_refunds
WHERE total_refund > (
    SELECT AVG(total_refund)
    FROM (
        SELECT
            SUM(refund_amount) AS total_refund
        FROM returns
        GROUP BY store_id
    ) AS average_refunds
);