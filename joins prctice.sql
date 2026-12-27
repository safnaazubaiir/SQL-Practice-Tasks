use Exam;
create table Customers(CustomerID int primary key,CustomerName varchar(20),City varchar(15),Email varchar(20));
create table orders(OrderID int,CustomerID int,OrderDate date,Product varchar(15),Amount decimal(10,2),OrderStatus varchar(10),foreign key (CustomerID) references Customers(CustomerID));
select *from Customers;
select *from orders;
select orders.Product,orders.Amount,Customers.CustomerName,Customers.City from Customers inner join orders on Customers.CustomerID=orders.CustomerID;
select CustomerName,Product from orders,Customers where Amount>3000;
select orders.OrderID,orders.Product,Customers.CustomerName from Customers left join orders on Customers.CustomerID=orders.CustomerID;
select orders.OrderID,Customers.CustomerName,Customers.City from Customers right join orders on Customers.CustomerID=orders.CustomerID;
select orders.OrderID,orders.Product,Customers.CustomerName,Customers.City from Customers cross join orders;
use safna;
select *from Electronicssales;
select A.customer,A.orderid as order1,B.orderid as order2 from Electronicssales A inner join Electronicssales B on A.customer=B.customer and A.orderid<B.orderid;










