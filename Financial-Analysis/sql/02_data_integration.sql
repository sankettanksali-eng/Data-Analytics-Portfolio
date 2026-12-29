
-- BUSINESS PERFORMANCE ANALYTICS
-- Data Integration and Table Joins

-- 1. Join monthly sales with customer dimension

SELECT
    s.date,
    s.product_code,
    s.customer_code,
    c.customer,
    c.market,
    c.platform,
    c.channel,
    s.Qty,
    s.net_sales_amount
FROM fact_sales_monthly s
LEFT JOIN dim_customer_clean c
    ON s.customer_code = c.customer_code;


-- 2. Integrate product information

SELECT
    s.date,
    s.customer_code,
    s.product_code,
    p.product,
    p.category,
    p.segment,
    p.division,
    s.Qty,
    s.net_sales_amount
FROM fact_sales_monthly s
LEFT JOIN dim_product p
    ON s.product_code = p.product_code;


-- 3. Integrate market and regional information

SELECT
    s.date,
    s.customer_code,
    c.customer,
    c.market,
    m.sub_zone,
    m.region,
    s.Qty,
    s.net_sales_amount
FROM fact_sales_monthly s
LEFT JOIN dim_customer_clean c
    ON s.customer_code = c.customer_code
LEFT JOIN dim_market m
    ON c.market = m.market;


-- 4. Create consolidated sales analysis table

CREATE TABLE sales_analysis AS
SELECT
    s.date,
    s.product_code,
    s.customer_code,
    c.customer,
    c.market,
    m.region,
    p.product,
    p.category,
    p.segment,
    p.division,
    s.Qty,
    s.net_sales_amount
FROM fact_sales_monthly s
LEFT JOIN dim_customer_clean c
    ON s.customer_code = c.customer_code
LEFT JOIN dim_market m
    ON c.market = m.market
LEFT JOIN dim_product p
    ON s.product_code = p.product_code;


-- 5. Verify consolidated table

SELECT *
FROM sales_analysis;
