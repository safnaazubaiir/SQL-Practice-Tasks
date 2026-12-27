use safna;
select *from Practice;
select * from Practice order by quantity asc;
select product,sum(quantity)as totalquantity from Practice group by product;
select category ,sum(totalamount) as total_revenue from Practice group by category;
select product ,sum(totalamount) as total_sales from Practice group by product order by total_sales desc;
select category ,sum(totalamount) as total_revenue from Practice group by category order by total_revenue desc;


