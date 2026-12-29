
USE gdb041;

-- 1. Check total sales records
SELECT COUNT(*) AS total_sales_records
FROM fact_sales_monthly;

-- 2. View sample sales records
SELECT *
FROM fact_sales_monthly
LIMIT 20;

-- 3. Check missing values
SELECT
    SUM(date IS NULL) AS missing_dates,
    SUM(product_code IS NULL) AS missing_products,
    SUM(customer_code IS NULL) AS missing_customers,
    SUM(market IS NULL) AS missing_markets,
    SUM(sold_quantity IS NULL) AS missing_quantity
FROM fact_sales_monthly;

-- 4. Check duplicate sales records
SELECT
    date,
    product_code,
    customer_code,
    market,
    COUNT(*) AS duplicate_count
FROM fact_sales_monthly
GROUP BY
    date,
    product_code,
    customer_code,
    market
HAVING COUNT(*) > 1;

-- 5. Check invalid sales quantities
SELECT *
FROM fact_sales_monthly
WHERE sold_quantity < 0;

-- 6. Check date range
SELECT
    MIN(date) AS first_sales_date,
    MAX(date) AS last_sales_date
FROM fact_sales_monthly;

-- 7. Check distinct products and customers
SELECT
    COUNT(DISTINCT product_code) AS total_products,
    COUNT(DISTINCT customer_code) AS total_customers,
    COUNT(DISTINCT market) AS total_markets
FROM fact_sales_monthly;

-- 8. Check forecast records
SELECT COUNT(*) AS forecast_records
FROM fact_forecast_monthly;
