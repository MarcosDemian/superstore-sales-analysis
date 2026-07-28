/* ¿Cuáles son los 10 productos con mayores ventas? */

SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders_clean
GROUP BY
    `Product Name`
ORDER BY
    Total_Sales DESC
LIMIT 10;