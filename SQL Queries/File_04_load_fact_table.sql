-- ===========================================
-- Superstore DB Mini SQL Project
-- File: 04_load_fact_table.sql
-- Purpose: Load Fact_Orders Table
-- ===========================================

USE Superstore_db;

-- ===========================================
-- Load Fact_Orders Table
-- ===========================================

INSERT INTO Fact_Orders (
	Order_ID,
    Customer_ID,
    Product_Key,
    Location_Key,
    Ship_Key,
    Order_Date_Key,
    Ship_Date_Key,
	Sales
)
SELECT 
	s.Order_ID,
    s.Customer_ID,
    p.Product_Key,
    l.Location_Key,
    sm.Ship_Key,
    od.Date_Key AS Order_Date_Key,
    sd.Date_Key AS Ship_Date_Key,
    s.Sales    
FROM Staging_Superstore s

-- Product Lookup
JOIN Dim_Products p
	ON s.Product_ID = p.Product_ID
    AND s.Product_Name = p.Product_Name
 
 -- Location Lookup
JOIN Dim_Location l 
	ON s.Country = l.Country
    AND s.City = l.City
    AND s.State = l.State
    AND s.Postal_Code = l.Postal_Code
    AND s.Region = l.Region
    
-- Ship Mode Lookup
JOIN Dim_Ship_Mode sm
	ON s.Ship_Mode = sm.Ship_Mode
    
-- Order Date Lookup
JOIN Dim_Date od
	ON s.Order_Date_Clean = od.Full_Date

-- Ship Date Lookup
JOIN Dim_Date sd
	ON s.Ship_Date_Clean = sd.Full_Date;
    
-- ===========================================
-- Validation Checks
-- ===========================================

SELECT COUNT(*) AS Staging_Count
FROM Staging_Superstore;

SELECT COUNT(*) AS Fact_Count
FROM Fact_Orders;

SELECT *
FROM Fact_Orders
WHERE Product_Key IS NULL
	OR Location_Key IS NULL
    OR Ship_Key IS NULL
    OR Order_Date_Key IS NULL
    OR Ship_Date_Key IS NULL;
    

