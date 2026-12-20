
USE BankTransferDB;

START TRANSACTION;

SELECT * FROM accounts
WHERE account_id IN (101, 102)
FOR UPDATE;

UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 101
AND account_status = 'Active'
AND balance >= 2000;

UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 102
AND account_status = 'Active';

INSERT INTO bank_transactions
(account_id, transaction_type, amount, transaction_date, description, balance_after)
SELECT account_id, 'Debit', 2000, NOW(), 'Funds transfer debit', balance
FROM accounts WHERE account_id = 101;

INSERT INTO bank_transactions
(account_id, transaction_type, amount, transaction_date, description, balance_after)
SELECT account_id, 'Credit', 2000, NOW(), 'Funds transfer credit', balance
FROM accounts WHERE account_id = 102;

COMMIT;

SELECT * FROM accounts;