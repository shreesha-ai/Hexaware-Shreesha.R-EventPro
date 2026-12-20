USE RetailReturnsDB;

-- Query 1: Using IN

SELECT
    customer_id,
    customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM returns
);


-- Query 2: Using NOT IN

SELECT
    customer_id,
    customer_name
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM returns
);


-- Query 3: Demonstrating NULL Pitfall in NOT IN

SELECT
    customer_id,
    customer_name
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM returns
    UNION
    SELECT NULL
);


-- Query 4: Correcting NULL Pitfall using NOT EXISTS

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM returns r
    WHERE r.customer_id = c.customer_id
);