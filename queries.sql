-- =========================================
-- Consumer360 Retail Analytics Project
-- SQL Data Engineering Layer
-- =========================================

-- =========================================
-- 1. Create Database
-- =========================================

CREATE DATABASE consumer360;

USE consumer360;

-- =========================================
-- 2. Data Validation
-- =========================================

-- Check NULL values

SELECT *
FROM customers
WHERE Customer_ID IS NULL;

SELECT *
FROM orders
WHERE Order_ID IS NULL;

SELECT *
FROM products
WHERE Product_ID IS NULL;

-- Check duplicate orders

SELECT Order_ID, COUNT(*)
FROM orders
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- Check negative quantities

SELECT *
FROM orders
WHERE Quantity < 0;

-- =========================================
-- 3. Standardize Column Names
-- =========================================

ALTER TABLE products
CHANGE `Price (INR)` Price DECIMAL(10,2);

-- =========================================
-- 4. Revenue Calculation
-- =========================================

SELECT 
    o.Order_ID,
    o.Customer_ID,
    o.Product_ID,
    o.Quantity,
    p.Product_Name,
    p.Price,
    (o.Quantity * p.Price) AS Revenue
FROM orders o
JOIN products p
ON o.Product_ID = p.Product_ID;

-- =========================================
-- 5. Unified Transaction Dataset
-- =========================================

SELECT
    o.Order_ID,
    o.Customer_ID,
    p.Product_Name,
    p.Category,
    o.Quantity,
    p.Price,
    (o.Quantity * p.Price) AS Revenue,
    o.Order_Date,
    o.Location,
    o.Occasion
FROM orders o
JOIN products p
ON o.Product_ID = p.Product_ID;

-- =========================================
-- 6. Create Single Customer View
-- =========================================

CREATE VIEW single_customer_view AS
SELECT
    o.Customer_ID,
    MAX(o.Order_Date) AS Last_Purchase,
    COUNT(DISTINCT o.Order_ID) AS Frequency,
    SUM(o.Quantity * p.Price) AS Monetary,
    SUM(o.Quantity) AS Total_Quantity,
    AVG(o.Quantity * p.Price) AS Avg_Order_Value
FROM orders o
JOIN products p
ON o.Product_ID = p.Product_ID
GROUP BY o.Customer_ID;

-- =========================================
-- 7. View Final Output
-- =========================================

SELECT * FROM single_customer_view;
