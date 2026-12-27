
USE BankBalanceGuardDB;
GO

-- 1. Test INSERT
INSERT INTO account_transaction
(transaction_id, account_id, transaction_type, amount)
VALUES
(1001, 101, 'Deposit', 2000),
(1002, 102, 'Withdrawal', 1000),
(1003, 103, 'Deposit', 5000);
GO

-- 2. Verify INSERT Audit
SELECT * FROM transaction_audit;
GO

-- 3. Test UPDATE
UPDATE account_transaction
SET amount = 2500
WHERE transaction_id = 1001;
GO

-- 4. Verify UPDATE Audit
SELECT * FROM transaction_audit;
GO

-- 5. Test DELETE
DELETE FROM account_transaction
WHERE transaction_id = 1002;
GO

-- 6. Verify DELETE Audit
SELECT * FROM transaction_audit;
GO

-- 7. Test Valid Balance Update
UPDATE vw_savings_accounts
SET balance = balance + 1000
WHERE account_id = 101;
GO

-- 8. Test Batch Update of Five Accounts
BEGIN TRY

    UPDATE vw_savings_accounts
    SET balance =
        CASE account_id
            WHEN 101 THEN 12000
            WHEN 102 THEN 16000
            WHEN 103 THEN 1000
            WHEN 104 THEN -500
            WHEN 105 THEN 20000
        END
    WHERE account_id IN (101, 102, 104, 105);

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO

-- 9. Verify Final Account Balances
SELECT * FROM accounts;
GO

-- 10. Verify Complete Transaction Audit
SELECT *
FROM transaction_audit
ORDER BY audit_id;
GO
