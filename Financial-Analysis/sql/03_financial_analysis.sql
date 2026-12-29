
-- =============================================
-- FINANCIAL ANALYSIS
-- REVENUE AND PROFITABILITY
-- =============================================

-- 1. Monthly sales performance

SELECT
    YEAR(date) AS sales_year,
    MONTH(date) AS sales_month,
    SUM(Qty) AS total_quantity,
    SUM(net_sales_amount) AS total_sales
FROM fact_sales_monthly
GROUP BY YEAR(date), MONTH(date)
ORDER BY sales_year, sales_month;


-- 2. Sales performance by market

SELECT
    c.market,
    SUM(s.net_sales_amount) AS total_sales
FROM fact_sales_monthly s
LEFT JOIN dim_customer c
    ON s.customer_code = c.customer_code
GROUP BY c.market
ORDER BY total_sales DESC;


-- 3. Product-wise sales performance

SELECT
    p.product_code,
    p.product,
    p.category,
    SUM(s.Qty) AS total_quantity,
    SUM(s.net_sales_amount) AS total_sales
FROM fact_sales_monthly s
LEFT JOIN dim_product p
    ON s.product_code = p.product_code
GROUP BY
    p.product_code,
    p.product,
    p.category
ORDER BY total_sales DESC;


-- 4. Yearly sales performance

SELECT
    YEAR(date) AS sales_year,
    SUM(net_sales_amount) AS annual_sales
FROM fact_sales_monthly
GROUP BY YEAR(date)
ORDER BY sales_year;


-- 5. Customer contribution

SELECT
    customer_code,
    SUM(net_sales_amount) AS customer_sales
FROM fact_sales_monthly
GROUP BY customer_code
ORDER BY customer_sales DESC
LIMIT 10;


-- 6. Check sales records

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customer_code) AS unique_customers,
    COUNT(DISTINCT product_code) AS unique_products,
    SUM(Qty) AS total_quantity,
    SUM(net_sales_amount) AS total_sales
FROM fact_sales_monthly;
