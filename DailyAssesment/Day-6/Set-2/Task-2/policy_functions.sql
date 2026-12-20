
USE InsuranceDB;


-- 1. DATE_ADD(): Calculate policy renewal date
SELECT
    policy_id,
    policy_start_date,
    DATE_ADD(policy_start_date, INTERVAL 1 YEAR) AS renewal_date
FROM policies;


-- 2. DATEDIFF(): Calculate policy duration in days
SELECT
    policy_id,
    policy_start_date,
    policy_end_date,
    DATEDIFF(policy_end_date, policy_start_date) AS policy_duration_days
FROM policies;


-- 3. CASE: Categorize customers by age
SELECT
    customer_id,
    customer_name,
    TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 30
            THEN 'Young'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 30 AND 49
            THEN 'Middle Aged'
        ELSE 'Senior'
    END AS age_category
FROM customers;


-- 4. STRING FUNCTIONS: Mask policy numbers
SELECT
    policy_id,
    CONCAT(
        'XXXXXX',
        RIGHT(CAST(policy_id AS CHAR), 3)
    ) AS masked_policy_number,
    UPPER(product_name) AS product_name
FROM policies;
