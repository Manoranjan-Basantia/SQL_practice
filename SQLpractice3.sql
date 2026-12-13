use [SQL Basic Questions]
--CREATE CUSTOMER TABLE
create table customer (
customerId int primary key,
customerName varchar (50),
country varchar (50)
);

drop table customer
  select* from customer;

insert into customer (customerId, customerName, country)
values
(1, 'manoranjan', 'kendrapara'),
(2, 'arpan', 'bhadrak'),
(3,'bintu', 'jagatsingpur'),
(4, 'bicky', 'koraput'),
(5, 'subham', 'bbsr')

--CREATE ORDER TABLE
CREATE table orders (
orderId int primary key,
customerId int,
orderDate Date,
productId int,
foreign key (customerId) references customer (customerId)
);

insert into orders (orderId , customerId, orderDate, productId)
values
(101, 1, '2024-08-01', 1001),
(102, 1, '2024-08-03', 1002),
(103, 2, '2024-08-04', 1001),
(104, 3, '2024-08-05', 1003),
(105, 5, '2024-08-06', 1004);

select * from orders

-- Create the Products table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10, 2)
);

-- Insert data into Products table
INSERT INTO Products (ProductID, ProductName, Price)
VALUES 
(1001, 'Laptop', 1000),
(1002, 'Smartphone', 700),
(1003, 'Tablet', 500),
(1004, 'Headphones', 200),
(1005, 'Smartwatch', 300);


select * from Products
select * from customer
select * from orders


--1) Write an SQL query to find the names of customers who have placed an order.
select distinct customerName from customer as c
inner join orders as o
on c.customerid = o.customerid

--2) Find the list of customers who have not placed any orders.
select customername from customer as c left join orders as o 
on c.customerid = o.customerId where orderid is null

--3) List all orders along with the product name and price.
select distinct productname , price from Products as p inner join orders as o
on p.ProductID = o.productId

--4) Find the names of customers and their orders, including customers who haven't placed any orders.
select distinct customername, orderId from customer as c left join orders as o 
on c.customerid = o.customerId

--5) Retrieve a list of products that have never been ordered.
select distinct p.ProductID , p.productname  from products as p left join orders as o 
on p.Productid = o.productId where orderid is null

--6) Find the total number of orders placed by each customer.
select customername , count(orderid) [number of orders] from customer as c 
inner join orders as o on c.customerid = o.customerId 
group by customername
--or
select customername,count(orderid) [Number of Orders] from Customer c LEFT join Orders o on c.CustomerID = o.CustomerID
group by customername

--7) Display the customers, the products they've ordered, and the order date. Include customers who haven't placed any orders.

select customername , productname,orderdate from customer as c left join orders as o 
on c.customerId = o.customerId left join products as p on o.productId =p.ProductID

