
USE LogisticsDB;

-- 1. IN: CUSTOMERS WHO SHIPPED TO EVERY HUB
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT h.hub_id
    FROM hubs h
    WHERE NOT EXISTS (
        SELECT 1
        FROM shipments sh
        WHERE sh.customer_id = c.customer_id
          AND sh.destination_hub_id = h.hub_id
    )
);


-- 2. EXISTS: CUSTOMERS WHO HAVE AT LEAST ONE SHIPMENT
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM shipments sh
    WHERE sh.customer_id = c.customer_id
);


-- 3. ANY: SHIPMENTS COSTING MORE THAN ANY SHIPMENT FROM HUB 1
SELECT
    shipment_id,
    hub_id,
    shipping_cost
FROM shipments
WHERE shipping_cost > ANY (
    SELECT shipping_cost
    FROM shipments
    WHERE hub_id = 1
);


-- 4. ALL: SHIPMENTS COSTING MORE THAN ALL SHIPMENTS FROM HUB 2
SELECT
    shipment_id,
    hub_id,
    shipping_cost
FROM shipments
WHERE shipping_cost > ALL (
    SELECT shipping_cost
    FROM shipments
    WHERE hub_id = 2
);


-- 5. CARRIERS WHOSE AVERAGE DELAY IS ABOVE THE OVERALL AVERAGE
SELECT
    ca.carrier_id,
    ca.carrier_name,
    AVG(DATEDIFF(sh.delivery_date, sh.shipment_date)) AS average_delay
FROM carriers ca
INNER JOIN shipments sh
    ON ca.carrier_id = sh.carrier_id
GROUP BY ca.carrier_id, ca.carrier_name
HAVING AVG(DATEDIFF(sh.delivery_date, sh.shipment_date)) > (
    SELECT AVG(DATEDIFF(delivery_date, shipment_date))
    FROM shipments
);
