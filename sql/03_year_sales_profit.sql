/*¿Cuáles son los años con más ventas y ganancias?*/

SELECT 
    YEAR(`Order Date`) AS `Year`, 
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_clean
GROUP BY `Year`
ORDER BY Total_Sales DESC, 
    Total_Profit ASC;