USE retail_sales_analysis;

SELECT
    category,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit,

    ROUND(
        SUM(profit) / NULLIF(SUM(revenue), 0) * 100, 2
    ) AS profit_margin_percentage

FROM retail_sales_cleaned_v2

WHERE order_id IS NOT NULL
AND order_status = 'Completed'

GROUP BY category

ORDER BY total_revenue DESC;