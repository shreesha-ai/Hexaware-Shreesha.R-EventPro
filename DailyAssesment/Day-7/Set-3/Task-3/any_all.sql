USE RetailReturnsDB;

-- Query 1: Stores with refunds greater than ANY other store in the same region

SELECT
    s.store_id,
    s.store_name,
    s.region,
    SUM(r.refund_amount) AS total_refund
FROM stores s
JOIN returns r
    ON s.store_id = r.store_id
GROUP BY s.store_id, s.store_name, s.region
HAVING SUM(r.refund_amount) > ANY (
    SELECT SUM(r2.refund_amount)
    FROM returns r2
    JOIN stores s2
        ON r2.store_id = s2.store_id
    WHERE s2.region = s.region
    GROUP BY s2.store_id
);


-- Query 2: Stores with refunds greater than ALL other stores in the same region

SELECT
    s.store_id,
    s.store_name,
    s.region,
    SUM(r.refund_amount) AS total_refund
FROM stores s
JOIN returns r
    ON s.store_id = r.store_id
GROUP BY s.store_id, s.store_name, s.region
HAVING SUM(r.refund_amount) > ALL (
    SELECT SUM(r2.refund_amount)
    FROM returns r2
    JOIN stores s2
        ON r2.store_id = s2.store_id
    WHERE s2.region = s.region
      AND s2.store_id <> s.store_id
    GROUP BY s2.store_id
);