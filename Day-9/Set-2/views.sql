
-- INSURANCE POLICY MANAGEMENT SYSTEM

-- 1. Create and select database
IF DB_ID(N'InsuranceDB') IS NULL
    CREATE DATABASE InsuranceDB;
GO

USE InsuranceDB;
GO

-- 2. Create Customers table
IF OBJECT_ID(N'dbo.Customers', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Customers
    (
        CustomerID INT PRIMARY KEY,
        CustomerName VARCHAR(100),
        Email VARCHAR(100),
        Phone VARCHAR(15)
    );
END;
GO

-- Add missing Customers columns
IF COL_LENGTH('dbo.Customers', 'CustomerName') IS NULL
    ALTER TABLE dbo.Customers ADD CustomerName VARCHAR(100);

IF COL_LENGTH('dbo.Customers', 'Email') IS NULL
    ALTER TABLE dbo.Customers ADD Email VARCHAR(100);

IF COL_LENGTH('dbo.Customers', 'Phone') IS NULL
    ALTER TABLE dbo.Customers ADD Phone VARCHAR(15);
GO

-- 3. Create Policies table
IF OBJECT_ID(N'dbo.Policies', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Policies
    (
        PolicyID INT PRIMARY KEY,
        CustomerID INT,
        AgentID INT,
        PolicyType VARCHAR(50),
        Premium DECIMAL(10,2),
        DueDate DATE,
        PolicyStatus VARCHAR(30),
        PremiumStatus VARCHAR(30),
        SensitiveDetails VARCHAR(100)
    );
END;
GO

-- Add missing Policies columns
IF COL_LENGTH('dbo.Policies', 'CustomerID') IS NULL
    ALTER TABLE dbo.Policies ADD CustomerID INT;

IF COL_LENGTH('dbo.Policies', 'AgentID') IS NULL
    ALTER TABLE dbo.Policies ADD AgentID INT;

IF COL_LENGTH('dbo.Policies', 'PolicyType') IS NULL
    ALTER TABLE dbo.Policies ADD PolicyType VARCHAR(50);

IF COL_LENGTH('dbo.Policies', 'Premium') IS NULL
    ALTER TABLE dbo.Policies ADD Premium DECIMAL(10,2);

IF COL_LENGTH('dbo.Policies', 'DueDate') IS NULL
    ALTER TABLE dbo.Policies ADD DueDate DATE;

IF COL_LENGTH('dbo.Policies', 'PolicyStatus') IS NULL
    ALTER TABLE dbo.Policies ADD PolicyStatus VARCHAR(30);

IF COL_LENGTH('dbo.Policies', 'PremiumStatus') IS NULL
    ALTER TABLE dbo.Policies ADD PremiumStatus VARCHAR(30);

IF COL_LENGTH('dbo.Policies', 'SensitiveDetails') IS NULL
    ALTER TABLE dbo.Policies ADD SensitiveDetails VARCHAR(100);
GO

-- 4. Create Claims table
IF OBJECT_ID(N'dbo.Claims', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Claims
    (
        ClaimID INT PRIMARY KEY,
        PolicyID INT,
        ClaimStatus VARCHAR(30)
    );
END;
GO

IF COL_LENGTH('dbo.Claims', 'PolicyID') IS NULL
    ALTER TABLE dbo.Claims ADD PolicyID INT;

IF COL_LENGTH('dbo.Claims', 'ClaimStatus') IS NULL
    ALTER TABLE dbo.Claims ADD ClaimStatus VARCHAR(30);
GO

-- 5. Create RenewalAudit table
IF OBJECT_ID(N'dbo.RenewalAudit', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.RenewalAudit
    (
        AuditID INT IDENTITY(1,1) PRIMARY KEY,
        PolicyID INT,
        OldPremium DECIMAL(10,2),
        NewPremium DECIMAL(10,2),
        RenewalDate DATE,
        Remarks VARCHAR(200)
    );
END;
GO

-- 6. Create LapsedPolicyLog table
IF OBJECT_ID(N'dbo.LapsedPolicyLog', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.LapsedPolicyLog
    (
        LogID INT IDENTITY(1,1) PRIMARY KEY,
        PolicyID INT,
        OldStatus VARCHAR(30),
        NewStatus VARCHAR(30),
        UpdatedDate DATETIME DEFAULT GETDATE()
    );
END;
GO

-- 7. Insert or update Customers
UPDATE dbo.Customers
SET CustomerName = 'Arun',
    Email = 'arun@gmail.com',
    Phone = '9876543210'
WHERE CustomerID = 1;

IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE CustomerID = 1)
    INSERT INTO dbo.Customers
    VALUES (1, 'Arun', 'arun@gmail.com', '9876543210');

UPDATE dbo.Customers
SET CustomerName = 'Priya',
    Email = 'priya@gmail.com',
    Phone = '9876543211'
WHERE CustomerID = 2;

IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE CustomerID = 2)
    INSERT INTO dbo.Customers
    VALUES (2, 'Priya', 'priya@gmail.com', '9876543211');

UPDATE dbo.Customers
SET CustomerName = 'Kavin',
    Email = 'kavin@gmail.com',
    Phone = '9876543212'
WHERE CustomerID = 3;

IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE CustomerID = 3)
    INSERT INTO dbo.Customers
    VALUES (3, 'Kavin', 'kavin@gmail.com', '9876543212');

UPDATE dbo.Customers
SET CustomerName = 'Divya',
    Email = 'divya@gmail.com',
    Phone = '9876543213'
WHERE CustomerID = 4;

IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE CustomerID = 4)
    INSERT INTO dbo.Customers
    VALUES (4, 'Divya', 'divya@gmail.com', '9876543213');
GO

-- 8. Insert or update Policies
UPDATE dbo.Policies
SET CustomerID = 1,
    AgentID = 501,
    PolicyType = 'Health',
    Premium = 12000,
    DueDate = DATEADD(DAY, 15, CAST(GETDATE() AS DATE)),
    PolicyStatus = 'Active',
    PremiumStatus = 'Paid',
    SensitiveDetails = 'Medical ID 123'
WHERE PolicyID = 101;

IF NOT EXISTS (SELECT 1 FROM dbo.Policies WHERE PolicyID = 101)
BEGIN
    INSERT INTO dbo.Policies
    (PolicyID, CustomerID, AgentID, PolicyType, Premium,
     DueDate, PolicyStatus, PremiumStatus, SensitiveDetails)
    VALUES
    (101, 1, 501, 'Health', 12000,
     DATEADD(DAY, 15, GETDATE()), 'Active', 'Paid', 'Medical ID 123');
END;

UPDATE dbo.Policies
SET CustomerID = 2,
    AgentID = 501,
    PolicyType = 'Life',
    Premium = 15000,
    DueDate = DATEADD(DAY, 25, CAST(GETDATE() AS DATE)),
    PolicyStatus = 'Active',
    PremiumStatus = 'Paid',
    SensitiveDetails = 'Account 456'
WHERE PolicyID = 102;

IF NOT EXISTS (SELECT 1 FROM dbo.Policies WHERE PolicyID = 102)
BEGIN
    INSERT INTO dbo.Policies
    (PolicyID, CustomerID, AgentID, PolicyType, Premium,
     DueDate, PolicyStatus, PremiumStatus, SensitiveDetails)
    VALUES
    (102, 2, 501, 'Life', 15000,
     DATEADD(DAY, 25, GETDATE()), 'Active', 'Paid', 'Account 456');
END;

UPDATE dbo.Policies
SET CustomerID = 3,
    AgentID = 502,
    PolicyType = 'Vehicle',
    Premium = 8000,
    DueDate = DATEADD(DAY, -10, CAST(GETDATE() AS DATE)),
    PolicyStatus = 'Active',
    PremiumStatus = 'Pending',
    SensitiveDetails = 'Vehicle ID 789'
WHERE PolicyID = 103;

IF NOT EXISTS (SELECT 1 FROM dbo.Policies WHERE PolicyID = 103)
BEGIN
    INSERT INTO dbo.Policies
    (PolicyID, CustomerID, AgentID, PolicyType, Premium,
     DueDate, PolicyStatus, PremiumStatus, SensitiveDetails)
    VALUES
    (103, 3, 502, 'Vehicle', 8000,
     DATEADD(DAY, -10, GETDATE()), 'Active', 'Pending', 'Vehicle ID 789');
END;

UPDATE dbo.Policies
SET CustomerID = 4,
    AgentID = 502,
    PolicyType = 'Health',
    Premium = 10000,
    DueDate = DATEADD(DAY, -20, CAST(GETDATE() AS DATE)),
    PolicyStatus = 'Active',
    PremiumStatus = 'Pending',
    SensitiveDetails = 'Medical ID 321'
WHERE PolicyID = 104;

IF NOT EXISTS (SELECT 1 FROM dbo.Policies WHERE PolicyID = 104)
BEGIN
    INSERT INTO dbo.Policies
    (PolicyID, CustomerID, AgentID, PolicyType, Premium,
     DueDate, PolicyStatus, PremiumStatus, SensitiveDetails)
    VALUES
    (104, 4, 502, 'Health', 10000,
     DATEADD(DAY, -20, GETDATE()), 'Active', 'Pending', 'Medical ID 321');
END;
GO

-- 9. Insert or update Claims
UPDATE dbo.Claims
SET PolicyID = 101, ClaimStatus = 'Approved'
WHERE ClaimID = 1;

IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 1)
    INSERT INTO dbo.Claims VALUES (1, 101, 'Approved');

