-- ===========================================
-- Superstore DB Mini SQL Project
-- File: 05_reports_and_analytics.sql
-- Purpose: Business reporting queries built on star schema
-- Demonstrates aggregation, window functions, and subqueries
-- ===========================================

USE Superstore_db;

-- ===========================================
-- Yearly Sales
-- ===========================================
SELECT od.Year, SUM(Sales) AS Total_Sales
FROM Fact_Orders fo
JOIN Dim_Date od ON fo.Order_Date_Key = od.Date_Key
GROUP BY od.Year ORDER BY od.Year ASC;

-- ===========================================
-- Sales by Region and Category
-- ===========================================
SELECT l.Region,

SUM(CASE WHEN p.Category = 'Furniture' THEN fo.Sales ELSE 0 END) AS Furniture,
SUM(CASE WHEN p.Category = 'Office Supplies' THEN fo.Sales ELSE 0 END) AS Office_Supplies,
SUM(CASE WHEN p.Category = 'Technology' THEN fo.Sales ELSE 0 END) AS Technology,

SUM(fo.Sales) AS Total_Sales

FROM Fact_Orders fo
JOIN Dim_Location l ON fo.Location_Key = l.Location_Key
JOIN Dim_Products p ON fo.Product_Key = p.Product_Key

GROUP BY l.Region
ORDER BY Total_Sales DESC;

-- ===========================================
-- Top 10 Products
-- ===========================================
WITH	ps AS (SELECT	p.Product_Name, SUM(fo.Sales) AS Total_Sales
				FROM	Fact_orders fo
				INNER JOIN Dim_Products p ON fo.Product_Key = p.Product_Key
				GROUP BY p.Product_Name),

		pr AS (SELECT	Product_Name, Total_Sales,
						DENSE_RANK() OVER(ORDER BY Total_Sales DESC) AS Product_Rank
				FROM	ps)

SELECT	Product_Rank, Product_Name, Total_Sales
FROM	pr
WHERE	product_rank BETWEEN 1 AND 10;

-- ===========================================
-- Running Total by Date
-- ===========================================
SELECT 
    d.Full_Date,
    SUM(fo.Sales) AS Daily_Sales,
    SUM(SUM(fo.Sales)) OVER ( 
        ORDER BY d.Full_Date
    ) AS Running_Total
FROM Fact_Orders fo
JOIN Dim_Date d 
    ON fo.Order_Date_Key = d.Date_Key
GROUP BY d.Full_Date
ORDER BY d.Full_Date;

-- ===========================================
-- Customer Above Average
-- ===========================================
SELECT c.Customer_Name, SUM(fo.Sales) AS Total_Sales
FROM Fact_Orders fo
JOIN Dim_Customers c 
    ON fo.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Name
HAVING SUM(fo.Sales) > (
    SELECT AVG(Customer_Total)
    FROM (
        SELECT SUM(Sales) AS Customer_Total
        FROM Fact_Orders
        GROUP BY Customer_ID
    ) t
);

-- ===========================================
-- Year-over-Year Growth
-- ===========================================
SELECT p.Product_Name, d.Year, SUM(fo.Sales) AS Total_Sales,

LAG(SUM(fo.Sales)) OVER( 
	PARTITION BY p.Product_Name
    ORDER BY d.Year
) AS Previous_Year_Sales,

SUM(fo.Sales)
-
LAG(SUM(fo.Sales)) OVER(
	PARTITION BY p.Product_Name
	ORDER BY d.Year
) AS YoY_Growth

FROM Fact_Orders fo
JOIN Dim_Products p ON fo.Product_Key = p.Product_Key
JOIN Dim_Date d ON fo.Order_Date_Key = d.Date_Key
GROUP BY p.Product_Name, d.Year 
ORDER BY p.Product_Name, d.Year;
