-- ============================================================
-- PART 1: DDL COMMANDS
-- ============================================================

-- 1. Database and Table Creation (CREATE)
CREATE DATABASE employee;
USE employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    gender CHAR(1),
    age INT,
    hire_date DATE,
    designation VARCHAR(50),
    salary DECIMAL(10, 2),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);

-- 2. Table Alteration (ALTER)
-- Add a new column named 'email'
ALTER TABLE Employees
ADD COLUMN email VARCHAR(100);

-- Modify the data type of 'designation' to support a wider range of values
ALTER TABLE Employees
MODIFY COLUMN designation VARCHAR(150);

-- Drop the 'age' column
ALTER TABLE Employees
DROP COLUMN age;

-- Rename the 'hire_date' column to 'date_of_joining' (MySQL 8.0+)
ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;

-- Verify the altered table structure
DESC Employees;

-- 3. Table Renaming (RENAME)
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;

-- Verify renamed tables
SHOW TABLES;

-- 4. Table Truncation (TRUNCATE)
TRUNCATE TABLE Employees;

-- 5. Database & Table Dropping (DROP)
DROP TABLE Employees;
DROP DATABASE employee;
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- ============================================================
-- PART 2: CONSTRAINTS
-- ============================================================

-- 1. Database Recreation
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

-- 2. Departments Table
-- department_id: Primary Key
-- department_name: NOT NULL and UNIQUE
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- 3. Locations Table
-- location_id: AUTO_INCREMENT Primary Key
-- location_name: NOT NULL and UNIQUE
CREATE TABLE Locations (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL UNIQUE
);

-- 4. Employees Table
-- employee_id: Primary Key
-- employee_name: NOT NULL
-- gender: Only 'M' or 'F'
-- age: 18 or above
-- hire_date: Defaults to current date if not specified
-- department_id & location_id: Foreign Keys
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F')),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    salary DECIMAL(10, 2),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Locations(location_id)
);

-- Verify all tables and constraints
SHOW TABLES;
DESC Departments;
DESC Locations;
DESC Employees;



