CREATE DATABASE supply_chain;
USE supply_chain;
DROP TABLE cleaned_supply_chain;
SHOW TABLES;
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'secure_file_priv';
SELECT SUM(Sales) AS Total_Sales
FROM cleaned_supply_chain_full;
SHOW COLUMNS FROM cleaned_supply_chain_full;
SELECT SUM(`Benefit per order`) AS Total_Profit
FROM cleaned_supply_chain_full;
SELECT SUM(`Order Profit Per Order`) AS Total_Profit
FROM cleaned_supply_chain_full;
SELECT COUNT(DISTINCT `Order Id`) AS Total_Orders
FROM cleaned_supply_chain_full;
SELECT `Category Name`,
SUM(Sales) AS Total_Sales
FROM cleaned_supply_chain_full
GROUP BY `Category Name`
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT `Product Name`,
SUM(Sales) AS Revenue
FROM cleaned_supply_chain_full
GROUP BY `Product Name`
ORDER BY Revenue DESC
LIMIT 10;
SELECT Market,
SUM(Sales) AS Revenue
FROM cleaned_supply_chain_full
GROUP BY Market
ORDER BY Revenue DESC;
SELECT `Order Region`,
SUM(Sales) AS Revenue
FROM cleaned_supply_chain_full
GROUP BY `Order Region`
ORDER BY Revenue DESC;
SELECT `Category Name`,
SUM(`Order Profit Per Order`) AS Profit
FROM cleaned_supply_chain_full
GROUP BY `Category Name`
ORDER BY Profit DESC;
SELECT `Shipping Mode`,
COUNT(*) AS Orders
FROM cleaned_supply_chain_full
GROUP BY `Shipping Mode`
ORDER BY Orders DESC;
SELECT `Delivery Status`,
COUNT(*) AS Orders
FROM cleaned_supply_chain_full
GROUP BY `Delivery Status`;
SELECT AVG(`Days for shipping (real)`) AS Avg_Shipping_Days
FROM cleaned_supply_chain_full;
SELECT `Order State`,
SUM(Sales) AS Revenue
FROM cleaned_supply_chain_full
GROUP BY `Order State`
ORDER BY Revenue DESC
LIMIT 10;
SELECT `Customer Segment`,
SUM(Sales) AS Revenue,
SUM(`Order Profit Per Order`) AS Profit
FROM cleaned_supply_chain_full
GROUP BY `Customer Segment`;
SELECT AVG(`Order Item Discount Rate`) AS Avg_Discount
FROM cleaned_supply_chain_full;
SELECT `Customer Fname`,
`Customer Lname`,
SUM(Sales) AS Revenue
FROM cleaned_supply_chain_full
GROUP BY `Customer Fname`,`Customer Lname`
ORDER BY Revenue DESC
LIMIT 10;