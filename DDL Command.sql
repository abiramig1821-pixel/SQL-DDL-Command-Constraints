-- DDL Command & Constraints -----
-- Create a Database for this project:
Create Database If not exists EMPLOYEE_DB;
use EMPLOYEE_DB;

-- Create EMPLOYEE TABLE -----
Create Table Department (
Department_Id INT PRIMARY KEY,
Department_Name VARCHAR(100)
);

Create Table Location (
Location_id INT PRIMARY KEY,
Location_Name VARCHAR(100)
);

Create Table Employee( 
Employee_Id INT PRIMARY KEY,
Employee_Name VARCHAR(100) NOT NULL,
Gender ENUM ('Male','Female', 'Other'),
Age INT,
Hire_date date NOT NULL,
Designation VARCHAR(100) NOT NULL,
Salary DECIMAL(10,2) NOT NULL,
Department_Id INT,
Location_Id INT,
 FOREIGN KEY (Department_Id)  REFERENCES Department (Department_Id),
FOREIGN KEY(Location_Id) REFERENCES Location (Location_Id)
);
 -- Add Email Column ------
 Alter Table Employee Add Column Email VARCHAR(100);
 
 -- Modify Designation Column -----
 Alter Table Employee Modify Designation VARCHAR(150) NOT NULL;
 
-- Drop Age column ----
Alter Table Employee Drop column Age;

-- Rename Hire_date as Date_of_Joining -----
Alter Table Employee Rename Column Joining_Date To Date_Of_Joining;

-- Rename Department Table as Department_Info -----
Alter Table Department Rename To Department_Info;

-- Rename Location Table as Locations ----
Alter Table Location Rename To Locations;

-- Truncate Employee Table ----
Truncate Table Employee;

-- Drop Database & Table ----
Drop Table Employee;
Drop Database employee_db;






