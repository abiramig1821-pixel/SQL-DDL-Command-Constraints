# MYSQL -Query Data

## 📊Employee Database Management & Intelligence System

A comprehensive MySQL database project focused on designing, manipulating, and querying an employee relational database. This project demonstrates practical applications of standard DML operations, complex multi-table joins, data aggregation, filtering mechanisms, and advanced analytic window functions to convert raw transactional tables into structured corporate intelligence.

## 📌 Project Overview

This project models an enterprise organizational structure containing information regarding employees, departments, and geographic locations. The primary goal is to solve core business questions by creating optimized relational queries focusing on data retrieval, filtering, multi-level aggregation, and statistical result interpretation.

## 🗄️ Relational Database Schema

The database consists of three interrelated tables structured to maintain data integrity using Primary and Foreign Keys:
### 1. Table: Department

- Department_Id (int, Primary Key)

- Department_Name (varchar)

### 2. Table: Location

- Location_Id (int, Primary Key)
- Location_name (varchar)

### 3. Table: Employee

- Employee_Id (int, Primary Key)
- Employee_Name (varchar)
- Gender (enum)
- Age (int)
- Hire_date / Date_of_Joining (date)
- Designation (varchar)
- Salary (decimal)
- Department_Id (int, Foreign Key referencing Department.Department_Id)
- Location_Id (int, Foreign Key referencing Location.Location_Id)

## 🚀 Key Database Operations & Implementation

### 1. Fundamental Clauses & Operators

- Distinct Retrieval: Identifying distinct operational data points (e.g., pulling unique salary bands).
- Alias Utilization (AS): Modifying reporting metrics dynamically for clearer presentation.
- Conditional Filtering (WHERE): Restricting datasets based on complex conditions, such as finding employees hired prior to certain timelines or earning above specific salary caps.
- Sorting (ORDER BY): Structuring multi-level data hierarchy using ascending and descending order patterns.
- Limiting Result Sets (LIMIT): Fetching top records based on conditional criteria.
  
### 2. Data Aggregation & Filtering

- Aggregate Functions: Using SUM(), MIN(), AVG(), and COUNT() to process payroll expenditures and track personnel ages.
- Grouping Criteria (GROUP BY): Segregating numerical evaluations based on specific departmental or location entities.
- Group Metrics Filtering (HAVING): Isolating filtered aggregate categories (e.g., highlighting operational departments staffed with fewer than 3 employees).

### 3. Relational Table Joins

The repository implements various join techniques to safely blend fields across the system:

- **INNER JOIN:** Connecting employees directly with assigned department descriptions.
- **LEFT JOIN:** Calculating workforce counts across all departments, keeping zero-staffed teams visible.
- **RIGHT JOIN:** Associating employee profiles to operational offices while safely maintaining null states for empty branches.
- **CROSS JOIN:** Compiling cartesian matrix pairings between all existing departments and physical company environments.
- **SELF JOIN:** Querying recursive patterns within a single table to pair coworkers under identical organizational units without duplication.
  
### 4. Advanced Window Functions

Advanced business reporting utilizing non-aggregating partition calculations:

- **RANK():** Assigning global rank levels to staff members based strictly on compensation brackets.
- **DENSE_RANK():** Generating gap-free compensation hierarchies for personnel compartmentalized within their specific departments.
- **SUM() OVER (Running Totals):** Formulating chronological, progressive payroll cost totals partitioned across administrative department divisions.

## 📂 Repository Structure

``` text
├── Database-Setup/
│   ├── Schema-Definition.sql     # Contains DDL definitions for Tables
│   └── DML-Data-Insertion.sql    # Insert scripts to populate database records
├── SQL-Queries/
│   ├── 01_Clauses_Operators.sql  # Base query constructs (Filters, Distinct, Limit)
│   ├── 02_Aggregations.sql       # Aggregate metrics & Group filters (Having/Group By)
│   ├── 03_Joins.sql              # Joins (Inner, Left, Right, Cross, Self)
│   └── 04_Window_Functions.sql   # Complex analytic tasks (Ranks & Running Totals)
└── README.md                     # Documentation
```
## 🛠️ Requirements & Tools Used

- **Database Management System:** MySQL Server 8.0+
- **IDE Client Tool:** MySQL Workbench

## 📈 Key Insights & Project Value

Through this simulation, raw independent data fields are transformed into actionable business insights. The scripts included showcase clean code formatting, subqueries, relational alignment, and high-performance database indexing concepts that help organizations run complex workforce payroll analytics smoothly.

## Author
### Abirami Ganesan



