
USE RetailInventoryDB;

WITH monthly_sales AS (
    SELECT
        oi.product_id,
        p.product_name,
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM order_items oi
    JOIN products p
        ON oi.product_id = p.product_id
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'Paid'
    GROUP BY
        oi.product_id,
        p.product_name,
        DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    product_id,
    product_name,
    sales_month,
    total_sales,

    LAG(total_sales) OVER (
        PARTITION BY product_id
        ORDER BY sales_month
    ) AS previous_month_sales,

    LEAD(total_sales) OVER (
        PARTITION BY product_id
        ORDER BY sales_month
    ) AS next_month_sales,

    total_sales - LAG(total_sales) OVER (
        PARTITION BY product_id
        ORDER BY sales_month
    ) AS month_on_month_change

FROM monthly_sales
ORDER BY product_id, sales_month;
