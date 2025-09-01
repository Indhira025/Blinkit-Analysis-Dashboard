create database blinkit_analyst_db

select * from blinkit_grocery

# KPI 
# Total Sales
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM blinkit_grocery

# Average Sales
SELECT ROUND(AVG(Sales),2) AS Avg_Sales
FROM blinkit_grocery

# Number of Items
SELECT COUNT(Item_Type) AS No_Of_Items
FROM blinkit_grocery

# Average Rating
SELECT ROUND(AVG(Rating),2) AS Avg_Rating
FROM blinkit_grocery

# BAR CHART
# Sales by Item Type
SELECT Item_Type, ROUND(SUM(Sales),2) AS Total_Sales
FROM blinkit_grocery
GROUP BY Item_Type
ORDER BY Total_Sales DESC

# DONUT CHART
# Sales by Fat Content
SELECT Item_Fat_Content, ROUND(SUM(Sales),2) AS Total_Sales
FROM blinkit_grocery
GROUP BY Item_Fat_Content

# DONUT CHART
# Sales by Outlet Size
SELECT Outlet_Size, ROUND(SUM(Sales),2) AS Total_Sales
FROM blinkit_grocery
GROUP BY Outlet_Size

# CLUSTER BAR CHART
# Sales by Outlet Location Type
SELECT Outlet_Location_Type, ROUND(SUM(Sales),2) AS Total_Sales
FROM blinkit_grocery
GROUP BY Outlet_Location_Type

# MATRIX
# Sales by Outlet Type
SELECT Outlet_Type,
       ROUND(SUM(Sales),2) AS Total_Sales,
       COUNT(Item_Type) AS No_Of_Items,
       ROUND(AVG(Sales),2) AS Avg_Sales,
       ROUND(AVG(Rating),2) AS Avg_Rating,
       ROUND(AVG(Item_Visibility),2) AS Avg_Visibility
FROM blinkit_grocery
GROUP BY Outlet_Type











