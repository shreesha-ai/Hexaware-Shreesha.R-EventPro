
-- 1. Create Database
IF DB_ID('RetailOrderCursorDB') IS NULL
    CREATE DATABASE RetailOrderCursorDB;
GO

USE RetailOrderCursorDB;
GO

-- 2. Create Orders Table
IF OBJECT_ID('Orders', 'U') IS NULL
BEGIN
    CREATE TABLE Orders
    (
        OrderID INT PRIMARY KEY,
        CustomerName VARCHAR(100),
        OrderDate DATETIME,
        OrderStatus VARCHAR(30)
    );
END;
GO

-- 3. Create FollowUps Table
IF OBJECT_ID('FollowUps', 'U') IS NULL
BEGIN
    CREATE TABLE FollowUps
    (
        FollowUpID INT IDENTITY(1,1) PRIMARY KEY,
        OrderID INT,
        Remarks VARCHAR(200),
        FollowUpDate DATETIME DEFAULT GETDATE(),

        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
    );
END;
GO

-- 4. Insert Sample Orders
IF NOT EXISTS (SELECT 1 FROM Orders)
BEGIN
    INSERT INTO Orders
    VALUES
    (101, 'Rahul', DATEADD(DAY, -5, GETDATE()), 'Pending'),
    (102, 'Priya', DATEADD(DAY, -7, GETDATE()), 'Pending'),
    (103, 'Kumar', GETDATE(), 'Pending'),
    (104, 'Sneha', DATEADD(DAY, -10, GETDATE()), 'Completed'),
    (105, 'Arun', DATEADD(DAY, -6, GETDATE()), 'Pending');
END;
GO

-- 5. Create Cursor-Based Stored Procedure
CREATE OR ALTER PROCEDURE dbo.usp_OrderFollowUp_Cursor
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @OrderID INT;

    DECLARE OrderCursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT OrderID
        FROM Orders
        WHERE OrderStatus = 'Pending'
          AND OrderDate < DATEADD(DAY, -3, GETDATE());

    OPEN OrderCursor;

    FETCH NEXT FROM OrderCursor INTO @OrderID;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        IF NOT EXISTS
        (
            SELECT 1
            FROM FollowUps
            WHERE OrderID = @OrderID
        )
        BEGIN
            INSERT INTO FollowUps (OrderID, Remarks)
            VALUES
            (@OrderID, 'Follow-up required for pending order');
        END;

        FETCH NEXT FROM OrderCursor INTO @OrderID;
    END;

    CLOSE OrderCursor;
    DEALLOCATE OrderCursor;
END;
GO

-- 6. Execute Cursor Procedure
EXEC dbo.usp_OrderFollowUp_Cursor;
GO

-- 7. Display Cursor Results
SELECT * FROM FollowUps;
GO

-- 8. Set-Based Alternative
INSERT INTO FollowUps (OrderID, Remarks)
SELECT
    o.OrderID,
    'Follow-up required for pending order'
FROM Orders o
WHERE o.OrderStatus = 'Pending'
  AND o.OrderDate < DATEADD(DAY, -3, GETDATE())
  AND NOT EXISTS
  (
      SELECT 1
      FROM FollowUps f
      WHERE f.OrderID = o.OrderID
  );
GO

-- 9. Display Final Results
SELECT * FROM FollowUps;
GO

-- 10. Display Eligible Orders
SELECT *
FROM Orders
WHERE OrderStatus = 'Pending'
  AND OrderDate < DATEADD(DAY, -3, GETDATE());
GO
