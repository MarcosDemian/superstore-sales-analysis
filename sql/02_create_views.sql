/* Crear una vista para limpiar los datos de la tabla orders, 
convirtiendo las fechas de texto a formato de fecha. */

CREATE VIEW orders_clean AS
SELECT `Row ID`,
    `Order ID`,
    STR_TO_DATE(`Order Date`, '%d-%m-%Y') AS `Order Date`,
    STR_TO_DATE(`Ship Date`, '%d-%m-%Y') AS `Ship Date`,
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
FROM orders;

SELECT * FROM orders_clean;