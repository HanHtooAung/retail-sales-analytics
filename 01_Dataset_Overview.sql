USE retail_sales_analysis;

-- 1. Dataset overview
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT product_id) AS unique_products,
    COUNT(DISTINCT store_id) AS unique_stores,
    COUNT(DISTINCT customer_id) AS unique_customers,
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM retail_sales_cleaned_v2
WHERE NULLIF(TRIM(order_id), '') IS NOT NULL;

-- 2. Order status distribution
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM retail_sales_cleaned_v2
         WHERE order_id IS NOT NULL), 2
    ) AS percentage
FROM retail_sales_cleaned_v2
WHERE NULLIF(TRIM(order_id), '') IS NOT NULL
GROUP BY order_status
ORDER BY total_orders DESC;

-- 3. Missing values
SELECT
    COUNT(*) AS total_rows,
    SUM(order_date IS NULL) AS missing_dates,
    SUM(customer_name IS NULL) AS missing_customer_names,
    SUM(product_name IS NULL) AS missing_product_names,
    SUM(order_time IS NULL) AS missing_order_times
FROM retail_sales_cleaned_v2
WHERE NULLIF(TRIM(order_id), '') IS NOT NULL;