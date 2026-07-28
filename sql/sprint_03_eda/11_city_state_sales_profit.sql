/*¿Cuáles son las ciudades con más ventas y ganancias?*/

SELECT 
	City,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_clean
GROUP BY
    City
ORDER BY
    Total_Sales DESC,
    Total_Profit DESC
LIMIT 10