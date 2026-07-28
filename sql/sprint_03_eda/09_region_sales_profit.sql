/*¿Qué región genera más ventas y cuál genera más ganancias?*/

SELECT 
	Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_clean
GROUP BY
    Region
ORDER BY
    Total_Sales DESC,
    Total_Profit DESC