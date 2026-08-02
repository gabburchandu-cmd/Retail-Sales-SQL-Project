/*========================================================
Retail Sales SQL Project
Database : retail sales
Table    : dbo.Retail_Sales
========================================================*/

USE [retail sales];
GO

-- Query 1: Display all records
SELECT * FROM dbo.Retail_Sales;
GO

-- Query 2: Display top 10 records
SELECT TOP 10 * FROM dbo.Retail_Sales;
GO

-- Query 3: Count total rows
SELECT COUNT(*) AS Total_Rows FROM dbo.Retail_Sales;
GO

-- Query 4: Calculate total sales
SELECT SUM(Sales) AS Total_Sales FROM dbo.Retail_Sales;
GO

-- Query 5: Total sales by category
SELECT Category, SUM(Sales) AS Total_Sales
FROM dbo.Retail_Sales
GROUP BY Category
ORDER BY Total_Sales DESC;
GO

-- Query 6: Total profit by category
SELECT Category, SUM(Profit) AS Total_Profit
FROM dbo.Retail_Sales
GROUP BY Category
ORDER BY Total_Profit DESC;
GO

-- Query 7: Top 10 customers by sales
SELECT TOP 10 Customer_Name, SUM(Sales) AS Total_Sales
FROM dbo.Retail_Sales
GROUP BY Customer_Name
ORDER BY Total_Sales DESC;
GO

-- Query 8: Sales by gender
SELECT Gender, SUM(Sales) AS Total_Sales
FROM dbo.Retail_Sales
GROUP BY Gender;
GO

-- Query 9: Average customer age
SELECT AVG(Age) AS Average_Age
FROM dbo.Retail_Sales;
GO

-- Query 10: Total orders by city
SELECT City, COUNT(Order_ID) AS Total_Orders
FROM dbo.Retail_Sales
GROUP BY City
ORDER BY Total_Orders DESC;
GO

-- Query 11: Orders with sales greater than 1000
SELECT *
FROM dbo.Retail_Sales
WHERE Sales > 1000;
GO

-- Query 12: Customers older than 30
SELECT Customer_Name, Age, Sales
FROM dbo.Retail_Sales
WHERE Age > 30;
GO

-- Query 13: Monthly sales trend
SELECT MONTH(Order_Date) AS Sales_Month,
       SUM(Sales) AS Total_Sales
FROM dbo.Retail_Sales
GROUP BY MONTH(Order_Date)
ORDER BY Sales_Month;
GO

-- Query 14: Classify orders using CASE
SELECT Order_ID,
       Sales,
       CASE
            WHEN Sales >= 1000 THEN 'High Sales'
            WHEN Sales >= 500 THEN 'Medium Sales'
            ELSE 'Low Sales'
       END AS Sales_Category
FROM dbo.Retail_Sales;
GO

-- Query 15: Rank customers by total sales
SELECT Customer_Name,
       SUM(Sales) AS Total_Sales,
       RANK() OVER (ORDER BY SUM(Sales) DESC) AS Sales_Rank
FROM dbo.Retail_Sales
GROUP BY Customer_Name;
GO

-- Query 16: Assign row numbers
SELECT Order_ID,
       Customer_Name,
       Sales,
       ROW_NUMBER() OVER (ORDER BY Sales DESC) AS Row_Num
FROM dbo.Retail_Sales;
GO
