# 📊 Superstore Sales Analysis

## Descripción

Proyecto de análisis de datos utilizando el dataset **Superstore Sales** con el objetivo de simular un flujo de trabajo profesional de un Data Analyst.

## Objetivos del proyecto

* Comprender la estructura del dataset.
* Evaluar la calidad de los datos.
* Realizar un análisis exploratorio (EDA).
* Resolver preguntas de negocio utilizando SQL.
* Complementar el análisis con Python y Pandas.
* Construir un dashboard en Power BI.
* Documentar hallazgos y recomendaciones para la toma de decisiones.

---

# Sprint 1 - Comprensión del dataset ✅

## Objetivos

* [x] Identificar las columnas del dataset.
* [x] Comprender el significado de cada variable.
* [x] Identificar posibles limitaciones del dataset.
* [x] Formular preguntas de negocio.

## Resumen

El dataset representa información de ventas de una cadena comercial.

Cada registro corresponde a **una línea de una orden de compra**, por lo que una misma orden puede aparecer en varias filas cuando contiene más de un producto.

Durante este sprint se identificó el significado de las 21 columnas y se discutieron las posibles preguntas de negocio que pueden responderse utilizando únicamente la información disponible.

También se analizaron las limitaciones del dataset, detectando la ausencia de información como edad del cliente, género, marca del producto, costo del producto y vendedor, entre otras variables que permitirían responder preguntas adicionales.

---

# Sprint 2 - Calidad de datos ✅

## Objetivos

* [x] Crear la base de datos.
* [x] Importar el dataset a MySQL.
* [x] Verificar tipos de datos.
* [x] Buscar valores nulos.
* [x] Buscar registros duplicados.
* [x] Validar fechas.
* [x] Detectar valores inconsistentes.

## Preguntas realizadas

* ¿Cuántos registros hay?
* ¿Cuántas columnas tiene el dataset?
* ¿Qué tipo de dato tiene cada columna?
* ¿Hay valores nulos?
* ¿Hay registros duplicados?
* ¿Las fechas fueron importadas correctamente?
* ¿Existen valores extraños o inconsistentes?

## Hallazgos

* Registros: **9694**
* Columnas: **21**
* No se encontraron valores `NULL`.
* Se detectó **1 posible registro duplicado**.
* `Order Date` y `Ship Date` fueron importadas como `TEXT`; deberán convertirse a `DATE`.
* No se encontraron cantidades negativas ni descuentos fuera del rango esperado.
* Existen registros con `Profit` negativo, considerados válidos dentro del contexto del negocio.

---

# Sprint 3 - Análisis Exploratorio (EDA) 🚧

## Objetivos

* [x] Analizar ventas por categoría.
* [x] Analizar ganancias por categoría.
* [x] Analizar el margen de ganancia por categoría.
* [x] Investigar la rentabilidad de la categoría Furniture.
* [x] Analizar descuentos promedio por subcategoría.
* [x] Identificar los productos con mayores pérdidas.
* [ ] Analizar ventas por región y ciudad.
* [ ] Analizar métodos de envío.
* [ ] Analizar la evolución temporal de las ventas.
* [ ] Responder nuevas preguntas de negocio mediante SQL.

## Hallazgos

* Technology presentó el mayor volumen de ventas y ganancias.
* Furniture obtuvo un margen de ganancia (2.32%) considerablemente inferior al de Technology (17.39%) y Office Supplies (17.13%).
* Las subcategorías **Tables** y **Bookcases** concentraron las mayores pérdidas dentro de Furniture.
* Estas mismas subcategorías registraron los descuentos promedio más altos, lo que sugiere una posible relación entre la política de descuentos y la baja rentabilidad.
* Se identificaron los productos con mayores pérdidas dentro de ambas subcategorías, permitiendo profundizar el análisis hasta el nivel de producto.

---

## Tecnologías del proyecto

* MySQL
* SQL
* Python
* Pandas
* Power BI
* Git
* GitHub
