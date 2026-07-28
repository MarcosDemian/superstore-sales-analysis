/* ¿Qué subcategorías de Furniture generan más ventas
   y cuáles generan mayores pérdidas? */

SELECT
    `Sub-Category`,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders_clean
WHERE Category = 'Furniture'
GROUP BY `Sub-Category`
ORDER BY
    Total_Sales ASC,
    Total_Profit ASC;