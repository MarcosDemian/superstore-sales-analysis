/* ¿Cuáles son las categorías con mayores ventas,
ganancias y margen de ganancia? */
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin
FROM
    orders_clean
GROUP BY
    Category
ORDER BY
    Total_Profit DESC;