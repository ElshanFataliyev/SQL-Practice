-- =============================================
-- SQL FUNDAMENTALS: DDL, DML & DCL
-- HOMEWORK EXERCISES
-- Microsoft SQL Server
-- =============================================


-- =============================================
-- INITIAL SETUP
-- AZ: Employees cədvəlini ilkin vəziyyətinə qaytarın.
-- EN: Recreate the Employees table with initial data.
-- =============================================

DROP TABLE IF EXISTS Employees;
GO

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
-- Task 1
-- AZ: Products adlı cədvəl yaradın.
-- EN: Create a table named Products.
-- =============================================

DROP TABLE IF EXISTS Products;
GO

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(50) NOT NULL,
    Price DECIMAL(10,2),
    Stock INT DEFAULT (0)
);


-- =============================================
-- Task 2
-- AZ: Products cədvəlinə üç məhsul əlavə edin.
-- EN: Insert three products into the Products table.
-- =============================================

INSERT INTO Products (ProductID, ProductName, Price, Stock)
VALUES
(1, N'Noutbuk', 1500, 25),
(2, N'Mouse', 30, 200),
(3, N'Monitor', 450, 40);


-- =============================================
-- Task 3
-- AZ: Products cədvəlinə Category sütunu əlavə edin.
-- EN: Add a Category column to the Products table.
-- =============================================

ALTER TABLE Products
ADD Category NVARCHAR(30);


-- =============================================
-- Task 4
-- AZ: Noutbuk və Monitor məhsullarının kateqoriyasını
-- Kompüter edin (ProductID 1 və 3).
-- EN: Set the category of Laptop and Monitor products
-- to Computer (ProductID 1 and 3).
-- =============================================

UPDATE Products
SET Category = N'Kompüter'
WHERE ProductID IN (1, 3);


-- =============================================
-- Task 5
-- AZ: Products cədvəlinə Klaviatura əlavə edin.
-- Stock göstərməyin.
-- EN: Insert a Keyboard into the Products table
-- without specifying the Stock value.
-- =============================================

INSERT INTO Products (ProductID, ProductName, Price)
VALUES
(4, N'Klaviatura', 60);


-- =============================================
-- Task 6
-- AZ: Maaşı 1500-dən az olan işçilərin statusunu
-- Yoxlanılır edin.
-- EN: Set the status to Under Review for employees
-- whose salary is below 1500.
-- =============================================

UPDATE Employees
SET Status = N'Yoxlanılır'
WHERE Salary < 1500;


-- =============================================
-- Task 7
-- AZ: 3 nömrəli şöbənin işçilərini silin.
-- EN: Delete employees from Department 3.
-- =============================================

DELETE FROM Employees
WHERE DepartmentID = 3;


-- =============================================
-- Task 8
-- AZ: Products cədvəlindən Category sütununu silin.
-- EN: Remove the Category column from the Products table.
-- =============================================

ALTER TABLE Products
DROP COLUMN Category;


-- =============================================
-- Task 9
-- AZ: Bütün işçilərin maaşını tranzaksiya daxilində
-- 10 faiz artırın. Nəticəyə baxın və dəyişikliyi geri qaytarın.
-- EN: Increase all employees' salaries by 10% inside
-- a transaction. View the results and roll back the changes.
-- =============================================

BEGIN TRANSACTION;

UPDATE Employees
SET Salary = Salary * 1.10;

SELECT *
FROM Employees;

ROLLBACK TRANSACTION;


-- =============================================
-- Task 10
-- AZ: Ramin istifadəçisindən Employees cədvəlini
-- oxumaq icazəsini geri alın. Aynur istifadəçisinə
-- isə oxumağı qadağan edin.
-- EN: Revoke read permission on Employees from Ramin
-- and deny read permission to Aynur.
-- =============================================

-- Prerequisite:
-- AZ: REVOKE əməliyyatını yoxlamaq üçün Raminə
-- əvvəlcə SELECT icazəsi verilir.
-- EN: Grant SELECT permission to Ramin first
-- to demonstrate the REVOKE operation.

GRANT SELECT ON Employees TO Ramin;

REVOKE SELECT ON Employees
FROM Ramin;

DENY SELECT ON Employees
TO Aynur;

GO
