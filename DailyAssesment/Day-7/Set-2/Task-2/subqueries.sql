
USE BankLoanDB;

-- Query 1: Uncorrelated Subquery - Customers Whose Loan Exposure Exceeds the Average Branch Loan Exposure

SELECT
    c.customer_id,
    c.customer_name,
    SUM(l.loan_amount) AS total_exposure
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(l.loan_amount) > (
    SELECT AVG(branch_total)
    FROM (
        SELECT SUM(loan_amount) AS branch_total
        FROM loans
        GROUP BY branch_id
    ) AS branch_averages
);


-- Query 2: Correlated Subquery - Customers Whose Loan Exposure Exceeds Their Branch's Average Customer Exposure

SELECT
    c.customer_id,
    c.customer_name,
    l.branch_id,
    SUM(l.loan_amount) AS total_exposure
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name, l.branch_id
HAVING SUM(l.loan_amount) > (
    SELECT AVG(customer_exposure)
    FROM (
        SELECT
            l2.customer_id,
            SUM(l2.loan_amount) AS customer_exposure
        FROM loans l2
        WHERE l2.branch_id = l.branch_id
        GROUP BY l2.customer_id
    ) AS branch_customer_averages
);
