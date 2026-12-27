use Safna;
create table Emp_backup as select *from Employees;
select *from Emp_backup;
select *from Employees where salary>25000;
with abvslry as (select *from Employees where salary>25000)
select *from abvslry;
delimiter //
create procedure get_emp()
begin
select *from Employees where salary>25000;
end //
delimiter ;
call get_emp;