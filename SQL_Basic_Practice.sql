
-- create a database (name: CompanyDB)
CREATE DATABASE CompanyDB;

-- use a database (not in Oracle/PostgreSQL)
USE CompanyDB;

-- create a simple Employees table
CREATE TABLE Employees (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Salary INT,
    DepartmentID INT
);

-- insert sample rows
INSERT INTO Employees (ID, Name, Salary, DepartmentID) VALUES
(1, 'Ayan', 50000, 10),
(2, 'Rohit', 60000, 10),
(3, 'Priya', 75000, 20),
(4, 'Sneha', 90000, 20);



-- 96. SQL SELECT Statement
SELECT * FROM Employees;

-- 97. SQL SELECT DISTINCT
SELECT DISTINCT DepartmentID FROM Employees;

-- 98. SQL Temporary Tables (SQL Server)
CREATE TABLE #TempTable (
    ID INT,
    Name VARCHAR(100)
);
INSERT INTO #TempTable VALUES (1, 'Ayan');
SELECT * FROM #TempTable;

-- 99. SQL WHERE Clause
SELECT * FROM Employees
WHERE Salary > 50000;

-- 100. SQL ORDER BY Clause
SELECT Name, Salary FROM Employees
ORDER BY Salary DESC;

-- 101. SQL AND & OR Operator
SELECT * FROM Employees
WHERE Salary > 50000 AND DepartmentID = 10;
SELECT * FROM Employees
WHERE Salary > 50000 OR DepartmentID = 10;

-- 102. SQL NOT, BETWEEN & IN Operators
SELECT * FROM Employees WHERE Salary NOT BETWEEN 30000 AND 70000;
SELECT * FROM Employees WHERE DepartmentID IN (10, 20, 30);
SELECT * FROM Employees WHERE DepartmentID NOT IN (10, 20);

-- 103. SQL INSERT INTO
INSERT INTO Employees (ID, Name, Salary, DepartmentID)
VALUES (5, 'Kiran', 72000, 30);

-- 104. SQL NULL Operator
SELECT * FROM Employees WHERE Bonus IS NULL;

-- 105. SQL Update Statement
UPDATE Employees
SET Salary = Salary + 5000
WHERE ID = 1;

-- 106. Delete, Drop & Truncate
DELETE FROM Employees WHERE ID = 5;
TRUNCATE TABLE Employees;
DROP TABLE Employees;

-- 107. SQL Comments & TOP N
SELECT TOP 3 * FROM Employees ORDER BY Salary DESC;

-- 108. SQL MAX & Group By
SELECT DepartmentID, MAX(Salary)
FROM Employees
GROUP BY DepartmentID;

-- 109. SQL MIN Function & Group BY
SELECT DepartmentID, MIN(Salary)
FROM Employees
GROUP BY DepartmentID;

-- 110. SUM, AVG, COUNT & Group BY
SELECT DepartmentID,
       SUM(Salary) AS TotalSalary,
       AVG(Salary) AS AvgSalary,
       COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DepartmentID;

-- 111. Group BY Concept
SELECT DepartmentID, COUNT(ID)
FROM Employees
GROUP BY DepartmentID;

-- 112. Group BY Example
SELECT DepartmentID, SUM(Salary)
FROM Employees
GROUP BY DepartmentID
HAVING SUM(Salary) > 100000;

-- 113. SQL Having Clause
SELECT DepartmentID, COUNT(*)
FROM Employees
GROUP BY DepartmentID
HAVING COUNT(*) >= 2;

-- 114. SQL Where & Having Difference
-- WHERE = Before grouping ; HAVING = After grouping

-- 115. Inner Join Concept
SELECT e.Name, d.DepartmentName
FROM Employees e
INNER JOIN Departments d
    ON e.DepartmentID = d.DepartmentID;

-- 116. Inner Join Example
SELECT e.ID, e.Name, d.DepartmentName
FROM Employees e
JOIN Departments d
    ON e.DepartmentID = d.DepartmentID;

-- 117. Left Join Concept
SELECT e.Name, d.DepartmentName
FROM Employees e
LEFT JOIN Departments d
    ON e.DepartmentID = d.DepartmentID;

-- 118. Left Join Example
SELECT * FROM Employees e
LEFT JOIN Departments d
ON e.DepartmentID = d.DepartmentID;

-- 119. Right Join Concept
SELECT e.Name, d.DepartmentName
FROM Employees e
RIGHT JOIN Departments d
    ON e.DepartmentID = d.DepartmentID;

-- 120. Right Join Example
SELECT * FROM Employees e
RIGHT JOIN Departments d
    ON e.DepartmentID = d.DepartmentID;

