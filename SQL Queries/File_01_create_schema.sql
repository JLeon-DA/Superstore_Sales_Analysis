-- ===========================================
-- Superstore DB Mini SQL Project
-- File: 01_create_schema.sql
-- Purpose: Create database and all tables
-- ===========================================

-- Create Database
DROP DATABASE IF EXISTS Superstore_db;
CREATE DATABASE Superstore_db;
USE Superstore_db;

-- ===========================================
-- Dimension Tables
-- ===========================================

CREATE TABLE Dim_Customers(
	Customer_ID VARCHAR(50) PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    Segment VARCHAR(50) NOT NULL
);

CREATE TABLE Dim_Products(
	Product_Key INT AUTO_INCREMENT PRIMARY KEY,
    Product_ID VARCHAR(50) NOT NULL,
    Product_Name VARCHAR(300) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Sub_Category VARCHAR(50) NOT NULL
);

CREATE TABLE Dim_Location (
	Location_Key INT AUTO_INCREMENT PRIMARY KEY,
    Country VARCHAR(50) NOT NULL,
    City VARCHAR(100) NOT NULL,
    State VARCHAR(100) NOT NULL,
    Postal_Code VARCHAR(20) NOT NULL,
    Region VARCHAR(20) NOT NULL
);

CREATE TABLE Dim_Date (
	Date_Key INT PRIMARY KEY,
    Full_Date DATE NOT NULL,
    Year INT NOT NULL,
    Quarter INT NOT NULL,
    Month INT NOT NULL,
    Month_Name VARCHAR(20) NOT NULL,
    Day_of_Month INT NOT NULL,
    Day_Name VARCHAR(20) NOT NULL,
    Is_Weekend CHAR(1) NOT NULL
);

CREATE TABLE Dim_Ship_Mode (
	Ship_Key INT AUTO_INCREMENT PRIMARY KEY,
    Ship_Mode VARCHAR (50) NOT NULL
);

-- ===========================================
-- Fact Table
-- ===========================================

CREATE TABLE Fact_Orders (
	Order_Key INT AUTO_INCREMENT PRIMARY KEY,
    Order_ID VARCHAR(50) NOT NULL,

    Customer_ID VARCHAR(50) NOT NULL,
    Product_Key INT NOT NULL,
    Location_Key INT NOT NULL,
    Ship_Key INT NOT NULL,
    Order_Date_Key INT NOT NULL,
    Ship_Date_Key INT NOT NULL,

	Sales DECIMAL(12,4) NOT NULL,
    
    FOREIGN KEY (Customer_ID) REFERENCES Dim_Customers(Customer_ID),
    FOREIGN KEY (Product_Key) REFERENCES Dim_Products(Product_Key),
    FOREIGN KEY (Location_Key) REFERENCES Dim_Location(Location_Key),
    FOREIGN KEY (Ship_Key) REFERENCES Dim_Ship_Mode(Ship_Key),
    FOREIGN KEY (Order_Date_Key) REFERENCES Dim_Date(Date_Key),
    FOREIGN KEY (Ship_Date_Key) REFERENCES Dim_Date(Date_Key)
);

-- ===========================================
-- Indexes
-- ===========================================

CREATE INDEX idx_Fact_Customer ON Fact_Orders(Customer_ID);
CREATE INDEX idx_Fact_Product ON Fact_Orders(Product_Key);
CREATE INDEX idx_Fact_Location ON Fact_Orders(Location_Key);
CREATE INDEX idx_Fact_Ship_Mode ON Fact_Orders(Ship_Key);
CREATE INDEX idx_Fact_Order_Date ON Fact_Orders(Order_Date_Key);
CREATE INDEX idx_Fact_Ship_Date ON Fact_Orders(Ship_Date_Key);

