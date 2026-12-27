use safna;
create table Employees (Employee_ID int,EmployeeName varchar(50) ,Age int ,Gender varchar(10),Department varchar(30),Salary decimal(10,2),Joining_Date date,Email varchar(100));
desc Employees;
insert into Employees values (101,"Shemil",25,"Male","IT",35000.00,"2024-01-15","shemil@gmail.com"),(102,"Shibila",24,"Female","HR",28000.00,"2024-03-10","shibila@gmail.com"),(103,"fuaad",26,"Male","Finance",42000.00,"2023-06-20","fuaad@gmail.com"),(104,"ziya",23,"Female","IT",50000.00,"2022-11-05","ziya@gmail.com"),(105,"Anchana",24,"Female","Marketing",32000.00,"2023-08-12","anchana@gmail.com"),(106,"Hajira",25,"Female","Sales",38000.00,"2024-02-25","hajira@gmail.com");
select *from Employees;
alter table Employees add primary key (Employee_ID );
alter table Employees add constraint Unique_Email unique (Email);
update Employees set salary=45000.00 where Employee_ID=101;
delete from Employees where Employee_ID=101;