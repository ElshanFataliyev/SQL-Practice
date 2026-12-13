
-- =============================================
-- DATABASE SETUP
-- SQL Fundamentals: SELECT
-- Microsoft SQL Server
-- =============================================

-- AZ: Əvvəlki cədvəllər varsa, silin.
-- EN: Drop existing tables if they exist.

DROP TABLE IF EXISTS Sales;
DROP TABLE IF EXISTS Products;

GO

-- =============================================
-- 1. PRODUCTS TABLE
-- =============================================

-- AZ: Məhsullar cədvəlini yaradın.
-- EN: Create the Products table.

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(50) NOT NULL,
    Category NVARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT DEFAULT (0)
);

GO

-- AZ: Products cədvəlinə 12 məhsul əlavə edin.
-- EN: Insert 12 products into the Products table.

INSERT INTO Products (ProductID, ProductName, Category, Price, Stock)
VALUES
(1, N'Noutbuk', N'Kompüter', 1500, 25),
(2, N'Qulaqlıq', N'Aksesuar', 120, 80),
(3, N'Planşet', N'Mobil', 900, 30),
(4, N'Klaviatura', N'Aksesuar', 60, 120),
(5, N'Mouse', N'Aksesuar', 30, 200),
(6, N'Monitor', N'Kompüter', 450, 40),
(7, N'Printer', N'Kompüter', 380, 15),
(8, N'Telefon', N'Mobil', 1100, 50),
(9, N'Veb-kamera', N'Aksesuar', 85, 0),
(10, N'Flash kart', N'Aksesuar', 25, 300),
(11, N'Router', N'Şəbəkə', 95, 60),
(12, N'Powerbank', N'Mobil', 70, 90);

GO

-- =============================================
-- 2. SALES TABLE
-- =============================================

-- AZ: Satışlar cədvəlini yaradın.
-- EN: Create the Sales table.

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    SaleDate DATE,
    City NVARCHAR(50),
    Channel NVARCHAR(50),
    Category NVARCHAR(50),
    Product NVARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2)
);

GO

-- AZ: Sales cədvəlinə 24 satış məlumatı əlavə edin.
-- EN: Insert 24 sales records into the Sales table.

INSERT INTO Sales
(SaleID, SaleDate, City, Channel, Category, Product, Quantity, UnitPrice)
VALUES
(1, '2026-01-03', N'Bakı', N'Mağaza', N'Kompüter', N'Noutbuk', 2, 1500),
(2, '2026-01-05', N'Bakı', N'Onlayn', N'Aksesuar', N'Qulaqlıq', 5, 120),
(3, '2026-01-08', N'Gəncə', N'Mağaza', N'Mobil', N'Planşet', 3, 900),
(4, '2026-01-12', N'Sumqayıt', N'Mağaza', N'Aksesuar', N'Klaviatura', 10, 60),
(5, '2026-01-15', N'Bakı', N'Mağaza', N'Aksesuar', N'Mouse', 20, 30),
(6, '2026-01-19', N'Gəncə', N'Onlayn', N'Kompüter', N'Monitor', 4, 450),
(7, '2026-01-24', N'Bakı', N'Onlayn', N'Mobil', N'Telefon', 2, 1100),
(8, '2026-02-02', N'Sumqayıt', N'Onlayn', N'Kompüter', N'Noutbuk', 1, 1500),
(9, '2026-02-06', N'Bakı', N'Mağaza', N'Kompüter', N'Printer', 3, 380),
(10, '2026-02-11', N'Gəncə', N'Mağaza', N'Aksesuar', N'Mouse', 15, 30),
(11, '2026-02-14', N'Bakı', N'Onlayn', N'Aksesuar', N'Klaviatura', 8, 60),
(12, '2026-02-20', N'Sumqayıt', N'Mağaza', N'Mobil', N'Telefon', 3, 1100),
(13, '2026-02-27', N'Gəncə', N'Onlayn', N'Mobil', N'Planşet', 2, 900),
(14, '2026-03-04', N'Bakı', N'Mağaza', N'Kompüter', N'Monitor', 5, 450),
(15, '2026-03-09', N'Bakı', N'Onlayn', N'Kompüter', N'Noutbuk', 3, 1500),
(16, '2026-03-13', N'Sumqayıt', N'Onlayn', N'Aksesuar', N'Qulaqlıq', 6, 120),
(17, '2026-03-18', N'Gəncə', N'Mağaza', N'Kompüter', N'Printer', 2, 380),
(18, '2026-03-22', N'Bakı', N'Mağaza', N'Mobil', N'Planşet', 4, 900),
(19, '2026-03-27', N'Gəncə', N'Onlayn', N'Aksesuar', N'Mouse', 25, 30),
(20, '2026-04-02', N'Sumqayıt', N'Mağaza', N'Kompüter', N'Monitor', 3, 450),
(21, '2026-04-08', N'Bakı', N'Onlayn', N'Aksesuar', N'Qulaqlıq', 4, 120),
(22, '2026-04-14', N'Bakı', N'Mağaza', N'Mobil', N'Telefon', 1, 1100),
(23, '2026-04-21', N'Gəncə', N'Mağaza', N'Kompüter', N'Noutbuk', 2, 1500),
(24, '2026-04-28', N'Sumqayıt', N'Onlayn', N'Mobil', N'Telefon', 2, 1100);

GO

-- =============================================
-- 3. VERIFY TABLES
-- =============================================

-- AZ: Yaradılmış cədvəlləri yoxlayın.
-- EN: Verify the created tables.

SELECT * FROM Products;

SELECT * FROM Sales;

GO

-- =============================================
-- END OF DATABASE SETUP
-- =============================================
