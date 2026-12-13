-- =============================================
-- SQL FUNDAMENTALS: DDL, DML & DCL
-- PRACTICE EXERCISES
-- Microsoft SQL Server
-- =============================================


-- Task 1
-- AZ: Students adlı cədvəl yaradın.
-- EN: Create a table named Students.

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    BirthDate DATE
);


-- Task 2
-- AZ: Students cədvəlinə Phone sütunu əlavə edin.
-- EN: Add a Phone column to the Students table.

ALTER TABLE Students
ADD Phone VARCHAR(20);


-- Task 3
-- AZ: Students cədvəlinə bir tələbə əlavə edin.
-- EN: Insert one student into the Students table.

INSERT INTO Students (StudentID, FullName, BirthDate)
VALUES
    (1, N'Aysel Cəfərova', '2005-04-12');


-- Task 4
-- AZ: Bir əmrlə Students cədvəlinə iki tələbə əlavə edin.
-- EN: Insert two students into the Students table
-- using a single INSERT statement.

INSERT INTO Students (StudentID, FullName, BirthDate)
VALUES
    (2, N'Murad İsmayılov', '2004-11-03'),
    (3, N'Günel Abbasova', '2005-01-28');


-- Task 5
-- AZ: Rəşad Quliyevin maaşını 2400 edin.
-- EN: Update Rashad Guliyev's salary to 2400.

UPDATE Employees
SET Salary = 2400
WHERE EmployeeID = 3;


-- Task 6
-- AZ: 1 nömrəli şöbənin bütün işçilərinin maaşını 100 artırın.
-- EN: Increase the salary of all employees in Department 1 by 100.

UPDATE Employees
SET Salary = Salary + 100
WHERE DepartmentID = 1;


-- Task 7
-- AZ: Statusu Passiv olan işçiləri silməzdən əvvəl göstərin.
-- EN: Display employees with Passive status before deleting them.

SELECT *
FROM Employees
WHERE Status = N'Passiv';


-- Task 8
-- AZ: Statusu Passiv olan işçiləri silin.
-- EN: Delete employees whose status is Passive.

DELETE FROM Employees
WHERE Status = N'Passiv';


-- Task 9
-- AZ: Students cədvəlini strukturu ilə birlikdə silin.
-- EN: Drop the Students table, including its structure.

DROP TABLE Students;


-- Task 10
-- AZ: Ramin istifadəçisinə Employees cədvəlini
-- yalnız oxumaq icazəsi verin.
-- EN: Grant Ramin read-only access to the Employees table.

GRANT SELECT
ON Employees
TO Ramin;

GO
