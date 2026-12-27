
USE InsuranceDB;
GO

-- Add missing columns to Policies

IF OBJECT_ID('dbo.Policies', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Policies
    (
        PolicyID INT PRIMARY KEY
    );
END;
GO

IF COL_LENGTH('dbo.Policies', 'CustomerID') IS NULL
    ALTER TABLE dbo.Policies ADD CustomerID INT NULL;

IF COL_LENGTH('dbo.Policies', 'AgentID') IS NULL
    ALTER TABLE dbo.Policies ADD AgentID INT NULL;

IF COL_LENGTH('dbo.Policies', 'PolicyType') IS NULL
    ALTER TABLE dbo.Policies ADD PolicyType VARCHAR(50) NULL;

IF COL_LENGTH('dbo.Policies', 'Premium') IS NULL
    ALTER TABLE dbo.Policies ADD Premium DECIMAL(10,2) NULL;

IF COL_LENGTH('dbo.Policies', 'DueDate') IS NULL
    ALTER TABLE dbo.Policies ADD DueDate DATE NULL;

IF COL_LENGTH('dbo.Policies', 'PolicyStatus') IS NULL
    ALTER TABLE dbo.Policies ADD PolicyStatus VARCHAR(30) NULL;

IF COL_LENGTH('dbo.Policies', 'PremiumStatus') IS NULL
    ALTER TABLE dbo.Policies ADD PremiumStatus VARCHAR(30) NULL;
GO

-- Verify columns
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Policies';
GO
