use safna;
select *from ElectronicsSales;
select *from ElectronicsSales order by totalamount desc;
select product,sum(totalamount) as totalamount from ElectronicsSales group by product;
select product,sum(totalamount) as total_revenue from ElectronicsSales group by product order by total_revenue desc;
select city,avg(totalamount) as avg_sales from ElectronicsSales group by city;
select customer,sum(totalamount) as Total_Spending from ElectronicsSales group by customer order by Total_Spending desc ;

