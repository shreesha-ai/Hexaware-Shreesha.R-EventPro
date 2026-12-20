
USE TelecomDB;

-- 1. TOTAL CALL MINUTES PER PLAN
SELECT
    p.plan_name,
    SUM(cr.duration_minutes) AS total_call_minutes
FROM plans p
JOIN subscribers s ON p.plan_id = s.plan_id
JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_call_minutes DESC;


-- 2. SUBSCRIBERS EXCEEDING THEIR DATA LIMIT
SELECT
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit_gb,
    SUM(cr.data_used_gb) AS total_data_used_gb
FROM subscribers s
JOIN plans p ON s.plan_id = p.plan_id
JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit_gb
HAVING SUM(cr.data_used_gb) > p.data_limit_gb;


-- 3. MONTH-WISE REVENUE
SELECT
    DATE_FORMAT(invoice_date, '%Y-%m') AS revenue_month,
    SUM(amount) AS total_revenue
FROM invoices
WHERE payment_status = 'Paid'
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY revenue_month;


-- 4. INVOICES OVERDUE BY MORE THAN 15 DAYS
SELECT
    invoice_id,
    subscriber_id,
    due_date,
    amount,
    DATEDIFF(CURDATE(), due_date) AS overdue_days
FROM invoices
WHERE payment_status = 'Unpaid'
  AND DATEDIFF(CURDATE(), due_date) > 15;


-- 5. SUBSCRIBERS WITH NO USAGE
SELECT
    s.subscriber_id,
    s.subscriber_name
FROM subscribers s
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
WHERE cr.record_id IS NULL;


-- 6. AVERAGE REVENUE PER USER (ARPU) BY CIRCLE
SELECT
    s.circle,
    ROUND(
        SUM(CASE
            WHEN i.payment_status = 'Paid' THEN i.amount
            ELSE 0
        END) / COUNT(DISTINCT s.subscriber_id),
        2
    ) AS arpu
FROM subscribers s
LEFT JOIN invoices i
    ON s.subscriber_id = i.subscriber_id
GROUP BY s.circle;


-- 7. PLAN POPULARITY
SELECT
    p.plan_name,
    COUNT(s.subscriber_id) AS subscriber_count
FROM plans p
LEFT JOIN subscribers s
    ON p.plan_id = s.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY subscriber_count DESC;


-- 8. TOP 10 DATA CONSUMERS
SELECT
    s.subscriber_id,
    s.subscriber_name,
    ROUND(SUM(cr.data_used_gb), 2) AS total_data_used_gb
FROM subscribers s
JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_used_gb DESC
LIMIT 10;
