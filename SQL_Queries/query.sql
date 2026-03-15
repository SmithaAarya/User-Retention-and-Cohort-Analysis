-- =========================================
-- Customer Cohort & Retention Analysis
-- Dataset: Online Retail
-- Database: retail_analysis
-- =========================================


-- 1. Check total rows in dataset
SELECT COUNT(*) AS total_rows
FROM online_retail;


-- 2. Check dataset time range
SELECT 
MIN(InvoiceDate) AS start_date,
MAX(InvoiceDate) AS end_date
FROM online_retail;


-- 3. Remove rows where CustomerID is NULL
DELETE FROM online_retail
WHERE CustomerID IS NULL;


-- 4. Check remaining rows
SELECT COUNT(*) AS remaining_rows
FROM online_retail;


-- 5. Count unique customers
SELECT COUNT(DISTINCT CustomerID) AS total_customers
FROM online_retail;


-- 6. View first few rows
SELECT *
FROM online_retail
LIMIT 10;


-- =========================================
-- CUSTOMER FIRST PURCHASE (COHORT DATE)
-- =========================================

SELECT
CustomerID,
MIN(InvoiceDate) AS first_purchase_date
FROM online_retail
GROUP BY CustomerID
LIMIT 10;


-- =========================================
-- CREATE COHORT MONTH
-- =========================================

SELECT
CustomerID,
DATE_FORMAT(MIN(InvoiceDate), '%Y-%m') AS cohort_month
FROM online_retail
GROUP BY CustomerID
LIMIT 10;


-- =========================================
-- CREATE PURCHASE MONTH
-- =========================================

SELECT
CustomerID,
DATE_FORMAT(InvoiceDate,'%Y-%m') AS purchase_month
FROM online_retail
LIMIT 10;


-- =========================================
-- CREATE COHORT TABLE
-- =========================================

CREATE TEMPORARY TABLE cohort_data AS
SELECT
CustomerID,
DATE_FORMAT(MIN(InvoiceDate), '%Y-%m') AS cohort_month
FROM online_retail
GROUP BY CustomerID;


-- =========================================
-- JOIN COHORT DATA WITH ORIGINAL TABLE
-- =========================================

CREATE TEMPORARY TABLE cohort_transactions AS
SELECT
o.CustomerID,
o.InvoiceDate,
c.cohort_month,
DATE_FORMAT(o.InvoiceDate,'%Y-%m') AS purchase_month
FROM online_retail o
JOIN cohort_data c
ON o.CustomerID = c.CustomerID;


-- =========================================
-- CALCULATE MONTH DIFFERENCE
-- =========================================

CREATE TEMPORARY TABLE cohort_month_diff AS
SELECT
CustomerID,
cohort_month,
purchase_month,
PERIOD_DIFF(
DATE_FORMAT(STR_TO_DATE(purchase_month,'%Y-%m'),'%Y%m'),
DATE_FORMAT(STR_TO_DATE(cohort_month,'%Y-%m'),'%Y%m')
) AS month_number
FROM cohort_transactions;


-- =========================================
-- COUNT CUSTOMERS PER COHORT
-- =========================================

SELECT
cohort_month,
month_number,
COUNT(DISTINCT CustomerID) AS customers
FROM cohort_month_diff
GROUP BY cohort_month, month_number
ORDER BY cohort_month, month_number;


-- =========================================
-- CUSTOMER RETENTION TABLE
-- =========================================

SELECT
cohort_month,
month_number,
COUNT(DISTINCT CustomerID) AS customers
FROM cohort_month_diff
GROUP BY cohort_month, month_number
ORDER BY cohort_month, month_number;


-- =========================================
-- ADDITIONAL ANALYSIS
-- =========================================


-- Top 10 countries by sales
SELECT
Country,
SUM(Quantity * UnitPrice) AS total_revenue
FROM online_retail
GROUP BY Country
ORDER BY total_revenue DESC
LIMIT 10;


-- Top 10 customers by revenue
SELECT
CustomerID,
SUM(Quantity * UnitPrice) AS total_spent
FROM online_retail
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 10;


-- Monthly revenue trend
SELECT
DATE_FORMAT(InvoiceDate,'%Y-%m') AS month,
SUM(Quantity * UnitPrice) AS monthly_revenue
FROM online_retail
GROUP BY month
ORDER BY month;


-- Most popular products
SELECT
Description,
SUM(Quantity) AS total_quantity
FROM online_retail
GROUP BY Description
ORDER BY total_quantity DESC
LIMIT 10;