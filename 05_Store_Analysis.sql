USE retail_sales_analysis;

SELECT
    store_id,
    store_name,
    city,
    store_type,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit

FROM retail_sales_cleaned_v2

WHERE order_id IS NOT NULL
AND order_status = 'Completed'

GROUP BY
    store_id,
    store_name,
    city,
    store_type

ORDER BY total_revenue DESC;