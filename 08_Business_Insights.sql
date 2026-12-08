USE retail_sales_analysis;

-- 1. Top 5 Products by Revenue
SELECT
    product_name,
    SUM(revenue) AS total_revenue
FROM retail_sales_cleaned_v2
WHERE order_status = 'Completed'
  AND NULLIF(TRIM(order_id), '') IS NOT NULL
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 5;


-- 2. Top 5 Products by Profit
SELECT
    product_name,
    SUM(profit) AS total_profit
FROM retail_sales_cleaned_v2
WHERE order_status = 'Completed'
  AND NULLIF(TRIM(order_id), '') IS NOT NULL
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 5;


-- 3. Best Performing Region
SELECT
    region,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit
FROM retail_sales_cleaned_v2
WHERE order_status = 'Completed'
  AND NULLIF(TRIM(order_id), '') IS NOT NULL
GROUP BY region
ORDER BY total_revenue DESC
LIMIT 1;


-- 4. Payment Method Analysis
SELECT
    payment_method,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(revenue) AS total_revenue
FROM retail_sales_cleaned_v2
WHERE order_status = 'Completed'
  AND NULLIF(TRIM(order_id), '') IS NOT NULL
GROUP BY payment_method
ORDER BY total_revenue DESC;