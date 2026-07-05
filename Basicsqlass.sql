#Create a new database named  company_db and Create a table named  employees columns: Column Name employee_id first_name last_name department salary Data Type INT VARCHAR(50) VARCHAR(50) Constraint PRIMARY KEY VARCHAR(50) INT hire_date DATE
CREATE DATABASE company_db;
USE company_db;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    hire_date DATE
);
DESCRIBE employees;

#Q2. Insert Data into Employees Table
INSERT INTO employees
(employee_id, first_name, last_name, department, salary, hire_date)
VALUES
(101, 'Amit', 'Sharma', 'HR', 50000, '2020-01-15'),
(102, 'Riya', 'Kapoor', 'Sales', 75000, '2019-03-22'),
(103, 'Raj', 'Mehta', 'IT', 90000, '2018-07-11'),
(104, 'Neha', 'Verma', 'IT', 85000, '2021-09-01'),
(105, 'Arjun', 'Singh', 'Finance', 60000, '2022-02-10');
SELECT * FROM employees;

#Q3. Display All Employee Records Sorted by Salary (Lowest to Highest)
SELECT *
FROM employees
ORDER BY salary ASC;

#Q4. Show Employees Sorted by Department (A–Z) and Salary (High → Low)
SELECT *
FROM employees
ORDER BY department ASC, salary DESC;

#Q5. List All Employees in the IT Department, Ordered by Hire Date (Newest First)
SELECT *
FROM employees
WHERE department = 'IT'
ORDER BY hire_date DESC;

#Q6. Create and Populate a Sales Table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    amount INT,
    sale_date DATE
);
INSERT INTO sales
(sale_id, customer_name, amount, sale_date)
VALUES
(1, 'Aditi', 1500, '2024-08-01'),
(2, 'Rohan', 2200, '2024-08-03'),
(3, 'Aditi', 3500, '2024-09-05'),
(4, 'Meena', 2700, '2024-09-15'),
(5, 'Rohan', 4500, '2024-09-25');

#Q7. Display All Sales Records Sorted by Amount (Highest → Lowest)
Select * From Sales
order by amount desc;

#Q8. Show All Sales Made by Customer "Aditi"
Select * From Sales
where customer_name = "Aditi";

#What is the Difference Between a Primary Key and a Foreign Key?

#| Primary Key                              | Foreign Key                                  |
#| ---------------------------------------- | -------------------------------------------- |
#| Uniquely identifies each row in a table. | Creates a relationship between two tables.   |
#| Cannot contain NULL values.              | Can contain NULL values (unless restricted). |
#| Values must be unique.                   | Duplicate values are allowed.                |
#| Only one primary key per table.          | A table can have multiple foreign keys.      |
#| Exists in the same table.                | Refers to the primary key of another table.  |

#Q10. What Are Constraints in SQL and Why Are They Used?
#Constraints are rules applied to table columns to ensure the accuracy, validity, and consistency of data.

#Why Are Constraints Used?
#To prevent invalid data.
#To maintain data integrity.
#To avoid duplicate records.
#To establish relationships between tables.
#To enforce business rules.
#Common SQL Constraints
#Constraint	Purpose
#PRIMARY KEY	Uniquely identifies each row.
#FOREIGN KEY	Links two tables.
#NOT NULL	    Prevents NULL values.
#UNIQUE	        Prevents duplicate values.
#CHECK	        Ensures values meet a condition.
#DEFAULT	    Assigns a default value if none is provided.

#Example
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary INT CHECK (salary > 0),
    department VARCHAR(50) DEFAULT 'HR'
);


