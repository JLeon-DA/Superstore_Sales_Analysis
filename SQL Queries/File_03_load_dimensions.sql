-- ===========================================
-- Superstore DB Mini SQL Project
-- File: 03_load_dimensions.sql
-- Purpose: Populate all dimension tables from staging
-- ===========================================

USE Superstore_db;

-- ===========================================
-- Load Dim_Customers
-- ===========================================

INSERT INTO Dim_Customers(
	Customer_ID,
    Customer_Name,
    Segment
)
SELECT DISTINCT
	Customer_ID,
    Customer_Name,
    Segment
FROM Staging_Superstore;

-- Verify
SELECT COUNT(*) AS Total_Customers
FROM Dim_Customers;

-- ===========================================
-- Load Dim_Products
-- ===========================================

INSERT INTO Dim_Products(
	Product_ID,
	Product_Name,
    Category,
    Sub_Category
)
SELECT DISTINCT
	Product_ID,
	Product_Name,
    Category,
    Sub_Category
FROM Staging_Superstore;

-- Verify
SELECT COUNT(*) AS Total_Products
FROM Dim_Products;

-- ===========================================
-- Load Dim_Location
-- ===========================================

INSERT INTO Dim_Location(
	Country,
    City,
    State,
    Postal_Code,
    Region
)
SELECT DISTINCT
	Country,
    City,
    State,
    Postal_Code,
    Region
FROM Staging_Superstore;

-- Verify
SELECT COUNT(*) AS Total_Locations
FROM Dim_Location;

-- ===========================================
-- Load Dim_Ship_Mode
-- ===========================================

INSERT INTO Dim_Ship_Mode (
	Ship_Mode
)
SELECT DISTINCT 
	Ship_Mode
FROM Staging_Superstore;

-- Verify
SELECT COUNT(*) AS Total_Ship_Modes
FROM Dim_Ship_Mode;

-- ===========================================
-- Load Dim_Date from Order_Date_Clean
-- ===========================================

INSERT INTO Dim_Date (
	Date_Key,
    Full_Date,
    Year,
	Quarter,
    Month,
    Month_Name,
    Day_of_Month,
    Day_Name,
    Is_Weekend
)
SELECT DISTINCT
	DATE_FORMAT(Order_Date_Clean, '%Y%m%d'),
    Order_Date_Clean,
    YEAR(Order_Date_Clean),
    QUARTER(Order_Date_Clean),
    MONTH(Order_Date_Clean),
    MONTHNAME(Order_Date_Clean),
    DAY(Order_Date_Clean),
    DAYNAME(Order_Date_Clean),
    CASE
        WHEN DAYOFWEEK(Order_Date_Clean) IN (1,7) THEN 'Y'
        ELSE 'N'
    END
FROM Staging_Superstore;

-- ===========================================
-- Load Dim_Date from Ship_Date_Clean
-- ===========================================

INSERT IGNORE INTO Dim_Date (
	Date_Key,
    Full_Date,
    Year,
	Quarter,
    Month,
    Month_Name,
    Day_of_Month,
    Day_Name,
    Is_Weekend
)
SELECT DISTINCT
	DATE_FORMAT(Ship_Date_Clean, '%Y%m%d'),
    Ship_Date_Clean,
    YEAR(Ship_Date_Clean),
    QUARTER(Ship_Date_Clean),
    MONTH(Ship_Date_Clean),
    MONTHNAME(Ship_Date_Clean),
    DAY(Ship_Date_Clean),
    DAYNAME(Ship_Date_Clean),
    CASE
        WHEN DAYOFWEEK(Ship_Date_Clean) IN (1,7) THEN 'Y'
        ELSE 'N'
    END
FROM Staging_Superstore;

-- Verify
SELECT COUNT(*) FROM Dim_Date;

SELECT MIN(Full_Date), MAX(Full_Date)
FROM Dim_Date;

