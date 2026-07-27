/*¿Qué estados generan más ventas y ganancias?*/

SELECT 
    State, 
    ROUND(SUM(Sales), 2) AS Total_Sales, 
    ROUND(SUM(Profit), 2) AS Total_Profit 
FROM orders_clean 
GROUP BY State 
ORDER BY 
    Total_Sales DESC, 
    Total_Profit DESC;