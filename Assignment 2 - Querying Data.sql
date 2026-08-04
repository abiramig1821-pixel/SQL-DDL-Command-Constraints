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

Alter table employee rename column Hire_date to Date_of_Joining;

/* -----Data Insertion --------------------*/

Insert into Department (Department_Id,Department_Name)
Values (0001,'Culinary'),
(0002,'Service'),
(03,'HKA'),
(04,'Supervisors'),
(05,'Excuetives'),
(06,'Managers'),
(07,'General Manager');

Insert Into Location (Location_Id,Location_Name)
Values (1,'Onsite- MIOT'),
(2,'Chennai - Base Office');

select * from Employee;
Insert into Employee( Employee_Id,Employee_Name,Gender,Age,Date_of_Joining,Designation, Salary, Department_Id,Location_Id)
Values(001,'Kamal.B','M',35,'2011-08-01','Liaison Manager',75000,07,02),
 (002,'Durga Prasad S','M',32,'2013-04-03','Unit Manager',50000,06,01),
(003,'Karl Benjamin Franklin','M',45,'2013-07-22','Key Accounts Manager',100000,06,01),
(004,'Venkatesan P','M',42,'2013-12-20','Hospitality Manager',42000,06,01),
(005,'Pugazhendhi','M',37,'2014-03-04','Assistant Manager',38000,06,01),
(006,'Sambanthamoorthy','M',45,'2019-09-22','F&B- Executive',35000,05,01),
(013,'Shanmugathai','F',58,'2022-12-10','HKA',18000,05,01),
(007,'Abdul Kadher','M',30,'2013-09-18','CDP',35000,01,01),
(008,'Boopathi C','M',35,'2014-09-23','Jr.Sous.Chef',38000,01,01),
(009,'Venkatraman','M',30,'2016-08-29','Captain',30000,04,01),
(010,'Hemavathi.U','F',25,'2018-02-02','Cashier',20000,02,01),
(011,'Indhumathi S','F',23,'2018-08-08','Cashier',20000,02,01),
(012,'Ramakrishnan','M',23,'2018-08-08','Steward',20000,02,01);


/* ********* Clause & Operators ***********

-- A query to retrieve distinct salaries from the Employees table ---------- */

SELECT Distinct Salary From Employee;

-- Provide aliases for the "age" and "salary" columns as "Employee_Age" and Employee_Salary", respectively --------

Select Age as Employee_Age,
Salary as Employee_Salary
From Employee;

-- Retrieve employees with a salary greater than ₹50000 and hired before 2016-01-01 -------

Select * From Employee
Where Salary > 50000 and Date_of_joining < '2016-01-01';

/* *********** Sorting and Grouping Data:**********************
1. ORDER BY
-a.Find employees sorted by department ID in ascending order and salary in
descending order.*/

Select * From Employee
Order By Department_id, salary desc;
/*
2.LIMIT:
-- Display the first 5 employees hired in the year 2018 ----*/

Select * From Employee 
Where Year(Date_of_joining) = '2018'
limit 5;

/* 3. AGGREGATE FUNCTIONS:

-a.Calculate the sum of all salaries in the Managers department (consider as finance department)*/

Select Sum(Salary) as Mangers_Crewcost
From Employee 
Where Department_Id = (Select Department_id
						From Department
                        Where Department_name ='Managers');
                        
-- b. Find the minimum age among all employees -----------
Select Min(Age) as Min_Age
From Employee;

/* ******4. GROUP BY ***********
--------List the maximum salary for each location -----------*/

Select max(salary), (Select location_Name From Location Where location_id = e.location_id)as Location
From Employee e
Group By Location;


Insert into Employee (Employee_Id,Employee_Name,Gender,Age,Date_of_Joining,Designation, Salary, Department_Id,Location_Id)
Values(014,'Abirami','F',23,'2018-08-08','Analyst',40000,06,01),
(015,'Nandhakumar','M',23,'2018-08-08','Data Analyst',40000,06,01);

