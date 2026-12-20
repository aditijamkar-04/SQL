/* Group – SQL Joins:

1. What is a JOIN?
A JOIN is used to combine records from two or more tables based on a related column between them.

2. INNER JOIN
Definition: INNER JOIN returns only the records that have matching values in both tables.
Syntax:
SELECT
    Columns
FROM Table1
INNER JOIN Table2
    ON Table1.Column = Table2.Column;
Example:
SELECT
    Employees.EmployeeID,
    Employees.EmployeeName,
    Departments.DepartmentName
FROM Employees
INNER JOIN Departments
    ON Employees.DeptID = Departments.DeptID;

3. EQUI JOIN
Definition: EQUI JOIN is a join in which the matching condition uses the equality operator (=).
It is commonly implemented using INNER JOIN.
Example
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
INNER JOIN Departments D
    ON E.DeptID = D.DeptID;

4. NON-EQUI JOIN
Definition: NON-EQUI JOIN uses comparison operators other than equality to match records.
Examples of operators:
>, <, >=, <=, BETWEEN
EX:
SELECT
    E.EmployeeName,
    E.Salary,
    G.Grade
FROM Employees E
INNER JOIN SalaryGrades G
    ON E.Salary BETWEEN G.MinSalary AND G.MaxSalary;

5. SELF JOIN
Definition: SELF JOIN means joining a table with itself.
EX:
SELECT
    E.EmployeeName AS Employee,
    M.EmployeeName AS Manager
FROM Employees E
INNER JOIN Employees M
    ON E.ManagerID = M.EmployeeID;

6. OUTER JOIN
OUTER JOIN returns matching records along with some or all non-matching records, depending on the type of join.

A. LEFT OUTER JOIN
Definition: Returns all records from the LEFT table and matching records from the RIGHT table.
If no matching record exists in the RIGHT table, it returns NULL for the RIGHT table's columns.
Syntax
SELECT Columns
FROM Table1
LEFT OUTER JOIN Table2
    ON Table1.Column = Table2.Column;
Example
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
LEFT OUTER JOIN Departments D
    ON E.DeptID = D.DeptID;

B. RIGHT OUTER JOIN
Definition: Returns all records from the RIGHT table and matching records from the LEFT table.
If no matching record exists in the LEFT table, it returns NULL for the LEFT table's columns.
Example
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
RIGHT OUTER JOIN Departments D
    ON E.DeptID = D.DeptID;

C. FULL OUTER JOIN
Definition: Returns all records from both tables.
Example
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
FULL OUTER JOIN Departments D
    ON E.DeptID = D.DeptID;

7. CROSS JOIN
Definition: CROSS JOIN returns the Cartesian product of two tables.
It combines every record from the first table with every record from the second table.
Syntax
SELECT Columns
FROM Table1
CROSS JOIN Table2;
EX:
SELECT
    C.Color,
    S.Size
FROM Colors C
CROSS JOIN Sizes S;

8. GROUP BY with JOIN
Definition: GROUP BY with JOIN combines data from multiple tables and then groups the combined records to calculate aggregate results.

Syntax
SELECT
    Column1,
    Column2,
    AGGREGATE_FUNCTION(Column)
FROM Table1
INNER JOIN Table2
    ON JoinCondition
WHERE Condition
GROUP BY Column1, Column2
HAVING AggregateCondition
ORDER BY Column ASC;
EX:
SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS TotalEmployees
FROM Employees E
INNER JOIN Departments D
    ON E.DeptID = D.DeptID
GROUP BY D.DepartmentName;

*/

/*

Use these tables:
Employees:
EmployeeID, EmployeeName, Salary, Bonus, DeptID, ManagerID, PerformanceScore
Departments:
DeptID, DepartmentName
SalaryGrades:
Grade, MinSalary, MaxSalary
Colors:
ColorID, ColorName
Sizes:
SizeID, SizeName
Use the sample employee and department data from our lesson. You can add suitable records to the other tables where needed.

Basic Level – 3 Questions
Q1. Display employee names along with their respective department names. Only include employees whose department information is available.

Q2. Display all employees along with their department names. Employees without department information must also appear.

Q3. Display all department names along with employee names. Departments without employees must also appear.

Intermediate Level – 4 Questions
Q4. Display all employees and all departments, including records that do not have matching information.

Q5. Display each employee's name along with their manager's name. Do not display employees who do not have a manager.

Q6. Display employee names, salaries, and their corresponding salary grades based on the minimum and maximum salary ranges.

Q7. Generate every possible combination of the available colors and sizes.

Advanced Level – 5 Questions
Q8. Display each department name and the total number of employees belonging to it. Include departments that currently have no employees.

Q9. Calculate the total salary paid by each department. Display only departments where the total salary exceeds 50000, in descending order of total salary.

Q10. Display department names and average employee salaries. Consider only employees earning more than 30000 and display departments whose average salary exceeds 40000.

Q11. Display each manager's name and the number of employees reporting directly to that manager. Display only managers having at least two employees reporting to them.

Q12. Display department names, total employees, highest salary, and average salary. Include departments with no employees and sort the result by total employees in descending order.

*/

--1
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
INNER JOIN Departments D
    ON E.DeptID = D.DeptID;

--2
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
LEFT OUTER JOIN Departments D
    ON E.DeptID = D.DeptID;

--3
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
RIGHT OUTER JOIN Departments D
    ON E.DeptID = D.DeptID;

--4
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
FULL OUTER JOIN Departments D
    ON E.DeptID = D.DeptID;

--5
SELECT
    E.EmployeeName AS Employee,
    M.EmployeeName AS Manager
FROM Employees E
INNER JOIN Employees M
    ON E.ManagerID = M.EmployeeID;

--6
SELECT
    E.EmployeeName,
    E.Salary,
    G.Grade
FROM Employees E
INNER JOIN SalaryGrades G
    ON E.Salary BETWEEN G.MinSalary AND G.MaxSalary;

--7
SELECT
    C.ColorName,
    S.SizeName
FROM Colors C
CROSS JOIN Sizes S;

--8
SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS TotalEmployees
FROM Departments D
LEFT JOIN Employees E
    ON D.DeptID = E.DeptID
GROUP BY D.DepartmentName;

--9
SELECT
    D.DepartmentName,
    SUM(E.Salary) AS TotalSalary
FROM Departments D
INNER JOIN Employees E
    ON D.DeptID = E.DeptID
GROUP BY D.DepartmentName
HAVING SUM(E.Salary) > 50000
ORDER BY TotalSalary DESC;

--10
SELECT
    D.DepartmentName,
    AVG(E.Salary) AS AverageSalary
FROM Departments D
INNER JOIN Employees E
    ON D.DeptID = E.DeptID
WHERE E.Salary > 30000
GROUP BY D.DepartmentName
HAVING AVG(E.Salary) > 40000;

--11
SELECT
    M.EmployeeName AS ManagerName,
    COUNT(E.EmployeeID) AS TotalEmployees
FROM Employees M
INNER JOIN Employees E
    ON M.EmployeeID = E.ManagerID
GROUP BY M.EmployeeID, M.EmployeeName
HAVING COUNT(E.EmployeeID) >= 2;

--12
SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS TotalEmployees,
    MAX(E.Salary) AS HighestSalary,
    AVG(E.Salary) AS AverageSalary
FROM Departments D
LEFT JOIN Employees E
    ON D.DeptID = E.DeptID
GROUP BY D.DeptID, D.DepartmentName
ORDER BY TotalEmployees DESC;

