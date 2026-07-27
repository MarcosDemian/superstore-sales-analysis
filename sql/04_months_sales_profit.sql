/*¿Hay meses donde históricamente se vende más?*/

SELECT
    MONTH(`Order Date`) AS Month_Number,
    MONTHNAME(`Order Date`) AS Month_Name,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_clean
GROUP BY
    MONTH(`Order Date`),
    MONTHNAME(`Order Date`)
ORDER BY
    Month_Number;