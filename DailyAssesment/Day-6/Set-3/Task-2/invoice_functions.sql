
USE TelecomDB;

-- 1. FORMAT INVOICE NUMBERS USING STRING FUNCTIONS
SELECT
    invoice_id,
    CONCAT('INV-', LPAD(invoice_id, 6, '0')) AS formatted_invoice_number,
    UPPER(payment_status) AS payment_status
FROM invoices;


-- 2. CALCULATE DUE-DATE STATUS USING DATE FUNCTIONS
SELECT
    invoice_id,
    subscriber_id,
    due_date,
    amount,
    payment_status,
    DATEDIFF(CURDATE(), due_date) AS days_difference,
    CASE
        WHEN payment_status = 'Paid'
            THEN 'Paid'
        WHEN DATEDIFF(CURDATE(), due_date) > 0
            THEN 'Overdue'
        WHEN DATEDIFF(CURDATE(), due_date) = 0
            THEN 'Due Today'
        ELSE 'Not Due'
    END AS due_date_status
FROM invoices;


-- 3. FORMAT INVOICE DATE
SELECT
    invoice_id,
    DATE_FORMAT(invoice_date, '%d-%m-%Y') AS formatted_invoice_date,
    DATE_FORMAT(due_date, '%d-%m-%Y') AS formatted_due_date
FROM invoices;
