
USE RetailInventory3NFDB;

-- Update supplier phone number

SELECT * FROM suppliers
WHERE supplier_id = 1;

UPDATE suppliers
SET supplier_phone = '9000011111'
WHERE supplier_id = 1;

SELECT * FROM suppliers
WHERE supplier_id = 1;


-- Delete discontinued product

SELECT * FROM products
WHERE sku = 'SKU010';

SELECT * FROM inventory
WHERE sku = 'SKU010';

DELETE FROM products
WHERE sku = 'SKU010';

SELECT * FROM products
WHERE sku = 'SKU010';

SELECT * FROM inventory
WHERE sku = 'SKU010';
