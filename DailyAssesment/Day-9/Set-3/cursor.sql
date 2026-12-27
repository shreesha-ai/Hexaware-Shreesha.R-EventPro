
-- TELECOM DATABASE
-- DAY 9 - SET 3
-- TASK 4: CURSOR-BASED NOTIFICATION PROCEDURE

-- 1. Create Database
IF DB_ID(N'TelecomDB') IS NULL
BEGIN
    EXEC(N'CREATE DATABASE TelecomDB');
END;
GO

-- 2. Select Database
USE TelecomDB;
GO

-- Verify Database
SELECT DB_NAME() AS CurrentDatabase;
GO

-- 3. Create Subscribers Table
IF OBJECT_ID(N'dbo.Subscribers', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Subscribers
    (
        SubscriberID INT PRIMARY KEY,
        SubscriberName VARCHAR(100),
        SubscriberType VARCHAR(30),
        Balance DECIMAL(10,2)
    );
END;
GO

-- 4. Create Notifications Table
IF OBJECT_ID(N'dbo.Notifications', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Notifications
    (
        NotificationID INT IDENTITY(1,1) PRIMARY KEY,
        SubscriberID INT,
        Message VARCHAR(200),
        NotificationDate DATETIME2 DEFAULT SYSDATETIME()
    );
END;
GO

-- 5. Insert Sample Subscribers
IF NOT EXISTS
    (SELECT 1 FROM dbo.Subscribers WHERE SubscriberID = 101)
BEGIN
    INSERT INTO dbo.Subscribers
    VALUES (101, 'Arun', 'Prepaid', 30);
END;

IF NOT EXISTS
    (SELECT 1 FROM dbo.Subscribers WHERE SubscriberID = 102)
BEGIN
    INSERT INTO dbo.Subscribers
    VALUES (102, 'Priya', 'Prepaid', 100);
END;

IF NOT EXISTS
    (SELECT 1 FROM dbo.Subscribers WHERE SubscriberID = 103)
BEGIN
    INSERT INTO dbo.Subscribers
    VALUES (103, 'Kavin', 'Prepaid', 20);
END;

IF NOT EXISTS
    (SELECT 1 FROM dbo.Subscribers WHERE SubscriberID = 104)
BEGIN
    INSERT INTO dbo.Subscribers
    VALUES (104, 'Divya', 'Postpaid', 10);
END;

IF NOT EXISTS
    (SELECT 1 FROM dbo.Subscribers WHERE SubscriberID = 105)
BEGIN
    INSERT INTO dbo.Subscribers
    VALUES (105, 'Rahul', 'Prepaid', 45);
END;
GO

-- 6. Create or Alter Cursor Procedure
CREATE OR ALTER PROCEDURE dbo.usp_LowBalanceNotification_Cursor
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SubscriberID INT;

    DECLARE SubscriberCursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT SubscriberID
        FROM dbo.Subscribers
        WHERE SubscriberType = 'Prepaid'
          AND Balance < 50;

    OPEN SubscriberCursor;

    FETCH NEXT FROM SubscriberCursor
    INTO @SubscriberID;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        INSERT INTO dbo.Notifications
        (
            SubscriberID,
            Message
        )
        VALUES
        (
            @SubscriberID,
            'Your prepaid balance is below 50. Please recharge.'
        );

        FETCH NEXT FROM SubscriberCursor
        INTO @SubscriberID;
    END;

    CLOSE SubscriberCursor;
    DEALLOCATE SubscriberCursor;
END;
GO

-- 7. Clear Previous Notifications
DELETE FROM dbo.Notifications;
GO

-- 8. Execute Cursor Procedure and Measure Time
DECLARE @CursorStart DATETIME2 = SYSDATETIME();

EXEC dbo.usp_LowBalanceNotification_Cursor;

DECLARE @CursorEnd DATETIME2 = SYSDATETIME();

SELECT
    'Cursor' AS Method,
    DATEDIFF_BIG
    (
        MICROSECOND,
        @CursorStart,
        @CursorEnd
    ) AS ExecutionTimeMicroseconds;
GO

-- 9. Display Cursor Notifications
SELECT *
FROM dbo.Notifications;
GO

-- 10. Clear Previous Notifications
DELETE FROM dbo.Notifications;
GO

-- 11. Set-Based INSERT and Measure Time
DECLARE @SetStart DATETIME2 = SYSDATETIME();

INSERT INTO dbo.Notifications
(
    SubscriberID,
    Message
)
SELECT
    SubscriberID,
    'Your prepaid balance is below 50. Please recharge.'
FROM dbo.Subscribers
WHERE SubscriberType = 'Prepaid'
  AND Balance < 50;

DECLARE @SetEnd DATETIME2 = SYSDATETIME();

SELECT
    'Set-Based' AS Method,
    DATEDIFF_BIG
    (
        MICROSECOND,
        @SetStart,
        @SetEnd
    ) AS ExecutionTimeMicroseconds;
GO

-- 12. Display Set-Based Notifications
SELECT *
FROM dbo.Notifications;
GO

-- 13. Display All Subscribers
SELECT *
FROM dbo.Subscribers;
GO
