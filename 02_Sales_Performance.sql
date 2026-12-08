USE retail_sales_analysis;

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    SUM(revenue) AS total_revenue,
    SUM(cogs) AS total_cogs,
    SUM(profit) AS total_profit,

    ROUND(
        SUM(revenue) / COUNT(DISTINCT order_id), 2
    ) AS average_order_value,

    ROUND(
        SUM(profit) / NULLIF(SUM(revenue), 0) * 100, 2
    ) AS profit_margin_percentage

FROM retail_sales_cleaned_v2
WHERE NULLIF(TRIM(order_id), '') IS NOT NULL
AND order_status = 'Completed';