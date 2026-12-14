
-- =====================================================
-- PROJECT: RETAIL BUSINESS INTELLIGENCE
-- DATABASE: retail_bi
-- TOOLS: MySQL Workbench
-- DATASET: Online Retail II
-- =====================================================


-- SECTION 1: DATABASE SETUP

USE retail_bi;


-- SECTION 2: GENERAL DATA OVERVIEW

-- Total number of transaction rows
SELECT
    COUNT(*) AS Total_Rows
FROM retail_sales;


-- Dataset date range
SELECT
    MIN(InvoiceDate) AS First_Transaction,
    MAX(InvoiceDate) AS Last_Transaction
FROM retail_sales;


-- Number of unique invoices, products, customers and countries
SELECT
    COUNT(DISTINCT Invoice) AS Total_Invoices,
    COUNT(DISTINCT StockCode) AS Unique_Products,
    COUNT(DISTINCT Customer_ID) AS Unique_Customers,
    COUNT(DISTINCT Country) AS Total_Countries
FROM retail_sales;


-- SECTION 3: DATA QUALITY ANALYSIS

-- Identify missing values and invalid transactions
SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE WHEN Quantity < 0
        THEN 1 ELSE 0 END) AS Negative_Quantity_Rows,

    SUM(CASE WHEN Revenue < 0
        THEN 1 ELSE 0 END) AS Negative_Revenue_Rows,

    SUM(CASE WHEN LEFT(Invoice, 1) = 'C'
        THEN 1 ELSE 0 END) AS Cancellation_Invoices,

    SUM(CASE WHEN Price <= 0
        THEN 1 ELSE 0 END) AS Non_Positive_Price_Rows,

    SUM(CASE WHEN Customer_ID IS NULL
        THEN 1 ELSE 0 END) AS Missing_Customer_ID,

    SUM(CASE WHEN Description IS NULL
        THEN 1 ELSE 0 END) AS Missing_Descriptions

FROM retail_sales;


-- SECTION 4: OVERALL SALES PERFORMANCE

-- Total revenue, positive revenue and negative revenue
SELECT
    ROUND(SUM(Revenue), 2) AS Net_Revenue,

    ROUND(SUM(CASE
        WHEN Revenue > 0 THEN Revenue
        ELSE 0
    END), 2) AS Positive_Revenue,

    ROUND(SUM(CASE
        WHEN Revenue < 0 THEN Revenue
        ELSE 0
    END), 2) AS Negative_Revenue

FROM retail_sales;


-- SECTION 5: MONTHLY REVENUE ANALYSIS

SELECT
    InvoiceYear,
    InvoiceMonth,

    ROUND(SUM(Revenue), 2) AS Monthly_Revenue,

    COUNT(DISTINCT Invoice) AS Total_Orders

FROM retail_sales

GROUP BY
    InvoiceYear,
    InvoiceMonth

ORDER BY
    InvoiceYear,
    InvoiceMonth;


-- SECTION 6: PRODUCT PERFORMANCE ANALYSIS

-- Top 10 products by revenue

SELECT
    StockCode,
    Description,

    SUM(Quantity) AS Total_Quantity_Sold,

    ROUND(SUM(Revenue), 2) AS Total_Revenue,

    COUNT(DISTINCT Invoice) AS Total_Orders

FROM retail_sales

GROUP BY
    StockCode,
    Description

ORDER BY
    Total_Revenue DESC

LIMIT 10;


-- SECTION 7: COUNTRY-WISE SALES ANALYSIS

SELECT
    Country,

    ROUND(SUM(Revenue), 2) AS Total_Revenue,

    COUNT(DISTINCT Invoice) AS Total_Orders,

    COUNT(DISTINCT Customer_ID) AS Total_Customers,

    SUM(Quantity) AS Total_Units_Sold

FROM retail_sales

GROUP BY Country

ORDER BY Total_Revenue DESC;


-- SECTION 8: ORDER ANALYSIS

-- Average, minimum and maximum order value

SELECT
    COUNT(*) AS Total_Orders,

    ROUND(AVG(Order_Revenue), 2) AS Average_Order_Value,

    ROUND(MIN(Order_Revenue), 2) AS Minimum_Order_Value,

    ROUND(MAX(Order_Revenue), 2) AS Maximum_Order_Value

FROM (
    SELECT
        Invoice,
        SUM(Revenue) AS Order_Revenue

    FROM retail_sales

    GROUP BY Invoice

) AS Order_Summary;


-- Top 5 invoices by revenue

SELECT
    Invoice,

    COUNT(*) AS Product_Lines,

    COUNT(DISTINCT StockCode) AS Unique_Products,

    ROUND(SUM(Revenue), 2) AS Invoice_Revenue

FROM retail_sales

GROUP BY Invoice

ORDER BY Invoice_Revenue DESC

LIMIT 5;


-- SECTION 9: CUSTOMER ANALYSIS

-- Top 10 customers by revenue

SELECT
    Customer_ID,

    COUNT(DISTINCT Invoice) AS Total_Orders,

    ROUND(SUM(Revenue), 2) AS Total_Revenue,

    SUM(Quantity) AS Total_Quantity_Purchased

FROM retail_sales

WHERE Customer_ID IS NOT NULL

GROUP BY Customer_ID

ORDER BY Total_Revenue DESC

LIMIT 10;


-- SECTION 10: TRANSACTION CATEGORY ANALYSIS

SELECT
    TransactionCategory,

    COUNT(*) AS Total_Transactions,

    ROUND(SUM(Revenue), 2) AS Total_Revenue,

    SUM(Quantity) AS Total_Quantity

FROM retail_sales

GROUP BY TransactionCategory

ORDER BY Total_Revenue DESC;


-- SECTION 11: UNUSUAL INVOICE ANALYSIS

-- Examine the two unusually large invoices

SELECT
    Invoice,

    COUNT(*) AS Product_Lines,

    ROUND(SUM(Revenue), 2) AS Invoice_Revenue

FROM retail_sales

WHERE Invoice IN ('581483', '541431')

GROUP BY Invoice;


-- Compare revenue including and excluding these invoices

SELECT
    ROUND(SUM(Revenue), 2) AS Total_Revenue,

    ROUND(SUM(CASE
        WHEN Invoice IN ('581483', '541431')
        THEN Revenue
        ELSE 0
    END), 2) AS Unusual_Invoice_Revenue,

    ROUND(SUM(CASE
        WHEN Invoice NOT IN ('581483', '541431')
        THEN Revenue
        ELSE 0
    END), 2) AS Revenue_Excluding_Unusual_Invoices

FROM retail_sales;


-- END OF RETAIL BUSINESS INTELLIGENCE SQL ANALYSIS
