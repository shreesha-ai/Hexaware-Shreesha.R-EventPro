
USE LogisticsDB;

-- 1. SHIPMENTS WITH CUSTOMER, CARRIER AND HUB DETAILS
SELECT
    sh.shipment_id,
    c.customer_name,
    ca.carrier_name,
    h.hub_name,
    sh.status
FROM shipments sh
INNER JOIN customers c ON sh.customer_id = c.customer_id
INNER JOIN carriers ca ON sh.carrier_id = ca.carrier_id
INNER JOIN hubs h ON sh.hub_id = h.hub_id;


-- 2. SHIPMENTS DELAYED BY MORE THAN TWO DAYS
SELECT
    sh.shipment_id,
    ca.carrier_name,
    sh.shipment_date,
    sh.delivery_date,
    DATEDIFF(sh.delivery_date, sh.shipment_date) AS delivery_days
FROM shipments sh
INNER JOIN carriers ca ON sh.carrier_id = ca.carrier_id
WHERE DATEDIFF(sh.delivery_date, sh.shipment_date) > 2;


-- 3. HUBS WITH NO OUTBOUND SHIPMENTS
SELECT
    h.hub_id,
    h.hub_name
FROM hubs h
LEFT JOIN shipments sh ON h.hub_id = sh.hub_id
WHERE sh.shipment_id IS NULL;


-- 4. EMPLOYEES WITH THEIR SUPERVISORS (SELF JOIN)
SELECT
    e.employee_name AS employee,
    s.employee_name AS supervisor
FROM employees e
LEFT JOIN employees s ON e.supervisor_id = s.employee_id;


-- 5. ALL HUBS AND THEIR OUTBOUND SHIPMENTS
SELECT
    h.hub_name,
    sh.shipment_id
FROM hubs h
LEFT JOIN shipments sh ON h.hub_id = sh.hub_id;


-- 6. FULL OUTER JOIN SIMULATION: ALL CUSTOMERS AND SHIPMENTS
SELECT
    c.customer_id,
    c.customer_name,
    sh.shipment_id
FROM customers c
LEFT JOIN shipments sh ON c.customer_id = sh.customer_id

UNION

SELECT
    c.customer_id,
    c.customer_name,
    sh.shipment_id
FROM customers c
RIGHT JOIN shipments sh ON c.customer_id = sh.customer_id;


-- 7. SHIPMENTS WITH DELIVERY EVENTS
SELECT
    sh.shipment_id,
    sh.status,
    de.event_status,
    de.location,
    de.event_date
FROM shipments sh
INNER JOIN delivery_events de
    ON sh.shipment_id = de.shipment_id;


-- 8. CUSTOMERS WITH THEIR TOTAL SHIPPING COST
SELECT
    c.customer_id,
    c.customer_name,
    SUM(sh.shipping_cost) AS total_shipping_cost
FROM customers c
LEFT JOIN shipments sh ON c.customer_id = sh.customer_id
GROUP BY c.customer_id, c.customer_name;


-- 9. CARRIERS AND TOTAL SHIPMENTS HANDLED
SELECT
    ca.carrier_id,
    ca.carrier_name,
    COUNT(sh.shipment_id) AS total_shipments
FROM carriers ca
LEFT JOIN shipments sh ON ca.carrier_id = sh.carrier_id
GROUP BY ca.carrier_id, ca.carrier_name;


-- 10. HUB-TO-HUB SHIPMENT DETAILS
SELECT
    sh.shipment_id,
    source_hub.hub_name AS source_hub,
    destination_hub.hub_name AS destination_hub
FROM shipments sh
INNER JOIN hubs source_hub
    ON sh.hub_id = source_hub.hub_id
INNER JOIN hubs destination_hub
    ON sh.destination_hub_id = destination_hub.hub_id;
