
-- 1. Create Database if it does not exist
IF DB_ID(N'InsuranceDB') IS NULL
BEGIN
    CREATE DATABASE InsuranceDB;
END;
GO

USE InsuranceDB;
GO

-- 2. Create Policies Table
IF OBJECT_ID(N'dbo.Policies', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Policies
    (
        PolicyID INT PRIMARY KEY,
        CustomerName VARCHAR(100),
        PremiumStatus VARCHAR(30),
        DueDate DATE,
        PolicyStatus VARCHAR(30)
    );
END;
GO

-- 3. Create LapsedPolicyLog Table
IF OBJECT_ID(N'dbo.LapsedPolicyLog', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.LapsedPolicyLog
    (
        LogID INT IDENTITY(1,1) PRIMARY KEY,
        PolicyID INT,
        OldStatus VARCHAR(30),
        NewStatus VARCHAR(30),
        LogDate DATETIME DEFAULT GETDATE()
    );
END;
GO

-- 4. Insert Sample Policies if table is empty
IF NOT EXISTS (SELECT 1 FROM dbo.Policies)
BEGIN
    INSERT INTO dbo.Policies
        (PolicyID, CustomerName, PremiumStatus, DueDate, PolicyStatus)
    VALUES
        (101, 'Arun', 'Pending', DATEADD(DAY, -5, GETDATE()), 'Active'),
        (102, 'Priya', 'Pending', DATEADD(DAY, -10, GETDATE()), 'Active'),
        (103, 'Kavin', 'Paid', DATEADD(DAY, -2, GETDATE()), 'Active'),
        (104, 'Sneha', 'Pending', DATEADD(DAY, 5, GETDATE()), 'Active'),
        (105, 'Rahul', 'Pending', DATEADD(DAY, -7, GETDATE()), 'Active');
END;
GO

-- 5. Reset Previous Demo Results
UPDATE dbo.Policies
SET PolicyStatus = 'Active'
WHERE PolicyID IN (101, 102, 103, 104, 105);

DELETE FROM dbo.LapsedPolicyLog;
GO

-- 6. Create Cursor-Based Stored Procedure
CREATE OR ALTER PROCEDURE dbo.usp_LapsePolicies_Cursor
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @PolicyID INT;
    DECLARE @OldStatus VARCHAR(30);

    DECLARE PolicyCursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT PolicyID, PolicyStatus
        FROM dbo.Policies
        WHERE PremiumStatus = 'Pending'
          AND DueDate < CAST(GETDATE() AS DATE)
          AND PolicyStatus <> 'Lapsed';

    OPEN PolicyCursor;

    FETCH NEXT FROM PolicyCursor
    INTO @PolicyID, @OldStatus;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        UPDATE dbo.Policies
        SET PolicyStatus = 'Lapsed'
        WHERE PolicyID = @PolicyID;

        INSERT INTO dbo.LapsedPolicyLog
            (PolicyID, OldStatus, NewStatus)
        VALUES
            (@PolicyID, @OldStatus, 'Lapsed');

        FETCH NEXT FROM PolicyCursor
        INTO @PolicyID, @OldStatus;
    END;

    CLOSE PolicyCursor;
    DEALLOCATE PolicyCursor;
END;
GO

-- 7. Execute Cursor Procedure
EXEC dbo.usp_LapsePolicies_Cursor;
GO

-- 8. Display Cursor Results
SELECT * FROM dbo.Policies;
SELECT * FROM dbo.LapsedPolicyLog;
GO

-- 9. Reset Policies for Set-Based Comparison
UPDATE dbo.Policies
SET PolicyStatus = 'Active'
WHERE PolicyID IN (101, 102, 103, 104, 105);

GO

-- 10. Execute Set-Based Alternative
BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO dbo.LapsedPolicyLog
        (PolicyID, OldStatus, NewStatus)
    SELECT
        PolicyID,
        PolicyStatus,
        'Lapsed'
    FROM dbo.Policies
    WHERE PremiumStatus = 'Pending'
      AND DueDate < CAST(GETDATE() AS DATE)
      AND PolicyStatus <> 'Lapsed';

    UPDATE dbo.Policies
    SET PolicyStatus = 'Lapsed'
    WHERE PremiumStatus = 'Pending'
      AND DueDate < CAST(GETDATE() AS DATE)
      AND PolicyStatus <> 'Lapsed';

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;
END CATCH;
GO

-- 11. Display Final Policy Results
SELECT * FROM dbo.Policies;
GO

-- 12. Display Final Lapse Log
SELECT * FROM dbo.LapsedPolicyLog;
GO

-- 13. Display Eligible Policies
SELECT *
FROM dbo.Policies
WHERE PremiumStatus = 'Pending'
  AND DueDate < CAST(GETDATE() AS DATE);
GO
