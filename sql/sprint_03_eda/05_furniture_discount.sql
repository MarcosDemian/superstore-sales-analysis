/* ¿Qué subcategorías de Furniture reciben
   el mayor descuento promedio? */

SELECT
    `Sub-Category`,
    ROUND(AVG(Discount),2) AS Discount_Avg
FROM orders_clean
WHERE Category = 'Furniture'
GROUP BY `Sub-Category`
ORDER BY Discount_Avg DESC;