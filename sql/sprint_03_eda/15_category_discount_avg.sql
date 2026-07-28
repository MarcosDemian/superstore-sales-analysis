/* ¿Qué categorías reciben el mayor descuento promedio? */

SELECT 
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(Discount), 2) AS Discount_AVG
FROM orders_clean
GROUP BY
    Category
ORDER BY
    Discount_AVG DESC