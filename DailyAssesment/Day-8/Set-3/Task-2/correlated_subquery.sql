
USE RetailInventoryDB;

SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.stock
FROM products p
WHERE p.stock < (
    SELECT AVG(p2.stock)
    FROM products p2
    WHERE p2.category = p.category
)
ORDER BY p.category, p.stock;
