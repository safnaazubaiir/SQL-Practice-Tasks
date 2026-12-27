use safna;
DELIMITER //


CREATE FUNCTION AnnualSalary(monthly_salary INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN monthly_salary * 12;
END //

DELIMITER ;
SELECT AnnualSalary(25000);
select EmployeeName,AnnualSalary(Salary) as annual_Salary from Employees;


delimiter //
CREATE FUNCTION ProfitMargin(sales int,cost int)
RETURNS INT
DETERMINISTIC
BEGIN
     RETURN ((sales - cost )*100)/sales ;
END //

DELIMITER ;
select ProfitMargin (10000,7000); 

delimiter //
create function CalculatCube(num int)
Returns int
Deterministic
Begin
    Return num * num * num;
End //
delimiter ;

select CalculateCube (3); 

