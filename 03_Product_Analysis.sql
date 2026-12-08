USE retail_sales_analysis;

SELECT
    product_id,
    product_name,
    brand,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit

FROM retail_sales_cleaned_v2

WHERE order_id IS NOT NULL
AND order_status = 'Completed'

GROUP BY
    product_id,
    product_name,
    brand

ORDER BY total_revenue DESC;