create database [SQL Basic Questions]

use [SQL Basic Questions]

create table employees(
EmployeeID INT Primary key,
FirstName Varchar (50),
LastName Varchar (50),
Department Varchar (50),
Salary Decimal (10,2)
);

select * from employees

insert into employees (EmployeeId, FirstName, LastName, Department, Salary) values
(9, 'subham', 'padhi', 'IT', 89999),
(1, 'manoranjan', 'baantia', 'IT', 40000),
(2, 'arpan', 'nayak', 'IT', 50000),
(3, 'Prnjynmit', 'das','IT', 55000),
(4, 'raj' , 'roshan', 'Finance',35000),
(5, 'prabeen','tandi', 'hr', 28000),
(6, 'sonu', 'sambit', 'hr', 32000),
(7, 'jitua', 'das', 'finance', 38000),
(8, 'bicky', 'dash', 'finance', 45999);



--1) How do you select all columns from the Employees table?
select * from employees

--2) How do you select only the FirstName and Last Name columns from the Employees table?
select Firstname ,lastname from employees

--3) How do you find all employees who work in the 'IT' department?
select * from employees where department = 'it'
--or
select * from employees where department like 'it'


--4) How do you select employees with a salary greater than 70,000?

select * from employees where Salary > 70000
--5) How do you sort the results by Last Name in ascending order?
select * from employees order by lastname asc
--or
select * from employees order by lastname 

--6) How do you select distinct departments from the Employees table?
select distinct department from employees

--7) How do you count the number of employees in each department?
select department ,count(*) [number of employee] from employees
group by Department

--8) How do you find the maximum salary in the Employees table?
select max(salary) from employees

--9) How do you find the average salary of employees in the 'Finance' department?

select avg(salary) [finance average]from employees
where Department = 'finance'
--10) How do you select employees whose last name starts with 'd'?
select * from employees
where lastname like 'd%'