
-- ============================================
-- SQL PRACTICE: SELECT
-- Microsoft SQL Server
-- Total Exercises: 10
-- ============================================


-- 01. AZ: Sales cədvəlindən bütün sətirləri və sütunları göstərin.
-- EN: Display all rows and columns from the Sales table.

SELECT *
FROM Sales;


-- 02. AZ: Hər satış üçün tarixi, şəhəri və məhsulun adını göstərin.
-- EN: Display the date, city, and product name for each sale.

SELECT SaleDate, City, Product
FROM Sales;


-- 03. AZ: Satışların kateqoriyalarını təkrarsız siyahı ilə göstərin.
-- EN: Display a unique list of sales categories.

SELECT DISTINCT Category
FROM Sales;


-- 04. AZ: Şəhər və kanal cütlüklərinin təkrarsız siyahısını çıxarın.
-- EN: Display unique combinations of cities and sales channels.

SELECT DISTINCT City, Channel
FROM Sales;


-- 05. AZ: SaleDate sütununu Tarix, City sütununu Seher adı ilə göstərin.
-- EN: Display SaleDate as Tarix and City as Seher.

SELECT SaleDate AS Tarix, City AS Seher
FROM Sales;


-- 06. AZ: Hər satışın məbləğini hesablayın.
-- EN: Calculate the total amount for each sale.

SELECT
    SaleID,
    Product,
    Quantity,
    UnitPrice,
    Quantity * UnitPrice AS Amount
FROM Sales;


-- 07. AZ: Hər satış üçün məbləğin 5%-i olan komissiyanı hesablayın.
-- EN: Calculate a 5% commission for each sale.

SELECT
    SaleID,
    Quantity * UnitPrice AS Amount,
    Quantity * UnitPrice * 5.0 / 100 AS Commission
FROM Sales;


-- 08. AZ: Məhsulun qiymətini 20 manat artırılmış formada göstərin.
-- EN: Display each product's price increased by 20.

SELECT
    ProductName,
    Price,
    Price + 20 AS NewPrice
FROM Products;


-- 09. AZ: Hər məhsulun anbardakı ümumi dəyərini hesablayın.
-- EN: Calculate the total stock value for each product.

SELECT
    ProductName,
    Price * Stock AS StockValue
FROM Products;


-- 10. AZ: Products cədvəlinə p adı verin və məhsulun adını və kateqoriyasını göstərin.
-- EN: Assign the alias p to Products and display the product name and category.

SELECT
    p.ProductName,
    p.Category
FROM Products AS p;


-- ============================================
-- END OF SELECT PRACTICE
-- ============================================
