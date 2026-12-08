USE retail_sales_analysis;

SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    DATE_FORMAT(order_date, '%Y-%m') AS sales_period,

    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit

FROM retail_sales_cleaned_v2

WHERE NULLIF(TRIM(order_id), '') IS NOT NULL
AND order_status = 'Completed'

GROUP BY
    YEAR(order_date),
    MONTH(order_date),
    DATE_FORMAT(order_date, '%Y-%m')

ORDER BY
    sales_year,
    sales_month;