/* ¿Qué nivel de descuento es el más rentable? */

SELECT 
    Discount,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_clean
GROUP BY
    Discount
ORDER BY
    Total_Sales DESC,
    Total_Profit DESC