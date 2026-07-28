/* ¿Cuáles son los 10 productos más rentables del dataset? */

SELECT
    `Product Name`,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_clean
GROUP BY
    `Product Name`
ORDER BY
    Total_Profit DESC
LIMIT 10;