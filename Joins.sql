use Safna;
create table customer(customer_id int primary key,customer_name varchar (20));
create table Order1(Order_id int ,product varchar(20),customer_id int,foreign key (customer_id) references customer(Customer_id));
insert into customer values(101,"Safna");
insert into customer values(102,"Hasna");
insert into customer values(103,"Rasha");
insert into customer values(104,"Afsal");
insert into customer values(105,"Sidan");
insert into customer values(106,"Shanib");
select *from customer;
insert into Order1 values(01,"Laptop",101);
insert into Order1 values(02,"Keyboard",102);
insert into Order1 values(03,"Mouse",103);
insert into Order1 values(04,"Monitor",104);

insert into Order1 values(05,"CPU",105);
insert into Order1 values(06,"TV",101);
insert into Order1 values(07,"Fridge",102);
insert into Order1 values(08,"Mobile",103);
insert into Order1 values(09,"Tablet",104);
insert into Order1 values(10,"Watch",105);
select *from Order1;
select Order1.Order_id,Customer.Customer_name from Customer inner join Order1 on Customer.Customer_id=Order1.Customer_id;
select Order1.Order_id,Customer.Customer_name from Customer left join Order1 on Customer.Customer_id=Order1.Customer_id;
select Order1.Order_id,Customer.Customer_name from Customer right join Order1 on Customer.Customer_id=Order1.Customer_id;
select Order1.Order_id,Customer.Customer_name from Customer left join Order1 on Customer.Customer_id=Order1.Customer_id union select Order1.Order_id,Customer.Customer_name from Customer right join Order1 on Customer.Customer_id=Order1.Customer_id;
select Order1.Order_id,Customer.Customer_name from Customer cross join Order1 ;