UPDATE dbo.Claims
SET PolicyID = 102, ClaimStatus = 'Pending'
WHERE ClaimID = 2;

IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 2)
    INSERT INTO dbo.Claims VALUES (2, 102, 'Pending');

UPDATE dbo.Claims
SET PolicyID = 103, ClaimStatus = 'Rejected'
WHERE ClaimID = 3;

IF NOT EXISTS (SELECT 1 FROM dbo.Claims WHERE ClaimID = 3)
    INSERT INTO dbo.Claims VALUES (3, 103, 'Rejected');
GO

-- 10. Add foreign key constraints if missing
IF NOT EXISTS
(
    SELECT 1 FROM sys.foreign_keys
    WHERE name = 'FK_Policies_Customers'
)
BEGIN
    ALTER TABLE dbo.Policies
    ADD CONSTRAINT FK_Policies_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES dbo.Customers(CustomerID);
END;
GO

IF NOT EXISTS
(
    SELECT 1 FROM sys.foreign_keys
    WHERE name = 'FK_Claims_Policies'
)
BEGIN
    ALTER TABLE dbo.Claims
    ADD CONSTRAINT FK_Claims_Policies
    FOREIGN KEY (PolicyID)
    REFERENCES dbo.Policies(PolicyID);
END;
GO

-- TASK 1: Create Policy Due View
CREATE OR ALTER VIEW dbo.vw_policy_due
AS
SELECT
    p.PolicyID,
    c.CustomerID,
    c.CustomerName,
    c.Email,
    c.Phone,
    p.AgentID,
    p.PolicyType,
    p.Premium,
    p.DueDate,
    p.PolicyStatus
FROM dbo.Policies AS p
INNER JOIN dbo.Customers AS c
    ON p.CustomerID = c.CustomerID
WHERE p.DueDate >= CAST(GETDATE() AS DATE)
  AND p.DueDate <= DATEADD(DAY, 30, CAST(GETDATE() AS DATE));
GO

-- 11. Display Policy Due View
SELECT * FROM dbo.vw_policy_due;
GO

-- 12. Display All Policies
SELECT * FROM dbo.Policies;
GO

-- 13. Display Customers
SELECT * FROM dbo.Customers;
GO

-- 14. Display Claims
SELECT * FROM dbo.Claims;
GO
