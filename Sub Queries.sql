CREATE DATABASE SUBQUERY_PRACTICE;
USE SUBQUERY_PRACTICE;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Sales'),
(4, 'Finance');

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Salary INT,
    Dept_ID INT
);

INSERT INTO Employees VALUES
(101, 'Arun', 30000, 1),
(102, 'Rahul', 45000, 2),
(103, 'Anu', 35000, 2),
(104, 'Meera', 50000, 3),
(105, 'Vishnu', 28000, 1),
(106, 'Sneha', 60000, 3),
(107, 'Kiran', 40000, 4),
(108, 'Akhil', 55000, 2),
(109, 'Neha', 32000, 4),
(110, 'Ravi', 48000, 3);
select *from Departments;
select *from Employees;
select *from Employees where Salary >(select avg(Salary) from Employees);
#Find the employee or employees who receive the highest salary in the company.
select *from Employees where Salary=(select max(Salary) from Employees);
#Display employees who work in the same department as Rahul.
select * from Employees where Dept_ID=(select Dept_ID from Employees where Emp_Name ="Rahul");
#Find employees whose salary is less than the salary of Meera.
select *from Employees Where Salary<(select Salary from Employees Where Emp_Name = "Meera");
#Display employees whose salary is greater than the average salary of the IT department.
select *from Employees where Salary>(select avg(Salary )from employees Where Dept_ID=(select Dept_ID from Departments where Dept_Name="IT"));
#Find the employee or employees who receive the lowest salary in the company.
select *from Employees where Salary=(select min(Salary)From Employees);
#Display employees whose salary is equal to the average salary of the company
select *from Employees where salary=(select avg(Salary)from Employees);
#Display employees who work in departments where at least one employee earns more than ₹50,000.
select *from Employees where Salary>50000;
select *from  Employees where Dept_ID in (select Dept_ID from Employees where Salary>50000);
#Display employees who do not work in departments where an employee earns more than ₹50,000.
select *from  Employees where Dept_ID  not in (select Dept_ID from Employees where Salary>50000);
#Display employees whose salary is greater than at least one employee working in the HR department.
select *from Employees where Salary > any (select Salary from  Employees where Dept_ID=(select Dept_ID from Departments where Dept_Name ="HR"));
#Display employees whose salary is greater than all employees working in the HR department.
select *from Employees where Salary > all (select Salary from  Employees where Dept_ID=(select Dept_ID from Departments where Dept_Name ="HR"));




