
USE BankBranchDB;

INSERT INTO customers (customer_name, customer_address) VALUES
('Arun', 'Chennai'),
('Priya', 'Coimbatore'),
('Kumar', 'Pollachi'),
('Divya', 'Madurai'),
('Ravi', 'Salem'),
('Meena', 'Trichy'),
('Karthik', 'Erode'),
('Anu', 'Hosur'),
('Vijay', 'Tiruppur'),
('Sneha', 'Vellore');

INSERT INTO branches (branch_name) VALUES
('Chennai Main Branch'),
('Coimbatore Branch'),
('Pollachi Branch'),
('Madurai Branch'),
('Salem Branch');

INSERT INTO managers (manager_name, branch_id) VALUES
('Manager Arun', 1),
('Manager Priya', 2),
('Manager Kumar', 3),
('Manager Divya', 4),
('Manager Ravi', 5);

INSERT INTO accounts
(account_number, customer_id, branch_id, manager_id, account_type, balance, opened_date)
VALUES
('ACC1001', 1, 1, 1, 'Savings', 50000, '2026-07-05'),
('ACC1002', 2, 2, 2, 'Current', 75000, '2026-07-12'),
('ACC1003', 3, 3, 3, 'Savings', 30000, '2026-08-10'),
('ACC1004', 4, 4, 4, 'Fixed Deposit', 100000, '2026-08-15'),
('ACC1005', 5, 5, 5, 'Savings', 45000, '2026-09-02'),
('ACC1006', 6, 1, 1, 'Current', 90000, '2026-09-10'),
('ACC1007', 7, 2, 2, 'Savings', 25000, '2026-10-05'),
('ACC1008', 8, 3, 3, 'Fixed Deposit', 120000, '2026-10-12'),
('ACC1009', 9, 4, 4, 'Savings', 60000, '2026-11-01'),
('ACC1010', 10, 5, 5, 'Current', 80000, '2026-11-15');

INSERT INTO activity_logs (account_id, last_transaction_text) VALUES
(1, 'ATM withdrawal'),
(2, 'Online transfer'),
(3, 'Cash deposit'),
(4, 'Fixed deposit opened'),
(5, 'UPI payment'),
(6, 'Cheque deposit'),
(7, 'ATM withdrawal'),
(8, 'Fixed deposit opened'),
(9, 'UPI payment'),
(10, 'Online transfer');

-- View inserted accounts
SELECT * FROM accounts;

-- UPDATE account balance
SELECT * FROM accounts
WHERE account_number = 'ACC1001';

UPDATE accounts
SET balance = 55000
WHERE account_number = 'ACC1001';

SELECT * FROM accounts
WHERE account_number = 'ACC1001';

-- DELETE an account
SELECT * FROM accounts
WHERE account_number = 'ACC1010';

DELETE FROM accounts
WHERE account_number = 'ACC1010';

SELECT * FROM accounts
WHERE account_number = 'ACC1010';

-- WHERE with AND
SELECT * FROM accounts
WHERE account_type = 'Savings'
AND balance > 30000;

-- WHERE with OR
SELECT * FROM accounts
WHERE branch_id = 1
OR branch_id = 2;

-- WHERE with IN
SELECT * FROM accounts
WHERE account_type IN ('Savings', 'Current');

-- WHERE with BETWEEN
SELECT * FROM accounts
WHERE balance BETWEEN 30000 AND 80000;

-- Accounts opened in the last quarter (Q3 2026)
-- with balance above 40000
SELECT * FROM accounts
WHERE opened_date >= '2026-07-01'
AND opened_date < '2026-10-01'
AND balance > 40000;
