
-- 1. Create Database
IF DB_ID('RetailOrderTVPDB') IS NULL
    CREATE DATABASE RetailOrderTVPDB;
GO

USE RetailOrderTVPDB;
GO

-- 2. Create Customers Table
IF OBJECT_ID('Customers', 'U') IS NULL
BEGIN
    CREATE TABLE Customers
    (
        CustomerID INT PRIMARY KEY,
        CustomerName VARCHAR(100)
    );
END;
GO

-- 3. Create Products Table
IF OBJECT_ID('Products', 'U') IS NULL
BEGIN
    CREATE TABLE Products
    (
        ProductID INT PRIMARY KEY,
        ProductName VARCHAR(100),
        Stock INT,
        SellingPrice DECIMAL(10,2)
    );
END;
GO

-- 4. Create Orders Table
IF OBJECT_ID('Orders', 'U') IS NULL
BEGIN
    CREATE TABLE Orders
    (
        OrderID INT IDENTITY(1,1) PRIMARY KEY,
        CustomerID INT NOT NULL,
        OrderDate DATETIME DEFAULT GETDATE(),
        OrderStatus VARCHAR(30),

        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
    );
END;
GO

-- 5. Create OrderLines Table
IF OBJECT_ID('OrderLines', 'U') IS NULL
BEGIN
    CREATE TABLE OrderLines
    (
        OrderLineID INT IDENTITY(1,1) PRIMARY KEY,
        OrderID INT NOT NULL,
        ProductID INT NOT NULL,
        Quantity INT NOT NULL,
        UnitPrice DECIMAL(10,2) NOT NULL,

        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
        FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
    );
END;
GO

-- 6. Insert Sample Customers
IF NOT EXISTS (SELECT 1 FROM Customers)
BEGIN
    INSERT INTO Customers VALUES
    (1, 'Rahul'),
    (2, 'Priya'),
    (3, 'Kumar');
END;
GO

-- 7. Insert Sample Products
IF NOT EXISTS (SELECT 1 FROM Products)
BEGIN
    INSERT INTO Products VALUES
    (101, 'Laptop', 20, 50000),
    (102, 'Mobile', 30, 15000),
    (103, 'Headphones', 50, 2000);
END;
GO

-- 8. Create Table-Valued Parameter Type
IF TYPE_ID('dbo.OrderItemType') IS NULL
BEGIN
    EXEC('CREATE TYPE dbo.OrderItemType AS TABLE
    (
        ProductID INT,
        Quantity INT
    )');
END;
GO

-- 9. Create Stored Procedure
CREATE OR ALTER PROCEDURE dbo.usp_PlaceOrder
    @CustomerID INT,
    @Items dbo.OrderItemType READONLY,
    @OrderNumber INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        SET @OrderNumber = NULL;

        IF NOT EXISTS
        (
            SELECT 1
            FROM Customers
            WHERE CustomerID = @CustomerID
        )
            THROW 50001, 'Invalid Customer ID', 1;

        IF NOT EXISTS (SELECT 1 FROM @Items)
            THROW 50002, 'Order must contain items', 1;

        IF EXISTS
        (
            SELECT 1
            FROM @Items
            WHERE ProductID IS NULL
               OR Quantity IS NULL
               OR Quantity <= 0
        )
            THROW 50003, 'Invalid product or quantity', 1;

        -- Combine duplicate product IDs
        DECLARE @OrderItems TABLE
        (
            ProductID INT PRIMARY KEY,
            Quantity INT
        );

        INSERT INTO @OrderItems
        SELECT ProductID, SUM(Quantity)
        FROM @Items
        GROUP BY ProductID;

        -- Validate products and stock
        IF EXISTS
        (
            SELECT 1
            FROM @OrderItems i
            LEFT JOIN Products p WITH (UPDLOCK, HOLDLOCK)
                ON i.ProductID = p.ProductID
            WHERE p.ProductID IS NULL
               OR p.Stock < i.Quantity
        )
            THROW 50004, 'Insufficient stock or invalid product', 1;

        -- Insert Order
        INSERT INTO Orders
            (CustomerID, OrderDate, OrderStatus)
        VALUES
            (@CustomerID, GETDATE(), 'Pending');

        SET @OrderNumber = CONVERT(INT, SCOPE_IDENTITY());

        -- Insert Order Lines
        INSERT INTO OrderLines
            (OrderID, ProductID, Quantity, UnitPrice)
        SELECT
            @OrderNumber,
            i.ProductID,
            i.Quantity,
            p.SellingPrice
        FROM @OrderItems i
        JOIN Products p
            ON i.ProductID = p.ProductID;

        -- Update Product Stock
        UPDATE p
        SET p.Stock = p.Stock - i.Quantity
        FROM Products p
        JOIN @OrderItems i
            ON p.ProductID = i.ProductID;

        COMMIT TRANSACTION;

        PRINT 'Order placed successfully';

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        SET @OrderNumber = NULL;
        THROW;
    END CATCH
END;
GO

-- 10. Scalar Function
CREATE OR ALTER FUNCTION dbo.fn_OrderTotalWithTax
(
    @OrderID INT,
    @TaxRate DECIMAL(5,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Total DECIMAL(12,2);

    SELECT @Total =
        SUM(Quantity * UnitPrice)
    FROM OrderLines
    WHERE OrderID = @OrderID;

    RETURN ISNULL(
        @Total + (@Total * @TaxRate / 100),
        0
    );
END;
GO

-- 11. Inline Table-Valued Function
CREATE OR ALTER FUNCTION dbo.fn_CustomerOrders
(
    @CustomerID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        o.OrderID,
        o.OrderDate,
        o.OrderStatus,
        SUM(ol.Quantity * ol.UnitPrice) AS OrderTotal
    FROM Orders o
    JOIN OrderLines ol
        ON o.OrderID = ol.OrderID
    WHERE o.CustomerID = @CustomerID
    GROUP BY
        o.OrderID,
        o.OrderDate,
        o.OrderStatus
);
GO

-- 12. Execute Stored Procedure
DECLARE @Items dbo.OrderItemType;
DECLARE @NewOrderNumber INT;

INSERT INTO @Items VALUES
(102, 2),
(103, 1);

EXEC dbo.usp_PlaceOrder
    @CustomerID = 1,
    @Items = @Items,
    @OrderNumber = @NewOrderNumber OUTPUT;

SELECT @NewOrderNumber AS NewOrderNumber;
GO

-- 13. Test Scalar Function
SELECT
    dbo.fn_OrderTotalWithTax(1, 18)
    AS TotalWithTax;
GO

-- 14. Test Table-Valued Function
SELECT *
FROM dbo.fn_CustomerOrders(1);
GO

-- 15. Compare Order Totals
SELECT
    OrderID,
    dbo.fn_OrderTotalWithTax(OrderID, 18)
        AS TotalWithTax
FROM Orders;
GO

-- 16. Check Updated Stock
SELECT * FROM Products;
GO

-- 17. Check Orders
SELECT * FROM Orders;
GO

-- 18. Check Order Details
SELECT * FROM OrderLines;
GO
