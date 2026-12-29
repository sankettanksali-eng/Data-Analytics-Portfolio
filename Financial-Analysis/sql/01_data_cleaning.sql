
-- BUSINESS PERFORMANCE ANALYTICS
-- Finance View: Data Cleaning
-- SQL reconstruction based on project dataset

-- 1. Inspect customer dimension

SELECT *
FROM dim_customer;

-- 2. Check duplicate customer records

SELECT
    customer_code,
    COUNT(*) AS record_count
FROM dim_customer
GROUP BY customer_code
HAVING COUNT(*) > 1;

-- 3. Identify exact duplicate rows

SELECT
    customer_code,
    customer,
    market,
    platform,
    channel,
    COUNT(*) AS duplicate_count
FROM dim_customer
GROUP BY
    customer_code,
    customer,
    market,
    platform,
    channel
HAVING COUNT(*) > 1;

-- 4. Create a cleaned customer table
-- Removes exact duplicate rows while retaining
-- different market/platform/channel combinations.

CREATE TABLE dim_customer_clean AS
SELECT DISTINCT
    customer_code,
    customer,
    market,
    platform,
    channel
FROM dim_customer;

-- 5. Verify cleaned customer records

SELECT *
FROM dim_customer_clean;

SELECT COUNT(*) AS total_records
FROM dim_customer_clean;
