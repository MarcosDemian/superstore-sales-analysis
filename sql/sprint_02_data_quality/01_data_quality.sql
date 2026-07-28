/* ¿Cuántos registros tiene el dataset? */

SELECT COUNT(*) AS Total_Records
FROM orders;


/* ¿Cuántas columnas tiene la tabla? */

SELECT COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'superstore_ds'
AND TABLE_NAME = 'orders';


/* ¿Qué tipo de dato tiene cada columna? */

DESCRIBE orders;


/* ¿Existen valores NULL? */

SELECT
    SUM(CASE WHEN `Order ID` IS NULL THEN 1 ELSE 0 END) AS OrderID_NULL,
    SUM(CASE WHEN `Customer Name` IS NULL THEN 1 ELSE 0 END) AS CustomerName_NULL,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Sales_NULL,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Profit_NULL
FROM orders;


/* ¿Existen registros duplicados? */

SELECT *,
COUNT(*) AS Duplicate_Count
FROM orders
GROUP BY
    `Row ID`,
    `Order ID`,
    `Order Date`,
    `Ship Date`,
    `Ship Mode`,
    `Customer ID`,
    `Customer Name`,
    `Segment`,
    `Country`,
    `City`,
    `State`,
    `Postal Code`,
    `Region`,
    `Product ID`,
    `Category`,
    `Sub-Category`,
    `Product Name`,
    `Sales`,
    `Quantity`,
    `Discount`,
    `Profit`
HAVING COUNT(*) > 1;


/* ¿Existen cantidades negativas o iguales a cero? */

SELECT *
FROM orders
WHERE Quantity < 1;


/* ¿Existen descuentos fuera del rango esperado? */

SELECT *
FROM orders
WHERE Discount < 0
OR Discount > 1;


/* ¿Existen ganancias negativas? */

SELECT *
FROM orders
WHERE Profit < 0;