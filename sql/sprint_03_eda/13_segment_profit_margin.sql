/* ¿Qué segmento genera más ventas, ganancias y cuál posee el mayor margen? */

SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin
FROM
    orders_clean
GROUP BY
    Segment
ORDER BY
    Total_Sales DESC,
    Total_Profit DESC,
    Profit_Margin DESC
LIMIT
    10