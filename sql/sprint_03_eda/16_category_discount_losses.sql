/* ¿Qué combinación de Category + Discount produce las mayores pérdidas? */

SELECT 
    Category,
    Discount,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_clean
GROUP BY
    Category,
    Discount
ORDER BY
	Total_Profit ASC
    