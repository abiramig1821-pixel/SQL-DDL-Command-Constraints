-- Database Recreation -------
Create Database If not exists EMPLOYEE_DB;
use EMPLOYEE_DB;

-- Create Table ------

Create Table Department (
Department_Id INT PRIMARY KEY,
Department_Name VARCHAR(100) UNIQUE NOT NULL
);

Create Table Location (
Location_Id INT PRIMARY KEY,
Location_Name VARCHAR(150) UNIQUE NOT NULL
);

Create Table Employee (
Employee_Id INT AUTO_INCREMENT PRIMARY KEY,
Employee_Name VARCHAR(100) NOT NULL,
Gender ENUM('M','F') NOT NULL,
Age INT NOT NULL CHECK (Age>=18),
Hire_Date Date DEFAULT (Current_Date),
Designation VARCHAR(100) NOT NULL,
Salary DECIMAL(10,2) NOT NULL,
Department_Id INT,
Location_Id INT,
FOREIGN KEY (Department_Id)  REFERENCES Department (Department_Id),
FOREIGN KEY(Location_Id) REFERENCES Location (Location_Id)
);





