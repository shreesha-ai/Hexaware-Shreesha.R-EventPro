
CREATE DATABASE BankBalanceGuardDB;
GO

USE BankBalanceGuardDB;
GO

-- 1. Create Accounts Table
CREATE TABLE accounts
(
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100),
    account_type VARCHAR(30),
    balance DECIMAL(12,2)
);
GO

-- 2. Create Account Transaction Table
CREATE TABLE account_transaction
(
    transaction_id INT PRIMARY KEY,
    account_id INT,
    transaction_type VARCHAR(20),
    amount DECIMAL(12,2),
    transaction_date DATETIME2 DEFAULT SYSDATETIME(),

    FOREIGN KEY (account_id)
    REFERENCES accounts(account_id)
);
GO

-- 3. Create Transaction Audit Table
CREATE TABLE transaction_audit
(
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    transaction_id INT,
    account_id INT,
    operation_type VARCHAR(20),
    old_amount DECIMAL(12,2),
    new_amount DECIMAL(12,2),
    changed_by VARCHAR(100),
    changed_at DATETIME2 DEFAULT SYSDATETIME()
);
GO

-- 4. Insert Sample Accounts
INSERT INTO accounts VALUES
(101, 'Rahul', 'Savings', 10000),
(102, 'Priya', 'Savings', 15000),
(103, 'Kumar', 'Current', 20000),
(104, 'Sneha', 'Savings', 12000),
(105, 'Arun', 'Savings', 18000);
GO

-- 5. Create Account Balance View
CREATE VIEW vw_savings_accounts
AS
SELECT
    account_id,
    account_holder,
    account_type,
    balance
FROM accounts
WHERE account_type = 'Savings';
GO

-- 6. AFTER INSERT, UPDATE, DELETE Trigger
CREATE TRIGGER trg_TransactionAudit
ON account_transaction
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- INSERT Audit
    INSERT INTO transaction_audit
    (
        transaction_id,
        account_id,
        operation_type,
        old_amount,
        new_amount,
        changed_by
    )
    SELECT
        i.transaction_id,
        i.account_id,
        'INSERT',
        NULL,
        i.amount,
        ORIGINAL_LOGIN()
    FROM inserted i
    LEFT JOIN deleted d
        ON i.transaction_id = d.transaction_id
    WHERE d.transaction_id IS NULL;

    -- UPDATE Audit
    INSERT INTO transaction_audit
    (
        transaction_id,
        account_id,
        operation_type,
        old_amount,
        new_amount,
        changed_by
    )
    SELECT
        i.transaction_id,
        i.account_id,
        'UPDATE',
        d.amount,
        i.amount,
        ORIGINAL_LOGIN()
    FROM inserted i
    INNER JOIN deleted d
        ON i.transaction_id = d.transaction_id;

    -- DELETE Audit
    INSERT INTO transaction_audit
    (
        transaction_id,
        account_id,
        operation_type,
        old_amount,
        new_amount,
        changed_by
    )
    SELECT
        d.transaction_id,
        d.account_id,
        'DELETE',
        d.amount,
        NULL,
        ORIGINAL_LOGIN()
    FROM deleted d
    LEFT JOIN inserted i
        ON d.transaction_id = i.transaction_id
    WHERE i.transaction_id IS NULL;
END;
GO

-- 7. INSTEAD OF UPDATE Trigger on View
CREATE TRIGGER trg_PreventNegativeBalance
ON vw_savings_accounts
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Check for negative balance
    IF EXISTS
    (
        SELECT 1
        FROM inserted i
        WHERE i.balance < 0
    )
    BEGIN
        THROW 50002,
        'Savings account balance cannot be negative.',
        1;
    END;

    -- Apply valid updates
    UPDATE a
    SET
        a.account_holder = i.account_holder,
        a.account_type = i.account_type,
        a.balance = i.balance
    FROM accounts a
    INNER JOIN inserted i
        ON a.account_id = i.account_id;
END;
GO
