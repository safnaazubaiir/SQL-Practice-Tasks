use safna;
select *from ElectronicsSales;
select upper(product) from ElectronicsSales;
select lower(product) from ElectronicsSales;
select  distinct upper(product) from ElectronicsSales;
select length(customer) from ElectronicsSales;
select concat(customer," is from ",city) from ElectronicsSales;
select substring(customer,2,4) from ElectronicsSales;
select left (product,2)from ElectronicsSales;
select right (product,3)from ElectronicsSales;
select (" Rahul" );
select trim(" Rahul" );
select replace(customer,"a","@") from ElectronicsSales;
select reverse(customer) from ElectronicsSales;
select instr(customer,"a") from ElectronicsSales;
select now();
select curdate();
select curtime();
select *from sales;
select year (orderDate)from sales;
select month (orderDate)from sales;
select day (orderDate)from sales;
select dayname (orderDate)from sales;
select monthname (orderDate)from sales;
select datediff (orderDate,"2026-05-23")from sales;
select date_add("2026-10-21",interval 5 day );
select date_sub("2026-10-21",interval 5 day);
select last_day("2026-10-21");




