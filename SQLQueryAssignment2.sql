CREATE TABLE Employees2 (
    EmployeeID INT PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Email NVARCHAR(100) UNIQUE,
    DepartmentID INT,
    HireDate DATE,
    Salary DECIMAL(10, 2)
);


INSERT INTO Employees2(EmployeeID, FirstName, LastName, Email, DepartmentID, HireDate, Salary)
VALUES 
(1, 'John', 'Smith', 'john.smith@example.com', 101, '2021-06-15', 75000.00),
(2, 'Jane', 'Doe', 'jane.doe@example.com', 102, '2020-03-10', 85000.00),
(3, 'Michael', 'Johnson', 'michael.johnson@example.com', 101, '2019-11-22', 95000.00),
(4, 'Emily', 'Davis', 'emily.davis@example.com', 103, '2022-01-05', 68000.00),
(5, 'William', 'Brown', 'william.brown@example.com', 102, '2018-07-19', 80000.00);


select * from Employees2

-- 1. Write a SQL query to find the names of employees who have a salary higher than the average salary of all employees.
select firstname , lastname, salary from Employees2
where salary > (select AVG(salary) from Employees2)

-- 2. Write a SQL query to list the employee names and their departments for employees who were hired after the oldest employee in the company.
select firstname , lastname ,DepartmentID from Employees2
where hiredate > (select min (hiredate) from Employees2)

--3. Write a SQL query to find the details of the employee(s) with the highest salary.
where Salary = (select max(Salary) from Employees2)

--4 . Write a SQL query to find the names of employees who work in the same department as 'John Smith'.
select firstname , lastname from Employees2
where departmentID = (select DepartmentID from Employees2 where firstname = 'john' and LastName = 'smith')

--5 . Write a SQL query to find the names of employees who do not belong to the department with the highest average salary
    select firstname , lastname from Employees2
    where DepartmentID <> (SELECT TOP 1 DepartmentID
    FROM Employees2
    GROUP BY DepartmentID
    ORDER BY AVG(Salary) DESC)
 




select * from Employees2