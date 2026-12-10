use [SQL Basic Questions]

create table Employees (
employeeId INT Primary key,
FirstName varchar (50),
LastName varchar (50),
Department varchar(50),
salary decimal(10,2)
);

select * from Employees

insert into Employees(employeeId, FirstName,LastName,Department,salary) values
(1, 'sagarrr', 'duutta', 'HR', 55000.00),
(2, 'dev', 'lenka', 'IT', 75000.00),
(3, 'Ely', 'sahoo', 'Finance', 65000.00),
(4, 'Milu', 'pop', 'IT', 80000.00),
(5, 'Subha', 'sas', 'HR', 60000.00),
(6, 'Abhi', 'pradhan', 'Finance', 70000.00),
(7, 'sujit', 'Goud', 'IT', 72000.00),
(8, 'Abinash', 'dash', 'HR', 58000.00),
(9, 'sib', 'sundar', 'Finance', 67000.00),
(10, 'Jilu', 'dev', 'IT', 81000.00);


select * from Employees

--1. How do you select employees who work in the 'IT' department and have a salary greater than 75,000?
select * from Employees where Department like 'it' and salary >= 75000

--2. How do you find employees who work in the 'HR' department or have a salary less than 60,000?

select * from Employees where Department in ('hr') and salary < 60000
--3. How do you select employees who do not work in the 'Finance' department?
select * from Employees where Department not in ('finance')
--ors
select * from Employees where not Department ='finance'


--4. How do you find employees whose salary is between 60,000 and 70,000 and who work in the 'Finance' department?
select * from employees where salary between 60000 and 70000 and Department like 'finance'

--5. How do you find employees who work in the 'IT' department and do not have a salary greater than 80,000?
select * from Employees where department ='it' and salary <=80000
--or
select * from Employees where Department in ('finance') and not salary >= 80000


--6. How do you find employees who work in the 'HR' or 'Finance' departments and have a salary greater than 65,000?

select * from Employees where (Department = 'hr' or Department ='finance') and salary > 65000
--or
select * from Employees where (Department in ('finance') or Department in ('hr')) and salary > 65000
--or 
select * from Employees where (Department in ('hr' ,'finance')) and salary > 65000
--7. How do you select employees whose last name starts with 'D' and do not work in the 'HR' department?
select * from Employees where lastname like 'D%' and department not like 'hr'  

--8. How do you find employees who do not work in the 'IT' department and have a salary greater than 70,000?
select * from Employees where department not like 'it' and salary >= 70000

--9. How do you select employees who work in the 'finance' department and either have a salary greater 
--than 55,000 or have the first name 'abhi'?

select * from employees where (salary > 55000 or firstname = 'abhi') and department like 'finance'


--10. How do you find employees who do not work in the 'HR' or 'IT' departments?
select * from Employees where Department not in ('hr' ,'it')
