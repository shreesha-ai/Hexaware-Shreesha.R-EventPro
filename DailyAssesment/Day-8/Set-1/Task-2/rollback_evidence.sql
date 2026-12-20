USE BankTransferDB;

START TRANSACTION;

-- Debit Arun by ₹2,000
UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 101;

-- Check temporary balance
SELECT * FROM accounts
WHERE account_id = 101;

-- Deliberately cause an error
UPDATE accounts
SET balance = balance / 0
WHERE account_id = 101;

-- Undo the debit
ROLLBACK;

-- Verify original balances
SELECT account_id, account_holder, balance
FROM accounts
WHERE account_id IN (101, 102);