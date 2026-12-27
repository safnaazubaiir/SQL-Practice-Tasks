create database Exam;
use Exam;
create table Employee(EmployeeID int primary key,Employee_name varchar(20) not null,age int ,Email varchar(20) unique,Department varchar(15) default "Data Analytics",Salary int not null);
desc Employee;
insert into Employee (EmployeeID,Employee_name,Age,Email,Salary) values (101,"Shemil",25,"shemil@gmail.com",35000.00),(102,"shibila",24,"shibila@gmail.com",42000.00),(103,"fuaad",26,"fuaad@gmail.com",50000.00),(104,"ziya",23,"ziya@gmail.com",40000.00);
select * from Employee;
drop table Employeee;