-- ==========================================
-- E-COMMERCE SALES ANALYSIS PROJECT
-- SQL DATA ANALYSIS AND DATA CLEANING
-- ==========================================

USE ecommerce_analysis;

-- Original Dataset: online_retail
-- Cleaned Dataset: cleaned_online_retail
-- Total Cleaned Records: 536641
-- Net Revenue: 9726006.95

-- 1. MONTHLY REVENUE ANALYSIS

SELECT
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS Sales_Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue
FROM cleaned_online_retail
GROUP BY Sales_Month
ORDER BY Sales_Month;

-- 2. TOP 10 BEST-SELLING PRODUCTS

SELECT
    Description,
    SUM(Quantity) AS Total_Quantity_Sold
FROM cleaned_online_retail
WHERE Quantity > 0
GROUP BY Description
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;

-- 3. CUSTOMER PURCHASE BEHAVIOUR

SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM cleaned_online_retail
WHERE CustomerID IS NOT NULL
AND InvoiceNo NOT LIKE 'C%'
GROUP BY CustomerID
ORDER BY Total_Orders DESC
LIMIT 10;-- 3. CUSTOMER PURCHASE BEHAVIOUR

SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM cleaned_online_retail
WHERE CustomerID IS NOT NULL
AND InvoiceNo NOT LIKE 'C%'
GROUP BY CustomerID
ORDER BY Total_Orders DESC
LIMIT 10;

-- 3. CUSTOMER PURCHASE BEHAVIOUR

SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM cleaned_online_retail
WHERE CustomerID IS NOT NULL
AND InvoiceNo NOT LIKE 'C%'
GROUP BY CustomerID
ORDER BY Total_Orders DESC
LIMIT 10;

-- 4. REPEAT CUSTOMER ANALYSIS

SELECT
    COUNT(*) AS Repeat_Customers
FROM (
    SELECT CustomerID
    FROM cleaned_online_retail
    WHERE CustomerID IS NOT NULL
    AND InvoiceNo NOT LIKE 'C%'
    GROUP BY CustomerID
    HAVING COUNT(DISTINCT InvoiceNo) > 1
) AS repeat_buyers;

-- 5. REPEAT CUSTOMER PERCENTAGE

SELECT
    ROUND(
        (COUNT(*) / (
            SELECT COUNT(DISTINCT CustomerID)
            FROM cleaned_online_retail
            WHERE CustomerID IS NOT NULL
            AND InvoiceNo NOT LIKE 'C%'
        )) * 100, 2
    ) AS Repeat_Customer_Percentage
FROM (
    SELECT CustomerID
    FROM cleaned_online_retail
    WHERE CustomerID IS NOT NULL
    AND InvoiceNo NOT LIKE 'C%'
    GROUP BY CustomerID
    HAVING COUNT(DISTINCT InvoiceNo) > 1
) AS repeat_buyers;

-- 6. COUNTRY-WISE SALES PERFORMANCE

SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM cleaned_online_retail
WHERE InvoiceNo NOT LIKE 'C%'
GROUP BY Country
ORDER BY Total_Revenue DESC
LIMIT 10;

-- 7. HIGHEST REVENUE MONTH

SELECT
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS Sales_Month,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM cleaned_online_retail
GROUP BY Sales_Month
ORDER BY Total_Revenue DESC
LIMIT 1;

-- 8. LOWEST REVENUE MONTH

SELECT
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS Sales_Month,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM cleaned_online_retail
GROUP BY Sales_Month
ORDER BY Total_Revenue ASC
LIMIT 1;

-- 9. REVENUE DIFFERENCE

SELECT
    ROUND(MAX(Monthly_Revenue) - MIN(Monthly_Revenue), 2)
    AS Revenue_Difference
FROM (
    SELECT
        DATE_FORMAT(InvoiceDate, '%Y-%m') AS Sales_Month,
        SUM(Revenue) AS Monthly_Revenue
    FROM cleaned_online_retail
    GROUP BY Sales_Month
) AS Monthly_Sales;

-- 10. MISSING CUSTOMER ID ANALYSIS

SELECT
    COUNT(*) AS Missing_CustomerIDs
FROM cleaned_online_retail
WHERE CustomerID IS NULL;

-- 11. DUPLICATE RECORD CHECK

SELECT COUNT(*) AS Duplicate_Records
FROM (
    SELECT InvoiceNo, StockCode, Description, Quantity,
           InvoiceDate, UnitPrice, CustomerID, Country, Revenue
    FROM cleaned_online_retail
    GROUP BY InvoiceNo, StockCode, Description, Quantity,
             InvoiceDate, UnitPrice, CustomerID, Country, Revenue
    HAVING COUNT(*) > 1
) AS duplicates;

-- 12. NEGATIVE QUANTITY ANALYSIS

SELECT
    COUNT(*) AS Negative_Quantity_Records
FROM cleaned_online_retail
WHERE Quantity < 0;

-- 13. CANCELLED INVOICE ANALYSIS

SELECT
    COUNT(*) AS Cancelled_Invoices
FROM cleaned_online_retail
WHERE InvoiceNo LIKE 'C%';

-- 14. NEGATIVE REVENUE ANALYSIS

SELECT
    COUNT(*) AS Negative_Revenue_Records,
    ROUND(SUM(Revenue), 2) AS Negative_Revenue_Value
FROM cleaned_online_retail
WHERE Revenue < 0;

-- 15. POSITIVE SALES REVENUE

SELECT
    ROUND(SUM(Revenue), 2) AS Positive_Sales_Revenue
FROM cleaned_online_retail
WHERE Revenue > 0;

-- 16. BAD DEBT ADJUSTMENTS

SELECT
    COUNT(*) AS Bad_Debt_Records,
    ROUND(SUM(Revenue), 2) AS Bad_Debt_Value
FROM cleaned_online_retail
WHERE Description = 'Adjust bad debt';

-- 17. TOTAL RETURNS VALUE

SELECT
    ROUND(SUM(Revenue), 2) AS Total_Returns_Value
FROM cleaned_online_retail
WHERE Revenue < 0;

-- 18. AVERAGE ORDER VALUE

SELECT
    ROUND(
        SUM(Revenue) / COUNT(DISTINCT InvoiceNo), 2
    ) AS Average_Order_Value
FROM cleaned_online_retail
WHERE InvoiceNo NOT LIKE 'C%';

-- 19. TOTAL NON-CANCELLED ORDERS

SELECT
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM cleaned_online_retail
WHERE InvoiceNo NOT LIKE 'C%';