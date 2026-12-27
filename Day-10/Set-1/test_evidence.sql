
USE RetailPriceAuditDB;
GO

-- 1. Test Single-Row Update
UPDATE product_price
SET selling_price = 55000
WHERE product_id = 101;
GO

-- 2. Verify Price Audit
SELECT * FROM price_audit;
GO

-- 3. Test Multi-Row Update
UPDATE product_price
SET selling_price = selling_price + 500
WHERE product_id IN (102, 103);
GO

-- 4. Verify Multi-Row Audit
SELECT * FROM price_audit;
GO

-- 5. Test Rejected Price Below Cost
BEGIN TRY
    UPDATE product_price
    SET selling_price = 5000
    WHERE product_id = 102;
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
GO

-- 6. Verify Rejected Attempts
SELECT * FROM rejected_price_attempts;
GO

-- 7. Verify Final Product Prices
SELECT * FROM product_price;
GO

-- 8. Verify Complete Audit History
SELECT
    audit_id,
    product_id,
    old_price,
    new_price,
    changed_by,
    changed_at
FROM price_audit
ORDER BY audit_id;
GO
