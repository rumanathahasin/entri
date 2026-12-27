SHOW DATABASES;
-- Created database employee --
CREATE DATABASE employee;
USE employee;
-- Created Table (Departments) and datatypes--
CREATE TABLE Departments (
             department_id INT PRIMARY KEY,
             department_name VARCHAR(100)
) ;
-- Created Table (Location) and datatypes--
CREATE TABLE Location (
             Location_id INT PRIMARY KEY,
             Location_name VARCHAR(30)
) ;
-- Created Table (Employees) and datatypes--
CREATE TABLE employees (
             employee_id INT PRIMARY KEY,
             employee_name VARCHAR(50),
             gender ENUM('M', 'F'),
             age INT,
             hire_date DATE,
             designation VARCHAR(100),
             Salary DECIMAL (10,2),
             department_id INT,
             location_id INT,
FOREIGN KEY (department_id) REFERENCES Departments (department_id),
FOREIGN KEY (location_id) REFERENCES location (location_id)
);
-- Viewed Tables--
SHOW TABLES;
SELECT*FROM departments;
SELECT*FROM employees;
SELECT*FROM location;
-- ALTERED The Employees Table--
ALTER TABLE Employees ADD COLUMN email VARCHAR(100);
ALTER TABLE Employees MODIFY COLUMN designation VARCHAR(150);
ALTER TABLE Employees DROP COLUMN age;
ALTER TABLE Employees RENAME COLUMN hire_date TO Date_of_joining;
-- Table Renamed --
RENAME TABLE  Departments TO Departments_info;
RENAME TABLE location TO locations;
-- DELETED all records using TRUNCATE--
TRUNCATE TABLE employees;
-- DELETED entire table related employees--
DROP TABLE employees;

SHOW DATABASES;
USE employee;
-- Recreated table using CONSTRAINTS--(Departments)
CREATE TABLE Departments (
         department_id INT PRIMARY KEY,
         department_name VARCHAR(100) NOT NULL UNIQUE
);
-- Recreated Location table--
CREATE TABLE Location (
             Location_id INT AUTO_INCREMENT PRIMARY KEY,
             Location_name VARCHAR(30) NOT NULL UNIQUE
);

SHOW TABLES;
Describe departments;
Describe Location;

-- Recreated employee table using constraint--
CREATE TABLE employee (
             employee_id INT PRIMARY KEY,
             employee_name VARCHAR(50) NOT NULL,
             gender ENUM('M', 'F'),
             age INT CHECK (age >=18),
             hire_date DATE DEFAULT (CURRENT_DATE),
             designation VARCHAR(100),
             salary DECIMAL(10,2),
             Department_id INT,
             location_id INT,
FOREIGN KEY (department_id) REFERENCES Departments (department_id),
FOREIGN KEY (location_id) REFERENCES location (location_id)
);

RENAME TABLE employee TO employees;
SHOW TABLES;
SHOW CREATE TABLE employees;
SELECT*FROM Departments;
SELECT*FROM location;
DESCRIBE Departments;
DESCRIBE Location;
DESCRIBE Employees;