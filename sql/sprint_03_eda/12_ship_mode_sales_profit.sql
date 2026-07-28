/*¿Cuáles son los modos de envío con más ventas y ganancias?*/

SELECT 
    Ship Mode, 
    ROUND(SUM(Sales), 2) AS Total_Sales, 
    ROUND(SUM(Profit), 2) AS Total_Profit 
FROM 
    orders_clean 
GROUP BY 
    Ship Mode 
ORDER BY 
    Total_Sales DESC, Total_Profit DESC 
LIMIT 10