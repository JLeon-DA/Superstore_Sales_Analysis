# Superstore_Sales_Analysis
Analyzing retail sales data using SQL and Power BI to generate actionable business insights.

# Dashboard Preview
![Superstore Dashboard](dashboard/Superstore_Dashboard_Preview.png)

# Project Overview
This project analyzes sales data using SQL for data analysis and Power BI for visualization. The goal is to identify sales trends, top-performing products, and customer purchasing patterns through exploratory analysis and interactive dashboards.

This project demonstrates skills in SQL querying, data modeling, and business intelligence reporting.

# Tools Used
- SQL - Data analysis and querying
- Power BI - Interactive dashboard and visualization
- GitHub - Project documentation and version control

# Data Model
The dataset is structured using a Star Schema, consisting of a central Orders Fact Table connected to dimension tables such as:
- Dim_Customers
- Dim_Products
- Dim_Location
- Dim_Date
- Dim_Ship_Mode

This structure supports efficient analytics and reporting.

# SQL Analysis
The following analytical queries were performed:

- Yearly Sales - total revenue by year
- Sales by Region and Product Category - aggregates sales by geographic region and product category to identify high-performing markets and product groups
- Top 10 Products by Revenue - identifies the top products contributing the highest revenue
- Running Total by Date - calculates cumulative sales over time to visualize revenue growth
- Customers Above Average - finds customers whose total purcases exceed the average customer sales
- Year-over-Year Growth - measures annual sales growth to elevate business performance across years

# Power BI Dashboard
**KPI Cards**
- Total Sales
- Total Units Sold
- Customer Count

**Slicers**
- Region > State > City
- Category > Subcategory
- Customer Segment

**Visualization**
- Line Charts: Total Sales by Year, Top 5 Products by Revenue
- Donut Chart: Sales Distribution by Region
- Bar Charts: Total Sales by Category, Total Sales by Segment
- Treemap: Top 10 Customers by Revenue

# Key Insights
- **Yearly Trends:**
Sales dipped slightly from 2015 to 2016 by 20K but recovered strongly in 2017 (+140K) and 2018 (+120K), showing the company's resilience and growth potential.

- **Regional Performance:**
The **West Region** generates the most sales, followed by East,Central, and South.  
*Business action:* Consider strengthening marketing campaigns or promotions in lower perfoming regions like South to expand market share, depending on strategic goals.

- **Sales by Category:**
**Tech** products drive the highest revenue, followed by Furniture and Office Supplies.  
  *Business action:* Prioritize inventory management and promotional focus on Tech to maximize revenue.

- **Sales by Segment:**
The **Consumer Segment** generates the largest revenue (1.15M), with Corporate and Home Office combined slightly lower (1.11M).  
*Business action:* Tailor marketing or sales strategies to maintain Consumer dominance while growing Corporate and Home Office Segments.

- **Top Customers by Revenue:**
The top 10 customers contribute ~**40% of total sales**, with the top customer generating 25K from 2015 to 2018.  
*Business action:* Consider loyalty programs or exclusive offers to retain and incentivize high-value customers.

- **Top 5 Products by Revenue:**
Among the Top 5 products, **Tech dominates**, followed by Office Supplies, and Furniture. Interestingly, the highest revenue product is not necessarily the most sold unit.  
*Business action:* Focus on promotions on high revenue products while monitoring units sold to balance inventory.






