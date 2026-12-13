-- =============================================
-- DATABASE SETUP
-- SQL Fundamentals: DDL, DML & DCL
-- Microsoft SQL Server
-- =============================================


-- =============================================
-- 1. EMPLOYEES TABLE
-- =============================================

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FullName NVARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    Status NVARCHAR(20)
);

GO

INSERT INTO Employees (EmployeeID, FullName, DepartmentID, Salary, Status)
VALUES
(1, N'Əli Məmmədov', 1, 1200.00, N'Aktiv'),
(2, N'Leyla Həsənova', 2, 1500.00, N'Aktiv'),
(3, N'Rəşad Quliyev', 3, 2200.00, N'Aktiv'),
(4, N'Nigar Əliyeva', 1, 1100.00, N'Passiv'),
(5, N'Tural Rəhimov', 3, 2000.00, N'Aktiv'),
(6, N'Aysel Cəfərova', 2, 1400.00, N'Passiv');

GO


-- =============================================
-- 2. PRODUCTS TABLE
-- =============================================

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(50) NOT NULL,
    Price DECIMAL(10,2),
    Stock INT DEFAULT (0)
);

GO

INSERT INTO Products (ProductID, ProductName, Price, Stock)
VALUES
(1, N'Noutbuk', 1500, 25),
(2, N'Mouse', 30, 200),
(3, N'Monitor', 450, 40);

GO
