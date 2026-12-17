CREATE DATABASE superstore;
USE superstore;

CREATE TABLE sales (
    Row_ID INT,
    Order_ID VARCHAR(30),
    Order_Date DATE,
    Ship_Date DATE,
    Ship_Mode VARCHAR(30),
    Customer_ID VARCHAR(20),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(30),
    Country_Region VARCHAR(50),
    City VARCHAR(60),
    State_Province VARCHAR(60),
    Postal_Code VARCHAR(10),
    Region VARCHAR(20),
    Product_ID VARCHAR(30),
    Category VARCHAR(30),
    Sub_Category VARCHAR(30),
    Product_Name VARCHAR(255),
    Sales DECIMAL(12,4),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(12,4),
    Returned VARCHAR(10),
    Regional_Manager VARCHAR(100)
);	

SELECT COUNT(*) FROM sales;

SELECT SUM(Sales), SUM(Profit) FROM sales;

-- Q1. Headline KPIs: total sales, profit, orders and average order value
SELECT ROUND(SUM(Sales)) AS total_sales,
       ROUND(SUM(Profit)) AS total_profit,
       ROUND(100 * SUM(Profit) / SUM(Sales), 1) AS margin_pct,
       COUNT(DISTINCT Order_ID) AS orders,
       ROUND(SUM(Sales) / COUNT(DISTINCT Order_ID), 2) AS avg_order_value
FROM sales;

-- Q2. Which category has the highest sales and the highest margin?
SELECT Category,
       ROUND(SUM(Sales)) AS sales,
       ROUND(SUM(Profit)) AS profit,
       ROUND(100 * SUM(Profit) / SUM(Sales), 1) AS margin_pct
FROM sales
GROUP BY Category
ORDER BY sales DESC;

-- Q3. Top 10 products by sales
SELECT Product_Name,
       ROUND(SUM(Sales)) AS sales,
       ROUND(SUM(Profit)) AS profit
FROM sales
GROUP BY Product_Name
ORDER BY sales DESC
LIMIT 10;

-- Q4. Which region has the lowest profit margin?
SELECT Region,
       ROUND(SUM(Sales)) AS sales,
       ROUND(SUM(Profit)) AS profit,
       ROUND(100 * SUM(Profit) / SUM(Sales), 1) AS margin_pct
FROM sales
GROUP BY Region
ORDER BY margin_pct;

-- Q5. Sales and profit by year
SELECT YEAR(Order_Date) AS year,
       ROUND(SUM(Sales)) AS sales,
       ROUND(SUM(Profit)) AS profit
FROM sales
GROUP BY YEAR(Order_Date)
ORDER BY year;

-- Q6. Which sub-categories make a loss, and how large is each loss?
SELECT Sub_Category,
       ROUND(SUM(Profit)) AS total_profit
FROM sales
GROUP BY Sub_Category
HAVING SUM(Profit) < 0
ORDER BY total_profit;

-- Q7. How does profit change with the size of the discount?
SELECT CASE WHEN Discount = 0 THEN '1) No discount'
            WHEN Discount <= 0.2 THEN '2) 1-20%'
            ELSE '3) Over 20%' END AS discount_band,
       COUNT(*) AS order_lines,
       ROUND(SUM(Profit)) AS total_profit,
       ROUND(AVG(Profit), 1) AS avg_profit_per_line
FROM sales
GROUP BY discount_band
ORDER BY discount_band;

-- Q8. Is Central's low margin explained by higher discounts?
SELECT Region,
       ROUND(100 * SUM(Profit) / SUM(Sales), 1) AS margin_pct,
       ROUND(AVG(Discount), 3) AS avg_discount,
       ROUND(100 * SUM(CASE WHEN Discount >= 0.3 THEN 1 ELSE 0 END) / COUNT(*), 1) AS heavy_discount_rows_pct
FROM sales
GROUP BY Region
ORDER BY margin_pct;

-- Q9. Top 10 customers by sales and their share of total sales
SELECT Customer_Name,
       ROUND(SUM(Sales)) AS sales,
       ROUND(100 * SUM(Sales) / (SELECT SUM(Sales) FROM sales), 2) AS share_pct
FROM sales
GROUP BY Customer_ID, Customer_Name
ORDER BY sales DESC
LIMIT 10;

-- Q10. Do returned orders look different from other orders?
SELECT Returned,
       COUNT(DISTINCT Order_ID) AS orders,
       ROUND(SUM(Sales)) AS sales,
       ROUND(SUM(Profit)) AS profit
FROM sales
GROUP BY Returned;

-- Q11. Monthly sales with percentage change from the previous month
WITH monthly AS (
    SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS month,
           SUM(Sales) AS sales
    FROM sales
    GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
)
SELECT month,
       ROUND(sales) AS sales,
       ROUND(100 * (sales - LAG(sales) OVER (ORDER BY month)) / LAG(sales) OVER (ORDER BY month), 1) AS mom_pct
FROM monthly
ORDER BY month;

-- Q12. Rank sub-categories by profit within each category
SELECT Category,
       Sub_Category,
       ROUND(SUM(Profit)) AS profit,
       RANK() OVER (PARTITION BY Category ORDER BY SUM(Profit) DESC) AS rank_in_category
FROM sales
GROUP BY Category, Sub_Category
ORDER BY Category, rank_in_category;

-- Q13. Top 3 products by profit in each region
WITH ranked AS (
    SELECT Region,
           Product_Name,
           SUM(Profit) AS profit,
           ROW_NUMBER() OVER (PARTITION BY Region ORDER BY SUM(Profit) DESC) AS rn
    FROM sales
    GROUP BY Region, Product_Name
)
SELECT Region, Product_Name, ROUND(profit) AS profit, rn
FROM ranked
WHERE rn <= 3
ORDER BY Region, rn;

-- Q14. Margin by regional manager
SELECT Regional_Manager,
       Region,
       ROUND(SUM(Sales)) AS sales,
       ROUND(SUM(Profit)) AS profit,
       ROUND(100 * SUM(Profit) / SUM(Sales), 1) AS margin_pct
FROM sales
GROUP BY Regional_Manager, Region
ORDER BY margin_pct DESC;

-- Q15. Tables and Bookcases: profit on lines with discount above 20% vs 20% or less
SELECT Sub_Category,
       CASE WHEN Discount > 0.2 THEN 'Over 20%' ELSE '20% or less' END AS discount_group,
       COUNT(*) AS order_lines,
       ROUND(AVG(Discount), 3) AS avg_discount,
       ROUND(SUM(Profit)) AS total_profit
FROM sales
WHERE Sub_Category IN ('Tables', 'Bookcases')
GROUP BY Sub_Category, discount_group
ORDER BY Sub_Category, discount_group;

-- Q16. Where does Central's low margin come from? (profit and discount by category)
SELECT Category,
       ROUND(SUM(Sales)) AS sales,
       ROUND(SUM(Profit)) AS profit,
       ROUND(AVG(Discount), 3) AS avg_discount
FROM sales
WHERE Region = 'Central'
GROUP BY Category;

-- Q17. Which sub-categories carry the heaviest discounts, and do they still make a profit?
SELECT Sub_Category,
       ROUND(AVG(Discount), 3) AS avg_discount,
       ROUND(100 * SUM(CASE WHEN Discount >= 0.3 THEN 1 ELSE 0 END) / COUNT(*), 1) AS heavy_pct,
       ROUND(SUM(Profit)) AS profit
FROM sales
GROUP BY Sub_Category
ORDER BY avg_discount DESC;
