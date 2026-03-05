-- ===========================================
-- Superstore DB Mini SQL Project
-- File: 02_load_staging.sql
-- Purpose: Load raw CSV into staging table
-- ===========================================

USE Superstore_db;

-- ===========================================
-- Create Staging Table
-- ===========================================

DROP TABLE IF EXISTS Staging_Superstore;
CREATE TABLE Staging_Superstore (
	Row_ID INT,
    Order_ID VARCHAR(70),
    Order_Date VARCHAR(20),
    Ship_Date VARCHAR(20),
    Ship_Mode VARCHAR(50),
    Customer_ID VARCHAR(50),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(50),
    State VARCHAR(50),
    Postal_Code VARCHAR(20),
    Region VARCHAR(50),
    Product_ID VARCHAR(50),
    Product_Name VARCHAR(300),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Sales DECIMAL(12,4),
    
    -- Cleaned columns
    Order_Date_Clean DATE,
    Ship_Date_Clean DATE
);

-- ===========================================
-- CSV Import Notes
-- ===========================================

-- CSV encoding was cleaned using terminal command:
-- iconv -c -f UTF-8 -t UTF-8 input_file.csv > cleaned_file.csv

-- cleaned_file.csv was imported using MySQL Workbench Import Wizard

-- ===========================================
-- Verify Import
-- ===========================================

SELECT COUNT(*) AS Total_Rows
FROM Staging_Superstore;

-- ===========================================
-- Clean Date Columns
-- ===========================================

UPDATE Staging_Superstore
SET
    Order_Date_Clean = STR_TO_DATE(Order_Date, '%d/%m/%Y'),
    Ship_Date_Clean = STR_TO_DATE(Ship_Date, '%d/%m/%Y');

-- ===========================================
-- Verify Cleaned Dates
-- ===========================================

SELECT 
	Order_Date, 
    Order_Date_Clean,
    Ship_Date,
    Ship_Date_Clean
FROM Staging_Superstore
LIMIT 10;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(Order_Date_Clean) AS Clean_Order_Dates,
    COUNT(Ship_Date_Clean) AS Clean_Ship_Dates
FROM Staging_Superstore;