-- Calculate the average salary for each designation containing the word 'Analyst'.
Insert into Employee (Employee_Id,Employee_Name,Gender,Age,Date_of_Joining,Designation, Salary, Department_Id,Location_Id)
Values
(016,'Viratkohli','M',23,'2018-08-08','Data Analyst',50000,06,01);

Select round(Avg(salary))as Average_Salary
From Employee
Where Designation like '%Analyst%';

/* ---  5. HAVING:--------
---- Find departments with less than 3 employees.----*/

Select Department_Id, Count(Employee_Id) as Employee_Count
From Employee 
Group By Department_id
Having Employee_Count <3;

INSERT INTO Employee 
VALUES (018, 'Priya', 'F', 20, '2026-01-01', 'Steward', 25000.00, 06, 01),
(019, 'Rajeshwari', 'F', 21, '2026-01-01', 'Cashier', 25000.00,06,01),
(020, 'Janvi', 'F', 20, '2026-01-01', 'Trainee', 25000.00, 06, 02),
(021, 'Pooja', 'F', 21, '2026-01-01', 'MIS', 40000.00,06,02);

-- Find locations with female employees whose average age is below 30.-----

Select location_Name 
From Location l 
WHERE (SELECT ROUND(AVG(e.age)) 
	   FROM Employee e 
		WHERE e.Gender = 'F' 
		AND e.location_id = l.location_id )
< 30;

/* ***************JOINS ***********************
--------- 1. INNER JOIN -------------------------
-- List employee names, their designations, and department names where employees are assigned to a department-------------*/

Select e.Employee_Id,
e.Employee_Name, 
e.Designation,
d.Department_Name
From Employee e
Inner join department d on e.Department_Id = d.Department_Id;

/* -------- 2. LEFT JOIN ---------------------
 --- List all departments along with the total number of employees in each department, including departments with no employees----*/

Select * from Department;
Select d.Department_Name,
Count(e.employee_id) as Total_Employees 
from Department d
Left Join Employee e on e.department_id =d.department_id
group by d.Department_name;

/* ------3. RIGHT JOIN ------------------
-- Display all locations along with the names of employees assigned to each location.If no employees are assigned to a location, display NULL for employee name.-----------*/

INSERT INTO Employee(Employee_Id,Employee_Name,Gender,Age,Date_of_Joining,Designation, Salary, Department_Id,Location_Id)
VALUES (022,'Darshan','M', 20, '2026-01-01', 'Steward', 25000.00, 06,null);

Select e.Employee_id,
 Case 
 When l.location_name Is null then NULL 
 Else e.employee_name 
 END
as employee_name,
l.location_name
From 
location l
Right join Employee e on l.location_id=e.location_id;

/* ------ 4. CROSS JOIN ------------
-- Show all possible combinations of departments and locations.-------------------*/

Select d.Department_Name,
l.Location_Name
From department d
Cross join Location l;

/* ----- 5. SELF JOIN------------
-- Show pairs of employees working in the same department, excluding self-pairs -------------*/

Select 
e1.Employee_name as Employee_1, 
e2.Employee_name as Employee_2,
e1.Department_id
From Employee e1
Join Employee e2 on e1.Department_id = e2.Department_id
WHERE e1.Employee_id < e2.Employee_id;

/* *********** Windows function *******************************
-- Write a window function query to rank employees by salary using rank(). ---------------*/

Select *,
Rank() over(Order by Salary desc) as Salary_rank
From Employee;

-- Write a window function query to rank employees by salary within each department using DENSE_RANK()----

Select Employee_Name, Department_id, Salary,
Dense_Rank() Over (Partition by department_id 
				Order by salary desc) as Dept_Salary_rank 
From Employee;

-- Write a window function query, Running total salary by department ---------

Select Department_Id,
sum(salary) Over (Partition By Department_Id
					Order BY Salary desc, Employee_Id asc) as Running_Total_Salary
From employee;




											
											

             














