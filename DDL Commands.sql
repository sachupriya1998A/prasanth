CREATE DATABASE IF NOT EXISTS employee;
use employee;
CREATE TABLE Departments (  department_id int PRIMARY KEY,department_name VARCHAR(100));
CREATE TABLE Location (
    location_id INT,
    location VARCHAR(30)
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2)
);
DESCRIBE Employees;
SELECT DATABASE();
SELECT * FROM Employees;
ALTER TABLE Employees
ADD email VARCHAR(100);
ALTER TABLE Employees
MODIFY designation VARCHAR(150);
ALTER TABLE Employees
DROP COLUMN age;
ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
TRUNCATE Table employees;
Drop table employees;
Drop database employees;
DROP DATABASE employee;
CREATE DATABASE IF NOT EXISTS employee;
use employee;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE Locations (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(30) UNIQUE NOT NULL
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Locations(location_id));
INSERT INTO Departments (department_id, department_name)
VALUES (1, 'HR');
INSERT INTO Locations (location)
VALUES ('Chennai');
INSERT INTO Employees
(employee_id, employee_name, gender, age, designation, department_id, location_id, salary)
VALUES
(101, 'Arun', 'M', 25, 'Analyst', 1, 1, 25000);
SELECT * FROM Employees;
INSERT INTO Departments (department_id, department_name)
VALUES (2, 'HR');
INSERT INTO Locations (location)
VALUES ('Chennai');
INSERT INTO Employees
(employee_id, employee_name, gender, age, department_id, location_id, salary)
VALUES
(102, 'Ravi', 'X', 25, 1, 1, 20000);
INSERT INTO Employees
(employee_id, employee_name, gender, age, department_id, location_id, salary)
VALUES
(103, 'Kumar', 'M', 16, 1, 1, 20000);
INSERT INTO Employees
(employee_id, employee_name, gender, age, department_id, location_id, salary)
VALUES
(104, 'Karthik', 'M', 25, 99, 1, 20000);
SELECT employee_name, hire_date
FROM Employees;
select* from employees;
USE employee;

SHOW TABLES;
SELECT DISTINCT salary
FROM Employees;
SELECT
age AS Employee_Age,
salary AS Employee_Salary
FROM Employees;
SELECT *
FROM Employees
WHERE salary > 50000
AND hire_date < '2016-01-01';
SELECT *
FROM Employees
WHERE designation IS NULL;
SELECT *
FROM Employees
ORDER BY department_id ASC, salary DESC;
SELECT *
FROM Employees
WHERE YEAR(hire_date) = 2018
LIMIT 5;
SELECT SUM(salary)
FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';
SELECT MIN(age)
FROM Employees;

DESCRIBE Locations;
SELECT l.location,
       MAX(e.salary) AS Maximum_Salary
FROM Employees e
JOIN Locations l
ON e.location_id = l.location_id
GROUP BY l.location;
SELECT designation,
       AVG(salary) AS Average_Salary
FROM Employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;
SELECT d.department_name,
       COUNT(e.employee_id) AS Total_Employees
FROM Departments d
LEFT JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) < 3;
SELECT l.location,
       AVG(e.age) AS Average_Age
FROM Employees e
JOIN Locations l
ON e.location_id = l.location_id
WHERE e.gender = 'F'
GROUP BY l.location
HAVING AVG(e.age) < 30;
SELECT
    e.name,
    e.designation,
    d.department_name
FROM Employees e
INNER JOIN Departments d
ON e.department_id = d.department_id;
DESCRIBE Employees;
DESCRIBE Departments;
SELECT
    e.`Employee Name`,
    e.Designation,
    d.`Department Name`
FROM Employees e
INNER JOIN Departments d
ON e.`Department ID` = d.`Department ID`;
SHOW CREATE TABLE Employees;
SELECT
    e.name,
    e.designation,
    d.department_name
FROM Employees e
INNER JOIN Departments d
ON e.department_id = d.department_id;
SELECT
    Employees.`Employee Name`,
    Employees.Designation,
    Departments.department_name
FROM Employees
INNER JOIN Departments
ON Employees.`Department ID` = Departments.department_id;
SELECT
    `Employee_ Name`,
    Designation,
    department_name
FROM Employees
INNER JOIN Departments
ON `Department ID` = department_id;

select *from departments;
SELECT
    Departments.department_name,
    COUNT(Employees.employee_id) AS Total_Employees
FROM Departments
LEFT JOIN Employees
ON Departments.department_id = Employees.department_id
GROUP BY Departments.department_id,
         Departments.department_name;
         SELECT
    Employees.employee_name,
    Employees.designation,
    Departments.department_name
FROM Employees
INNER JOIN Departments
ON Employees.department_id = Departments.department_id;
SELECT
    Locations.location,
    Employees.employee_name
FROM Employees
RIGHT JOIN Locations
ON Employees.location_id = Locations.location_id;
SELECT AVG(salary)
FROM Employees;
SELECT employee_name, salary
FROM Employees
WHERE salary > (
    SELECT AVG(salary)
    FROM Employees
);
select*from employees;
SELECT employee_name, salary
FROM Employees
WHERE salary >= 25000;
SELECT employee_name, salary
FROM Employees
WHERE salary = (
    SELECT MAX(salary)
    FROM Employees
);
SELECT employee_name, salary
FROM Employees
WHERE salary = (
    SELECT MIN(salary)
    FROM Employees
);
SELECT employee_name, department_id
FROM Employees
WHERE department_id IN (
    SELECT department_id
    FROM Departments
    WHERE department_name = 'HR'
);
SELECT department_name
FROM Departments d
WHERE EXISTS (
    SELECT 1
    FROM Employees e
    WHERE e.department_id = d.department_id
);
SELECT department_name
FROM Departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees e
    WHERE e.department_id = d.department_id
);
SELECT employee_name, salary
FROM Employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM Employeesent_id
    WHERE department_id = e.department
);