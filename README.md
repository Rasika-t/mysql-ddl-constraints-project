# MySQL Assignment 1: DDL Commands & Constraints

Database Schema Design, Table Alteration, and Constraint Verification in MySQL Workbench

---

## Assignment Overview

This repository documents the execution of **MySQL Assignment 1** in MySQL Workbench. The work is divided into two parts: first, practicing core Data Definition Language (DDL) commands on an `employee` database; and second, recreating the database schema with relational and data-integrity constraints.

| Section | Topics Covered | Target Database & Tables |
| :--- | :--- | :--- |
| **Part 1** | `CREATE`, `ALTER`, `RENAME`, `TRUNCATE`, `DROP` | `employee` (`Departments`, `Location`, `Employees`) |
| **Part 2** | `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `CHECK`, `DEFAULT`, `AUTO_INCREMENT` | `employee` (`Departments`, `Locations`, `Employees`) |

---

## Part 1: DDL Commands

The following sections capture the creation of the `employee` database and its initial tables, subsequent structural modifications using `ALTER TABLE`, table renaming, truncation, dropping, and the corresponding MySQL Workbench execution log.

### 1.1 Database and Table Creation (`CREATE`)

```sql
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
```

![Database and Table Creation](screenshots/sql-1.png)
*Figure 1.1: Creating the `employee` database and the `Departments` and `Location` tables.*

```sql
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
```

![Employees Table Creation](screenshots/sql-2.png)
*Figure 1.2: Defining the `Employees` table with columns for employee details and foreign key references to `Departments(department_id)` and `Location(location_id)`.*

---

### 1.2 Table Alteration (`ALTER`)

```sql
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
```

![Table Alteration](screenshots/sql-3.png)
*Figure 1.3: Adding the `email` column, modifying `designation` to `VARCHAR(150)`, dropping the `age` column, renaming `hire_date` to `date_of_joining`, and inspecting the updated structure with `DESC Employees`.*

---

### 1.3 Table Renaming (`RENAME`)

```sql
-- 3. Table Renaming (RENAME)
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;

-- Verify renamed tables
SHOW TABLES;
```

![Table Renaming](screenshots/sql-4.png)
*Figure 1.4: Renaming `Departments` to `Departments_Info` and `Location` to `Locations`. The Result Grid for `SHOW TABLES` confirms all three tables: `departments_info`, `employees`, and `locations`.*

---

### 1.4 Table Truncation (`TRUNCATE`) & Dropping (`DROP`)

```sql
-- 4. Table Truncation (TRUNCATE)
TRUNCATE TABLE Employees;

-- 5. Database & Table Dropping (DROP)
DROP TABLE Employees;
DROP DATABASE employee;
```

### 1.5 Part 1 Action Output Log

![Part 1 Action Output Log](screenshots/sql-5.webp)
*Figure 1.5: MySQL Workbench Action Output confirming successful execution of database/table creation, all four `ALTER TABLE` operations, `DESC Employees`, `RENAME TABLE`, `SHOW TABLES`, `TRUNCATE TABLE Employees`, `DROP TABLE Employees`, and `DROP DATABASE employee`.*

---

## Part 2: Constraints & Verification

In Part 2, the `employee` database was recreated with `NOT NULL`, `UNIQUE`, `AUTO_INCREMENT`, `CHECK`, `DEFAULT (CURRENT_DATE)`, `PRIMARY KEY`, and `FOREIGN KEY` constraints.

```sql
-- ============================================================
-- PART 2: CONSTRAINTS
-- ============================================================

-- 1. Database Recreation
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

-- 2. Departments Table
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- 3. Locations Table
CREATE TABLE Locations (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL UNIQUE
);

-- 4. Employees Table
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
```

---

### 2.1 Verification of Recreated Tables

![Show Tables Verification](screenshots/sql-6.png)
*Figure 2.1: Running `SHOW TABLES` confirms the recreated tables in the `employee` database: `departments`, `employees`, and `locations`.*

---

### 2.2 Employees Table Structure (`DESC Employees`)

![DESC Employees Verification](screenshots/sql-7.png)
*Figure 2.2: Result Grid for `DESC Employees` verifying `employee_id` as Primary Key (`PRI`), `employee_name` as `NOT NULL`, `hire_date` defaulting to `curdate()` (`DEFAULT_GENERATED`), and `department_id`/`location_id` indexed as Foreign Keys (`MUL`).*

---

### 2.3 Part 2 Action Output Log

![Part 2 Action Output Log](screenshots/sql-8.png)
*Figure 2.3: MySQL Workbench Action Output showing green checkmarks for recreating the `employee` database, creating `Departments`, `Locations`, and `Employees` with all constraints, and executing `SHOW TABLES` and `DESC` verification queries.*

---

## Repository Structure

```text
├── README.md
├── mysql_assignment_1.sql
└── screenshots/
    ├── sql-1.png
    ├── sql-2.png
    ├── sql-3.png
    ├── sql-4.png
    ├── sql-5.webp
    ├── sql-6.png
    ├── sql-7.png
    └── sql-8.png
```
