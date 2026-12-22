SELECT VERSION();
USE sales_profitability;

SHOW TABLES;
SELECT COUNT(*) AS Total_Rows
FROM sales_data_final;

USE sales_profitability;

SELECT COUNT(*) AS Total_Rows
FROM sales_data_final;

SELECT *
FROM sales_data_final
LIMIT 10;

SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(
        (SUM(Profit) / SUM(Sales)) * 100, 2
    ) AS Profit_Margin_Percentage
FROM sales_data_final;
SELECT
    `Order Year`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM sales_data_final
GROUP BY `Order Year`
ORDER BY `Order Year`;

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM sales_data_final
GROUP BY Category
ORDER BY Total_Sales DESC;

SELECT
    Category,
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales_data_final
GROUP BY Category, `Sub-Category`
ORDER BY Total_Profit DESC;

SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM sales_data_final
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS Profit_Margin_Percentage
FROM sales_data_final
GROUP BY Segment
ORDER BY Total_Sales DESC;

SELECT
    `Discount Range`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(Discount) * 100, 2) AS Average_Discount_Percentage
FROM sales_data_final
GROUP BY `Discount Range`
ORDER BY Total_Sales DESC;

SELECT
    `Month Name`,
    `Order Month`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales_data_final
GROUP BY `Month Name`, `Order Month`
ORDER BY `Order Month`;

SELECT
    State,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales_data_final
GROUP BY State
ORDER BY Total_Profit ASC
LIMIT 10;

SELECT
    `Ship Mode`,
    ROUND(AVG(`Delivery Days`), 2) AS Average_Delivery_Days,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM sales_data_final
GROUP BY `Ship Mode`
ORDER BY Average_Delivery_Days;

SELECT
    `Customer Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM sales_data_final
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales_data_final
GROUP BY `Product Name`
ORDER BY Total_Profit DESC
LIMIT 10;

SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales_data_final
GROUP BY `Product Name`
ORDER BY Total_Profit ASC
LIMIT 10;SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales_data_final
GROUP BY `Product Name`
ORDER BY Total_Profit ASC
LIMIT 10;

SELECT
    `Ship Mode`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM sales_data_final
GROUP BY `Ship Mode`
ORDER BY Total_Profit DESC;

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS Profit_Margin_Percentage
FROM sales_data_final
GROUP BY Category
ORDER BY Profit_Margin_Percentage DESC;