
USE TelecomDB;

-- 1. VIEW SUBSCRIBERS AND THEIR USAGE
-- Subscribers without usage records will show NULL values.

SELECT
    s.subscriber_id,
    s.subscriber_name,
    cr.data_used_gb,
    cr.duration_minutes
FROM subscribers s
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
ORDER BY s.subscriber_id;


-- 2. SUM AND AVG WITHOUT NULL VALUES
SELECT
    COUNT(data_used_gb) AS non_null_usage_records,
    SUM(data_used_gb) AS total_data_used,
    AVG(data_used_gb) AS average_data_used
FROM (
    SELECT
        s.subscriber_id,
        SUM(cr.data_used_gb) AS data_used_gb
    FROM subscribers s
    LEFT JOIN call_records cr
        ON s.subscriber_id = cr.subscriber_id
    GROUP BY s.subscriber_id
) AS subscriber_usage;


-- 3. COMPARE SUM AND AVG WITH COALESCE
SELECT
    COUNT(*) AS total_subscribers,
    SUM(data_used_gb) AS sum_ignoring_null,
    AVG(data_used_gb) AS avg_ignoring_null,
    SUM(COALESCE(data_used_gb, 0)) AS sum_treating_null_as_zero,
    AVG(COALESCE(data_used_gb, 0)) AS avg_treating_null_as_zero
FROM (
    SELECT
        s.subscriber_id,
        SUM(cr.data_used_gb) AS data_used_gb
    FROM subscribers s
    LEFT JOIN call_records cr
        ON s.subscriber_id = cr.subscriber_id
    GROUP BY s.subscriber_id
) AS subscriber_usage;
