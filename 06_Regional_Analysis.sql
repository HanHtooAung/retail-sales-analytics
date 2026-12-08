USE retail_sales_analysis;


SELECT
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit

FROM retail_sales_cleaned_v2

WHERE order_id IS NOT NULL
AND order_status = 'Completed'

GROUP BY region
ORDER BY total_revenue DESC;


-- 2. Customer segment performance
SELECT
    customer_segment,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit

FROM retail_sales_cleaned_v2

WHERE order_id IS NOT NULL
AND order_status = 'Completed'

GROUP BY customer_segment
ORDER BY total_revenue DESC;