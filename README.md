# MYSQL - DDL Command and Constraints

## 📊 Employee Database Project

A streamlined MySQL project demonstrating fundamental Data Definition Language (DDL) commands and data validation constraints.

## 🗺️ Database Structure

The project consists of three relational tables:

- **Department:** Stores unique department identifiers and names.

- **Location:** Tracks regional office branches.

- **Employee:** Personnel directory mapped to specific departments and locations.

## 💻 Key SQL Operations

### 1. Setup & Tables Creation

```Sql

CREATE DATABASE IF NOT EXISTS Employee_DB;
USE Employee_DB;

CREATE TABLE Department (
    Department_Id INT PRIMARY KEY,
    Department_Name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Location (
    Location_Id INT PRIMARY KEY,
    Location_Name VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE Employee (
    Employee_Id INT AUTO_INCREMENT PRIMARY KEY,
    Employee_Name VARCHAR(100) NOT NULL,
    Gender ENUM('M', 'F') NOT NULL,
    Age INT NOT NULL CHECK (Age >= 18),
    Hire_Date Date DEFAULT (Current_Date),
    Designation VARCHAR(100) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    Department_Id INT,
    Location_Id INT,
    FOREIGN KEY (Department_Id) REFERENCES Department(Department_Id),
    FOREIGN KEY (Location_Id) REFERENCES Location(Location_Id)
);
```
### 2. Live Modifications (ALTER)

```Sql
ALTER TABLE Employee ADD COLUMN Email VARCHAR(100);
ALTER TABLE Employee MODIFY Designation VARCHAR(150) NOT NULL;
ALTER TABLE Employee DROP COLUMN Age;
ALTER TABLE Employee RENAME COLUMN Hire_date TO Date_of_joining;
ALTER TABLE Department RENAME TO Department_Info;
ALTER TABLE Location RENAME TO Locations;
```
### 3. Cleanup & Removal

```sql

TRUNCATE TABLE Employee;
DROP TABLE Employee;
DROP DATABASE Employee_DB;
```
### 🛡️ Core Rules

- **EnforcedUnique Names:** Prevent duplicate entry naming styles.

- **Age Check:** Rejects any employee entry under 18 years old.

- **Smart Date:** Automatically fills missing start dates with today's date.

- **Linked Records:** Ensures employees link to existing departments.

## Author
### Abirami Ganesan

