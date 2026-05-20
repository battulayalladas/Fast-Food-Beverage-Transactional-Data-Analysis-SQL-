create database food;

select * from FoodData;


--Total Revenue
select sum(Revenue) As Total_Revenue from FoodData;



--Total Orders
SELECT COUNT(Order_ID) AS Total_Orders
FROM FoodData;



--Average Order Value
SELECT AVG(Revenue) AS Avg_Order_Value
FROM FoodData;


--Top Selling Products
SELECT Product, SUM(Revenue) AS Total_Sales
FROM FoodData
GROUP BY Product
ORDER BY Total_Sales DESC;



--Sales by Category
SELECT Category, SUM(Revenue) AS Revenue
FROM FoodData
GROUP BY Category
ORDER BY Revenue DESC;


-- Sales by City
SELECT City, SUM(Revenue) AS Revenue
FROM FoodData
GROUP BY City
ORDER BY Revenue DESC;


--Payment Mode Analysis
SELECT Payment_Mode, COUNT(*) AS Orders
FROM FoodData
GROUP BY Payment_Mode;



--Monthly Sales Trend
SELECT 
    MONTH(Order_Date) AS Month,
    SUM(Revenue) AS Revenue
FROM FoodData
GROUP BY Month
ORDER BY Month;



--Average Rating per Product
SELECT Product, AVG(Rating) AS Avg_Rating
FROM FoodData
GROUP BY Product
ORDER BY Avg_Rating DESC;




--Top 3 Products
SELECT *
FROM (
    SELECT Product, Category, SUM(Revenue) AS Sales,
    DENSE_RANK() OVER (ORDER BY SUM(Revenue) DESC) AS rnk
    FROM FoodData
    GROUP BY Product, Category
) t
WHERE rnk <= 3;


