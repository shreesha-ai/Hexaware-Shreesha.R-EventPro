USE BankLoanDB;

SELECT
    b.branch_id,
    b.branch_name,
    MAX(l.loan_amount) AS highest_loan
FROM branches b
INNER JOIN loans l
    ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.loan_amount) > (
    SELECT AVG(branch_max)
    FROM (
        SELECT
            MAX(loan_amount) AS branch_max
        FROM loans
        GROUP BY branch_id
    ) AS branch_maximums
);