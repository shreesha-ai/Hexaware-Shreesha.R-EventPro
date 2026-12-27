
CREATE DATABASE RetailPriceAuditDB;
GO

USE RetailPriceAuditDB;
GO

-- 1. Create Product Price Table
CREATE TABLE product_price
(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    cost_price DECIMAL(10,2),
    selling_price DECIMAL(10,2)
);
GO

-- 2. Create Price Audit Table
CREATE TABLE price_audit
(
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_by VARCHAR(100),
    changed_at DATETIME2 DEFAULT SYSDATETIME()
);
GO

-- 3. Create Rejected Price Attempts Table
CREATE TABLE rejected_price_attempts
(
    attempt_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT,
    attempted_price DECIMAL(10,2),
    rejected_by VARCHAR(100),
    rejected_at DATETIME2 DEFAULT SYSDATETIME(),
    reason VARCHAR(200)
);
GO

-- 4. Insert Sample Products
INSERT INTO product_price
VALUES
(101, 'Laptop', 40000, 50000),
(102, 'Mobile', 10000, 15000),
(103, 'Headphones', 1000, 2000),
(104, 'Keyboard', 500, 1000);
GO

-- 5. AFTER UPDATE Trigger
CREATE TRIGGER trg_PriceUpdateAudit
ON product_price
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO price_audit
    (
        product_id,
        old_price,
        new_price,
        changed_by,
        changed_at
    )
    SELECT
        d.product_id,
        d.selling_price,
        i.selling_price,
        ORIGINAL_LOGIN(),
        SYSDATETIME()
    FROM deleted d
    INNER JOIN inserted i
        ON d.product_id = i.product_id
    WHERE d.selling_price <> i.selling_price;
END;
GO

-- 6. INSTEAD OF UPDATE Trigger
CREATE TRIGGER trg_PreventPriceBelowCost
ON product_price
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Log rejected price attempts
    INSERT INTO rejected_price_attempts
    (
        product_id,
        attempted_price,
        rejected_by,
        reason
    )
    SELECT
        i.product_id,
        i.selling_price,
        ORIGINAL_LOGIN(),
        'Selling price cannot be below cost price'
    FROM inserted i
    INNER JOIN deleted d
        ON i.product_id = d.product_id
    WHERE i.selling_price < d.cost_price;

    -- Reject invalid updates
    IF EXISTS
    (
        SELECT 1
        FROM inserted i
        INNER JOIN deleted d
            ON i.product_id = d.product_id
        WHERE i.selling_price < d.cost_price
    )
    BEGIN
        THROW 50001,
        'Selling price cannot be below cost price.',
        1;
    END;

    -- Apply valid updates
    UPDATE p
    SET
        p.product_name = i.product_name,
        p.cost_price = i.cost_price,
        p.selling_price = i.selling_price
    FROM product_price p
    INNER JOIN inserted i
        ON p.product_id = i.product_id;
END;
GO
