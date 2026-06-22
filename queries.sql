-- ============================================================
-- Consumer360: Retail Analytics - Customer Segmentation &
-- Lifetime Value Engine
------------------------

## -- Author: Sandra Achu Jacob

-- Objective:
-- Build an end-to-end customer analytics pipeline to identify
-- high-value customers, churn risks, retention patterns,
-- product affinities, and customer lifetime value.
---------------------------------------------------

-- Technology Stack:
-- Excel → MySQL → Python → Power BI
------------------------------------

-- SQL Responsibilities:
-- 1. Data Validation & Cleaning
-- 2. Data Type Standardization
-- 3. Star Schema Design
-- 4. Revenue Engineering
-- 5. Single Customer View Creation
-- 6. Data Preparation for RFM Analytics
-- ============================================================

-- ============================================================
-- STEP 1: DATABASE SETUP
-- Create and activate project database
-- ============================================================

CREATE DATABASE consumer360;

USE consumer360;

-- ============================================================
-- STEP 2: DATA EXPLORATION
-- Verify imported datasets
-- ============================================================

SHOW TABLES;

SELECT * FROM customers;

SELECT * FROM orders;

SELECT * FROM products;

-- ============================================================
-- STEP 3: DATA VALIDATION & CLEANING
-- Fix imported column names and validate data quality
-- ============================================================

-- Remove BOM issue from Customer_ID column

ALTER TABLE customers
CHANGE COLUMN `ï»¿Customer_ID`
Customer_ID VARCHAR(20);

-- Remove BOM issue from Order_ID column

ALTER TABLE orders
CHANGE COLUMN `ï»¿Order_ID`
Order_ID INT;

-- Remove BOM issue from Product_ID column

ALTER TABLE products
CHANGE COLUMN `ï»¿Product_ID`
Product_ID INT;

-- ============================================================
-- STEP 4: DUPLICATE VALIDATION
-- Ensure unique identifiers behave as expected
-- ============================================================

-- Check duplicate customers

SELECT Customer_ID, COUNT(*)
FROM customers
GROUP BY Customer_ID
HAVING COUNT(*) > 1;

-- Check duplicate products

SELECT Product_ID, COUNT(*)
FROM products
GROUP BY Product_ID
HAVING COUNT(*) > 1;

-- Check duplicate orders

SELECT Order_ID, COUNT(*)
FROM orders
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- ============================================================
-- STEP 5: NULL VALUE VALIDATION
-- Validate critical identifiers
-- ============================================================

SELECT *
FROM customers
WHERE Customer_ID IS NULL;

SELECT *
FROM orders
WHERE Order_ID IS NULL;

SELECT *
FROM products
WHERE Product_ID IS NULL;

-- ============================================================
-- STEP 6: NEGATIVE VALUE VALIDATION
-- Detect potential returns/cancellations
-- ============================================================

SELECT *
FROM orders
WHERE Quantity < 0;

-- ============================================================
-- STEP 7: DATA TYPE STANDARDIZATION
-- Convert monetary and date fields into analytical formats
-- ============================================================

ALTER TABLE products
MODIFY COLUMN `Price (INR)` DECIMAL(10,2);

SET SQL_SAFE_UPDATES = 0;

UPDATE orders
SET Order_Date =
STR_TO_DATE(Order_Date,'%d-%m-%Y');

ALTER TABLE orders
MODIFY COLUMN Order_Date DATE;

UPDATE orders
SET Delivery_Date =
STR_TO_DATE(Delivery_Date,'%d-%m-%Y');

ALTER TABLE orders
MODIFY COLUMN Delivery_Date DATE;

SET SQL_SAFE_UPDATES = 1;

-- Standardize column name

ALTER TABLE products
CHANGE `Price (INR)`
Price DECIMAL(10,2);

-- ============================================================
-- STEP 8: STAR SCHEMA DESIGN
-----------------------------

-- Fact Table:
-- Fact_Sales
-------------

-- Dimension Tables:
-- Dim_Customer
-- Dim_Product
-- ============================================================

-- Create Customer Dimension

CREATE TABLE dim_customer AS
SELECT DISTINCT
Customer_ID,
Name,
City,
Contact_Number,
Email,
Gender,
Address
FROM customers;

-- Create Product Dimension

CREATE TABLE dim_product AS
SELECT DISTINCT
Product_ID,
Product_Name,
Category,
Price,
Occasion
FROM products;

-- Create Sales Fact Table

CREATE TABLE fact_sales AS
SELECT
Order_ID,
Customer_ID,
Product_ID,
Quantity,
Order_Date,
Order_Time,
Delivery_Date,
Delivery_Time,
Location,
Occasion
FROM orders;

-- Verify Star Schema tables

SELECT * FROM dim_customer LIMIT 10;

SELECT * FROM dim_product LIMIT 10;

SELECT * FROM fact_sales LIMIT 10;

-- ============================================================
-- STEP 9: REVENUE ENGINEERING
-- Calculate transaction revenue
-- Revenue = Quantity × Price
-- ============================================================

SELECT
f.Order_ID,
f.Customer_ID,
f.Product_ID,
f.Quantity,
p.Product_Name,
p.Price,
(f.Quantity * p.Price) AS Revenue
FROM fact_sales f
JOIN dim_product p
ON f.Product_ID = p.Product_ID;

-- ============================================================
-- STEP 10: UNIFIED TRANSACTION DATASET
-- Create analytical dataset by joining Fact and Dimensions
-- ============================================================

SELECT
f.Order_ID,
f.Customer_ID,
c.Name,
c.City,
p.Product_Name,
p.Category,
f.Quantity,
p.Price,
(f.Quantity * p.Price) AS Revenue,
f.Order_Date,
f.Location,
f.Occasion
FROM fact_sales f
JOIN dim_customer c
ON f.Customer_ID = c.Customer_ID
JOIN dim_product p
ON f.Product_ID = p.Product_ID;

-- ============================================================
-- STEP 11: SINGLE CUSTOMER VIEW
--------------------------------

-- Purpose:
-- Aggregate transaction-level data into customer-level
-- behavioral metrics for RFM analysis.
---------------------------------------

-- Metrics:
-- Last Purchase
-- Frequency
-- Monetary Value
-- Total Quantity Purchased
-- Average Order Value
-- ============================================================

CREATE VIEW single_customer_view AS
SELECT
f.Customer_ID,
MAX(f.Order_Date) AS Last_Purchase,
COUNT(DISTINCT f.Order_ID) AS Frequency,
SUM(f.Quantity * p.Price) AS Monetary,
SUM(f.Quantity) AS Total_Quantity,
AVG(f.Quantity * p.Price) AS Avg_Order_Value
FROM fact_sales f
JOIN dim_product p
ON f.Product_ID = p.Product_ID
GROUP BY f.Customer_ID;

-- ============================================================
-- STEP 12: FINAL SQL OUTPUT
-- Dataset exported to Python for:
-- 1. RFM Segmentation
-- 2. Cohort Analysis
-- 3. Customer Lifetime Value (CLV)
-- 4. Market Basket Analysis
-- ============================================================

SELECT * FROM single_customer_view;
