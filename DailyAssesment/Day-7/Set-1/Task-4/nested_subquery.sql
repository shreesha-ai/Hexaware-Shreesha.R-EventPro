
USE LogisticsDB;

-- Second-highest distinct shipping cost per hub

SELECT
    h.hub_id,
    h.hub_name,
    sh.shipping_cost AS second_highest_shipping_cost
FROM hubs h
INNER JOIN shipments sh
    ON h.hub_id = sh.hub_id
WHERE sh.shipping_cost = (
    SELECT MAX(s2.shipping_cost)
    FROM shipments s2
    WHERE s2.hub_id = h.hub_id
      AND s2.shipping_cost < (
          SELECT MAX(s3.shipping_cost)
          FROM shipments s3
          WHERE s3.hub_id = h.hub_id
      )
);
