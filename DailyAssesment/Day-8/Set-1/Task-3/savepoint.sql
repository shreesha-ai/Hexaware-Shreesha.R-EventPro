USE BankTransferDB;

START TRANSACTION;

-- Debit Arun
UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 101
AND account_status = 'Active'
AND balance >= 2000;

-- Credit Priya
UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 102
AND account_status = 'Active';

-- Record transfer
INSERT INTO bank_transactions
(account_id, transaction_type, amount, transaction_date, description, balance_after)
SELECT account_id, 'Debit', 2000, NOW(), 'Transfer debit', balance
FROM accounts WHERE account_id = 101;

INSERT INTO bank_transactions
(account_id, transaction_type, amount, transaction_date, description, balance_after)
SELECT account_id, 'Credit', 2000, NOW(), 'Transfer credit', balance
FROM accounts WHERE account_id = 102;

-- Savepoint before fee
SAVEPOINT before_fee;

-- Deduct ₹50 fee
UPDATE accounts
SET balance = balance - 50
WHERE account_id = 101;

-- Undo only the fee
ROLLBACK TO SAVEPOINT before_fee;

-- Keep the transfer
COMMIT;

SELECT account_id, account_holder, balance
FROM accounts
WHERE account_id IN (101, 102);