-- 121. Left & Right Anti Join
SELECT e.*
FROM Employees e
WHERE NOT EXISTS (
    SELECT 1 FROM Departments d
    WHERE e.DepartmentID = d.DepartmentID
);

-- Right Anti Join
SELECT d.*
FROM Departments d
WHERE NOT EXISTS (
    SELECT 1 FROM Employees e
    WHERE e.DepartmentID = d.DepartmentID
);

-- 123. Full Outer Join
SELECT *
FROM Employees e
FULL OUTER JOIN Departments d
ON e.DepartmentID = d.DepartmentID;

-- 124. Self Join
SELECT e1.Name AS Employee, e2.Name AS Manager
FROM Employees e1
JOIN Employees e2
ON e1.ManagerID = e2.ID;

-- 125. Union & Union All
SELECT Name FROM Employees
UNION
SELECT DepartmentName FROM Departments;

SELECT Name FROM Employees
UNION ALL
SELECT DepartmentName FROM Departments;

-- 126. SQL LIKE Operator
SELECT * FROM Employees WHERE Name LIKE 'A%';
SELECT * FROM Employees WHERE Name LIKE '%n';
SELECT * FROM Employees WHERE Name LIKE '%ya%';

-- 127. SQL CASE in Select & Order By
SELECT Name,
       CASE
           WHEN Salary >= 80000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryLevel
FROM Employees
ORDER BY SalaryLevel;

-- 128. Nested CASE Statement
SELECT Name,
       CASE
           WHEN Salary > 70000 THEN
                CASE
                    WHEN DepartmentID = 10 THEN 'Tech High Earner'
                    ELSE 'Non-Tech High Earner'
                END
           ELSE 'Normal Earner'
       END AS Category
FROM Employees;

-- 129. SQL Data Types Example
CREATE TABLE SampleDataTypes (
    ID INT,
    Name VARCHAR(50),
    Salary DECIMAL(10,2),
    JoiningDate DATE,
    IsActive BIT
);

-- 130. SQL Create Table
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

-- 131. Insert Records into All Columns
INSERT INTO Departments VALUES (10, 'IT');

-- 132. Insert Records into Certain Columns
INSERT INTO Departments (DepartmentName) VALUES ('HR');

-- 133. Copy Table
SELECT *
INTO BackupEmployees
FROM Employees;

-- 134. Sub Queries
SELECT Name, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- 135. NOT NULL Constraint
CREATE TABLE TestNotNull (
    ID INT NOT NULL,
    Name VARCHAR(50) NOT NULL
);
INSERT INTO TestNotNull (ID, Name) VALUES
(1, 'Ayan'),
(null, 'Rohit');
select * from TestNotNull;
--make a col nullable.
alter table TestNotNull
alter column Id INT Null;


-- 136. UNIQUE Constraint 
CREATE TABLE TestUnique (
    Id INT Unique not null,
    Email VARCHAR(100) not null
);
INSERT INTO TestUnique (ID, Email) VALUES
(1, 'Ayan@gmail'),
(2, 'Riya@outlook'),
(3, 'Rohit@live.in');
select * from TestUnique
--make a col Unique.
alter table TestUnique
add unique(Email);


-- 137. CHECK Constraint --- it checks for a condition before inserting a data into a table.
CREATE TABLE TestCheck (
    Salary INT CHECK (Salary >= 0)
);

-- 138. DEFAULT Constraint --- if no value given then use the default value
CREATE TABLE TestDefault (
    ID INT,
    Country VARCHAR(50) DEFAULT 'India'
);
-- In case of existing table.
alter table TestUnique
add default 2 for id;

   
-- 139. Primary Key and Foreign Key Concept


-- 140. Primary Key Constraint
CREATE TABLE PKExample (
    ID INT PRIMARY KEY,
    Value VARCHAR(100)
);

-- 141. Foreign Key Constraint
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100)
);
CREATE TABLE FKExample (
    StudentID INT,
    CourseID INT FOREIGN KEY REFERENCES Courses(CourseID)
);
-- Insert data into Courses table
INSERT INTO Courses (CourseID, CourseName) VALUES
(101, 'Data Science'),
(102, 'Machine Learning'),
(103, 'Web Development'),
(104, 'Database Systems');
-- Insert data into FKExample table
INSERT INTO FKExample (StudentID, CourseID) VALUES
(1, 101),
(2, 103),
(3, 102),
(4, 104),
(5, 101);
-- select course name
SELECT c.CourseName,studentId
FROM FKExample f
JOIN Courses c ON f.CourseID = c.CourseID
WHERE f.StudentID = 4;


-- 142. SQL Order of Execution
-- 1. FROM & Jions
-- 2. WHERE
-- 3. GROUP BY
-- 4. HAVING
-- 5. SELECT Then Distinct
-- 6. ORDER BY

