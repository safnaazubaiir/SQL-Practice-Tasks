use Safna;
select *from Student;
select  product , quantity from sales;
alter table sales modify column orderDate date;
select *from sales;
select *from sales where totalamount>20000;
select sum(totalamount) from sales;
select sum(totalamount)as sum  from sales;
select avg(totalamount)as average from sales;
select count(*)as count from sales;
select min(quantity)as lowest_qntity from sales;
select max(quantity)as mxm_qntity from sales;
select *from sales where product="laptop";
select product,totalamount from sales;
select *from sales order by totalamount desc;
select product ,quantity from sales order by quantity desc;
select product,sum(totalamount) from sales group by product;
select customer,avg(totalamount) as avg_Amount from sales group by customer;
select product,sum(quantity)as totalquantity from sales group by product order by totalquantity asc;


