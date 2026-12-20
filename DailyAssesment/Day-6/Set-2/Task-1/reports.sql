USE InsuranceDB;

-- QUERY 1: Policies expiring in the next 30 days

SELECT
    policy_id,
    customer_id,
    product_name,
    policy_end_date,
    premium_amount,
    status
FROM policies
WHERE policy_end_date BETWEEN CURDATE()
    AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
    AND status = 'Active'
ORDER BY policy_end_date;


-- QUERY 3: Customers having more than one active policy

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(p.policy_id) AS active_policy_count
FROM customers c
JOIN policies p
    ON c.customer_id = p.customer_id
WHERE p.status = 'Active'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1;



-- QUERY 8: Top 5 agents by premium collected

SELECT
    p.agent_id,
    SUM(pr.amount) AS total_premium_collected
FROM policies p
JOIN premiums pr
    ON p.policy_id = pr.policy_id
WHERE pr.payment_status = 'Paid'
GROUP BY p.agent_id
ORDER BY total_premium_collected DESC
LIMIT 5;