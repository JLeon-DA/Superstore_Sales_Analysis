# Superstore_Sales_Analysis

## Overview
This project analyzes retail sales data to uncover trends, identify high-performing products, and support data-driven business decisions.

Using SQL for data exploration and Power BI for visualization, this project simulates a real-world business intelligence workflow, from raw data to actionable insights.

## Dashboard Preview
![Superstore Dashboard](Dashboard/Superstore_Dashboard_Preview.png)

## Business Objective
The goal of this analysis is to answer key business questions:
- Which products and categories drive the most revenue?
- Which regions and customer segements perform best?
- How has sales performance changed overtime?
- Who are the most valuable customers?

These insights can support decisions in marketing, inventory management, and customer retention.

# Tools Used
- SQL - Data extraction, transformation and analysis
- Power BI - Dashboard creation and data visualization
- GitHub - Project documentation and version control

# Data Model
The dataset is structured using a Star Schema, consisting of a central Orders Fact Table connected to dimension tables such as:
- Dim_Customers
- Dim_Products
- Dim_Location
- Dim_Date
- Dim_Ship_Mode

This structure supports efficient analytics and reporting.

## SQL Analysis
SQL was used to perform business-focused analysis on the dataset, including:

- Sales trends over time (yearly aggregation)
- Regional and category performances (conditional aggregation)
- Top-performing products (CTEs and window functions)
- Customer segmentation (above-average spend analysis)
- Revenue growth patterns (running totals and year-over-year analysis using window functions)

## Power BI Dashboard Features

### KPI Cards
- Total Sales
- Total Units Sold
- Customer Count

### Filters (Slicers)
- Region > State > City
- Category > Subcategory
- Customer Segment

### Visualizations
- Line Charts: Sales trends over time, top performing products
- Donut Chart: Sales distribution by region
- Bar Charts: Total sales by category, total sales by segment
- Treemap: Top customers by revenue

## Key Insights

### Yearly Trends
Sales dipped slightly from 2015 to 2016 by 20K but recovered strongly in 2017 (+140K) and 2018 (+120K), showing the company's resilience and growth potential.

### Regional Performance
The **West Region** generates the most sales, followed by East,Central, and South.  
*Business action:* Consider strengthening marketing campaigns or promotions in lower perfoming regions like South to expand market share, depending on strategic goals.

### Sales by Category
**Tech** products drive the highest revenue, followed by Furniture and Office Supplies.  
  *Business action:* Prioritize inventory management and promotional focus on Tech to maximize revenue.

### Sales by Segment
The **Consumer Segment** generates the largest revenue (1.15M), with Corporate and Home Office combined slightly lower (1.11M).  
*Business action:* Tailor marketing or sales strategies to maintain Consumer dominance while growing Corporate and Home Office Segments.

### Top Customers by Revenue
The top 10 customers contribute ~**40% of total sales**, with the top customer generating 25K from 2015 to 2018.  
*Business action:* Consider loyalty programs or exclusive offers to retain and incentivize high-value customers.

### Top 5 Products by Revenue
Among the Top 5 products, **Tech dominates**, followed by Office Supplies, and Furniture. Interestingly, the highest revenue product is not necessarily the most sold unit.  
*Business action:* Focus on promotions on high revenue products while monitoring units sold to balance inventory.






