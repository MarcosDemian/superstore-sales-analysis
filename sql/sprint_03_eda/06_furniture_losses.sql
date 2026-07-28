/* ¿Qué productos de Tables y Bookcases
   generan las mayores pérdidas? */

SELECT
    `Product Name`,
    `Sub-Category`,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders_clean
WHERE `Sub-Category` IN ('Tables','Bookcases')
GROUP BY
    `Sub-Category`,
    `Product Name`
ORDER BY Total_Profit ASC;