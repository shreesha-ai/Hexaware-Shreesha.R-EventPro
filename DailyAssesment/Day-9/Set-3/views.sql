
USE TelecomDB;
GO

-- TASK 2: STORED PROCEDURE
-- 1. Recharge Subscriber Account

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

        -- Validate Amount
        IF @Amount IS NULL OR @Amount <= 0
            THROW 50001, 'Recharge amount must be greater than zero.', 1;

        -- Validate Plan
        IF @PlanName NOT IN ('Basic', 'Standard', 'Premium')
            THROW 50002, 'Invalid recharge plan.', 1;

        -- Validate Prepaid Subscriber
        IF NOT EXISTS
        (
            SELECT 1
            FROM dbo.Subscribers
            WHERE SubscriberID = @SubscriberID
              AND SubscriberType = 'Prepaid'
        )
            THROW 50003, 'Invalid prepaid subscriber.', 1;

        -- Update Balance
        UPDATE dbo.Subscribers
        SET Balance = ISNULL(Balance, 0) + @Amount
        WHERE SubscriberID = @SubscriberID;

        -- Get Updated Balance
        SELECT @NewBalance = Balance
        FROM dbo.Subscribers
        WHERE SubscriberID = @SubscriberID;

        -- Insert Recharge Record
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
            GETDATE(),
            @PlanName
        );

        -- Insert Recharge History
        INSERT INTO dbo.RechargeHistory
        (
            SubscriberID,
            RechargeAmount,
            RechargeDate,
            NewBalance
        )
        VALUES
        (
            @SubscriberID,
            @Amount,
            GETDATE(),
            @NewBalance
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

-- 2. Test Stored Procedure

DECLARE @Balance DECIMAL(10,2);

EXEC dbo.usp_Recharge
    @SubscriberID = 1,
    @Amount = 100,
    @PlanName = 'Basic',
    @NewBalance = @Balance OUTPUT;

SELECT @Balance AS NewBalance;
GO


-- TASK 3: SCALAR FUNCTION
-- 3. Calculate Validity Days Left

CREATE OR ALTER FUNCTION dbo.fn_ValidityDaysLeft
(
    @ValidityEndDate DATE
)
RETURNS INT
AS
BEGIN
    DECLARE @DaysLeft INT;

    SET @DaysLeft =
        DATEDIFF
        (
            DAY,
            CAST(GETDATE() AS DATE),
            @ValidityEndDate
        );

    IF @DaysLeft IS NULL OR @DaysLeft < 0
        SET @DaysLeft = 0;

    RETURN @DaysLeft;
END;
GO

-- 4. Test Scalar Function

SELECT
    SubscriberID,
    SubscriberName,
    ValidityEndDate,
    dbo.fn_ValidityDaysLeft(ValidityEndDate) AS DaysLeft
FROM dbo.Subscribers;
GO


-- TASK 3: TABLE-VALUED FUNCTION
-- 5. Get Last Five Recharges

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

-- 6. Test Table-Valued Function

SELECT *
FROM dbo.fn_LastFiveRecharges(1);
GO


-- 7. Display Recharge History

SELECT *
FROM dbo.RechargeHistory;
GO

-- 8. Display All Recharges

SELECT *
FROM dbo.Recharges;
GO

-- 9. Display Subscribers

SELECT *
FROM dbo.Subscribers;
GO
