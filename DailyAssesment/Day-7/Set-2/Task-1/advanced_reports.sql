
USE BankLoanDB;

-- Query 1: Loans Overdue by More Than Three Installments

SELECT
    l.loan_id,
    c.customer_name,
    COUNT(li.installment_id) AS overdue_installments
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
INNER JOIN loan_installments li
    ON l.loan_id = li.loan_id
WHERE li.installment_status = 'Unpaid'
  AND li.due_date < CURDATE()
GROUP BY l.loan_id, c.customer_name
HAVING COUNT(li.installment_id) > 3;


-- Query 2: Customers Having Loans in More Than One Branch

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT l.branch_id) AS branch_count
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;


-- Query 3: Guarantors Who Are Also Borrowers (Self Join)

SELECT DISTINCT
    g.customer_id AS guarantor_customer_id,
    g.customer_name AS guarantor_name
FROM customers g
INNER JOIN loan_guarantors lg
    ON g.customer_id = lg.guarantor_customer_id
INNER JOIN loans guaranteed_loan
    ON lg.loan_id = guaranteed_loan.loan_id
INNER JOIN customers b
    ON guaranteed_loan.customer_id = b.customer_id
INNER JOIN loans own_loan
    ON g.customer_id = own_loan.customer_id;


-- Query 4: Branches Having No Loans

SELECT
    b.branch_id,
    b.branch_name,
    b.city
FROM branches b
LEFT JOIN loans l
    ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;


-- Query 5: Loan Details with Customer and Branch Information

SELECT
    l.loan_id,
    c.customer_name,
    b.branch_name,
    l.loan_amount,
    l.loan_date,
    l.loan_status
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
INNER JOIN branches b
    ON l.branch_id = b.branch_id
ORDER BY l.loan_id;


-- Query 6: Branch-wise Loan Count and Total Loan Amount

SELECT
    b.branch_id,
    b.branch_name,
    COUNT(l.loan_id) AS total_loans,
    COALESCE(SUM(l.loan_amount), 0) AS total_loan_amount
FROM branches b
LEFT JOIN loans l
    ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY b.branch_id;


-- Query 7: Total Repayment Amount for Each Loan

SELECT
    l.loan_id,
    c.customer_name,
    COALESCE(SUM(r.amount), 0) AS total_repaid
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
LEFT JOIN repayments r
    ON l.loan_id = r.loan_id
GROUP BY l.loan_id, c.customer_name
ORDER BY l.loan_id;


-- Query 8: Customer-wise Total Loan Exposure

SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(l.loan_amount), 0) AS total_exposure
FROM customers c
LEFT JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;


-- Query 9: Repayment Details with Customer and Branch Information

SELECT
    r.repayment_id,
    l.loan_id,
    c.customer_name,
    b.branch_name,
    r.repayment_date,
    r.amount
FROM repayments r
INNER JOIN loans l
    ON r.loan_id = l.loan_id
INNER JOIN customers c
    ON l.customer_id = c.customer_id
INNER JOIN branches b
    ON l.branch_id = b.branch_id
ORDER BY r.repayment_id;


-- Query 10: Paid and Unpaid Installment Summary

SELECT
    l.loan_id,
    c.customer_name,
    COUNT(li.installment_id) AS total_installments,
    SUM(CASE
        WHEN li.installment_status = 'Paid' THEN 1
        ELSE 0
    END) AS paid_installments,
    SUM(CASE
        WHEN li.installment_status = 'Unpaid' THEN 1
        ELSE 0
    END) AS unpaid_installments
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
LEFT JOIN loan_installments li
    ON l.loan_id = li.loan_id
GROUP BY l.loan_id, c.customer_name
ORDER BY l.loan_id;
