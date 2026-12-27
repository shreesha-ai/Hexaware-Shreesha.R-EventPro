
-- TELECOM DATABASE
-- DAY 9 - SET 3
-- TASK 2: STORED PROCEDURE
-- TASK 3: SCALAR AND TABLE-VALUED FUNCTIONS

-- 1. CREATE DATABASE
IF DB_ID(N'TelecomDB') IS NULL
    EXEC(N'CREATE DATABASE TelecomDB');
GO

USE TelecomDB;
GO

-- 2. CREATE SUBSCRIBERS TABLE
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

-- ADD MISSING COLUMNS
IF COL_LENGTH(N'dbo.Subscribers', N'SubscriberName') IS NULL
    ALTER TABLE dbo.Subscribers ADD SubscriberName VARCHAR(100);
GO

IF COL_LENGTH(N'dbo.Subscribers', N'SubscriberType') IS NULL
    ALTER TABLE dbo.Subscribers ADD SubscriberType VARCHAR(30);
GO

IF COL_LENGTH(N'dbo.Subscribers', N'Balance') IS NULL
    ALTER TABLE dbo.Subscribers ADD Balance DECIMAL(10,2);
GO

-- 3. CREATE SUBSCRIBER VALIDITY TABLE
IF OBJECT_ID(N'dbo.SubscriberValidity', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.SubscriberValidity
    (
        SubscriberID INT PRIMARY KEY,
        ValidityEndDate DATE
    );
END;
GO

-- 4. INSERT SAMPLE SUBSCRIBER
IF NOT EXISTS
(
    SELECT 1
    FROM dbo.Subscribers
    WHERE SubscriberID = 101
)
BEGIN
    INSERT INTO dbo.Subscribers
    (
        SubscriberID,
        SubscriberName,
        SubscriberType,
        Balance
    )
    VALUES
    (
        101,
        'Arun',
        'Prepaid',
        50
    );
END;
GO

-- INSERT VALIDITY DATA
IF NOT EXISTS
(
    SELECT 1
    FROM dbo.SubscriberValidity
    WHERE SubscriberID = 101
)
BEGIN
    INSERT INTO dbo.SubscriberValidity
    (
        SubscriberID,
        ValidityEndDate
    )
    VALUES
    (
        101,
        DATEADD(DAY, 30, CAST(GETDATE() AS DATE))
    );
END;
GO

-- 5. CREATE RECHARGES TABLE
IF OBJECT_ID(N'dbo.Recharges', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Recharges
    (
        RechargeID INT IDENTITY(1,1) PRIMARY KEY,
        SubscriberID INT,
        RechargeAmount DECIMAL(10,2),
        RechargeDate DATETIME2 DEFAULT SYSDATETIME(),
        PlanName VARCHAR(50)
    );
END;
GO

IF COL_LENGTH(N'dbo.Recharges', N'SubscriberID') IS NULL
    ALTER TABLE dbo.Recharges ADD SubscriberID INT;
GO

IF COL_LENGTH(N'dbo.Recharges', N'RechargeAmount') IS NULL
    ALTER TABLE dbo.Recharges ADD RechargeAmount DECIMAL(10,2);
GO

IF COL_LENGTH(N'dbo.Recharges', N'RechargeDate') IS NULL
    ALTER TABLE dbo.Recharges ADD RechargeDate DATETIME2;
GO

IF COL_LENGTH(N'dbo.Recharges', N'PlanName') IS NULL
    ALTER TABLE dbo.Recharges ADD PlanName VARCHAR(50);
GO

-- 6. CREATE RECHARGE HISTORY TABLE
IF OBJECT_ID(N'dbo.RechargeHistory', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.RechargeHistory
    (
        HistoryID INT IDENTITY(1,1) PRIMARY KEY,
        SubscriberID INT,
        RechargeAmount DECIMAL(10,2),
        NewBalance DECIMAL(10,2),
        RechargeDate DATETIME2 DEFAULT SYSDATETIME()
    );
END;
GO

IF COL_LENGTH(N'dbo.RechargeHistory', N'SubscriberID') IS NULL
    ALTER TABLE dbo.RechargeHistory ADD SubscriberID INT;
GO

IF COL_LENGTH(N'dbo.RechargeHistory', N'RechargeAmount') IS NULL
    ALTER TABLE dbo.RechargeHistory ADD RechargeAmount DECIMAL(10,2);
GO

IF COL_LENGTH(N'dbo.RechargeHistory', N'NewBalance') IS NULL
    ALTER TABLE dbo.RechargeHistory ADD NewBalance DECIMAL(10,2);
GO

IF COL_LENGTH(N'dbo.RechargeHistory', N'RechargeDate') IS NULL
    ALTER TABLE dbo.RechargeHistory ADD RechargeDate DATETIME2;
GO

-- 7. SCALAR FUNCTION
CREATE OR ALTER FUNCTION dbo.fn_ValidityDaysLeft
(
    @ValidityEndDate DATE
)
RETURNS INT
AS
BEGIN
    DECLARE @DaysLeft INT;

    SET @DaysLeft =
        DATEDIFF(DAY, CAST(GETDATE() AS DATE), @ValidityEndDate);

    IF @DaysLeft IS NULL OR @DaysLeft < 0
        SET @DaysLeft = 0;

    RETURN @DaysLeft;
END;
GO

-- 8. TABLE-VALUED FUNCTION
CREATE OR ALTER FUNCTION dbo.fn_LastFiveRecharges
(
    @SubscriberID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP 5
        RechargeID,
        SubscriberID,
        RechargeAmount,
        RechargeDate,
        PlanName
    FROM dbo.Recharges
    WHERE SubscriberID = @SubscriberID
    ORDER BY RechargeDate DESC, RechargeID DESC
);
GO

-- 9. STORED PROCEDURE
CREATE OR ALTER PROCEDURE dbo.usp_Recharge
    @SubscriberID INT,
    @Amount DECIMAL(10,2),
    @PlanName VARCHAR(50),
    @NewBalance DECIMAL(10,2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        IF @Amount IS NULL OR @Amount <= 0
            THROW 50001, 'Recharge amount must be greater than zero.', 1;

        IF @PlanName NOT IN ('Basic', 'Standard', 'Premium')
            THROW 50002, 'Invalid recharge plan.', 1;

        IF NOT EXISTS
        (
            SELECT 1
            FROM dbo.Subscribers
            WHERE SubscriberID = @SubscriberID
              AND SubscriberType = 'Prepaid'
        )
            THROW 50003, 'Invalid prepaid subscriber.', 1;

        UPDATE dbo.Subscribers
        SET Balance = ISNULL(Balance, 0) + @Amount
        WHERE SubscriberID = @SubscriberID;

        SELECT @NewBalance = Balance
        FROM dbo.Subscribers
        WHERE SubscriberID = @SubscriberID;

        INSERT INTO dbo.Recharges
        (
            SubscriberID,
            RechargeAmount,
            RechargeDate,
            PlanName
        )
        VALUES
        (
            @SubscriberID,
            @Amount,
            SYSDATETIME(),
            @PlanName
        );

        INSERT INTO dbo.RechargeHistory
        (
            SubscriberID,
            RechargeAmount,
            NewBalance,
            RechargeDate
        )
        VALUES
        (
            @SubscriberID,
            @Amount,
            @NewBalance,
            SYSDATETIME()
        );

        COMMIT TRANSACTION;

        PRINT 'Recharge successful.';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH
END;
GO

-- 10. TEST STORED PROCEDURE
DECLARE @Balance DECIMAL(10,2);

EXEC dbo.usp_Recharge
    @SubscriberID = 101,
    @Amount = 100,
    @PlanName = 'Basic',
    @NewBalance = @Balance OUTPUT;

SELECT @Balance AS NewBalance;
GO

-- 11. TEST SCALAR FUNCTION
SELECT
    S.SubscriberID,
    S.SubscriberName,
    V.ValidityEndDate,
    dbo.fn_ValidityDaysLeft(V.ValidityEndDate) AS DaysLeft
FROM dbo.Subscribers AS S
INNER JOIN dbo.SubscriberValidity AS V
    ON S.SubscriberID = V.SubscriberID;
GO

-- 12. TEST TABLE-VALUED FUNCTION
SELECT *
FROM dbo.fn_LastFiveRecharges(101);
GO

-- 13. DISPLAY RECHARGE HISTORY
SELECT * FROM dbo.RechargeHistory;
GO

-- 14. DISPLAY RECHARGES
SELECT * FROM dbo.Recharges;
GO

-- 15. DISPLAY SUBSCRIBERS
SELECT * FROM dbo.Subscribers;
GO

-- 16. DISPLAY VALIDITY
SELECT * FROM dbo.SubscriberValidity;
GO
