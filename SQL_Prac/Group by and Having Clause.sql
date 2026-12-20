/* GROUP BY (Single & Multiple Columns) and HAVING:

1. What is GROUP BY?
GROUP BY is used to arrange rows into groups based on one or more columns.
It is commonly used with aggregate functions such as:
- COUNT() – Counts records.
- SUM() – Calculates total.
- AVG() – Calculates average.
- MIN() – Finds minimum value.
- MAX() – Finds maximum value.

Syntax:
SELECT ColumnName, AggregateFunction(ColumnName)
FROM TableName
GROUP BY ColumnName;
-- GROUP BY with Multiple Columns: 
SELECT
    Column1,
    Column2,
    AggregateFunction(Column3)
FROM TableName
GROUP BY Column1, Column2;
EX:
SELECT
    DeptID,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DeptID;
-- GROUP BY with Multiple Columns: 
SELECT
    DeptID,
    PerformanceScore,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DeptID, PerformanceScore;

2. What is HAVING?
HAVING is used to filter groups after they have been created.
Simple difference:
- WHERE filters individual rows.
- HAVING filters groups.

Syntax:
SELECT ColumnName, AggregateFunction(ColumnName)
FROM TableName
GROUP BY ColumnName
HAVING Condition;
EX:
SELECT
    DeptID,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DeptID
HAVING COUNT(*) > 3;

*/

/*

Use Employees table:
EmployeeID, EmployeeName, Salary, Bonus, DeptID, PerformanceScore

Basic Level – 3 Questions
Q1. Find the total number of employees working in each department.

Q2. Calculate the total salary paid by each department.

Q3. Find the highest salary and lowest salary in each department.

Intermediate Level – 4 Questions
Q4. Calculate the average salary for each department.

Q5. Find the total number of employees for each combination of department and performance score.

Q6. Display departments that have more than 3 employees.

Q7. Display departments whose average salary is greater than 40000.

Advanced Level – 5 Questions
Q8. Find the total salary and average salary for each combination of department and performance score.

Q9. Find departments where the total salary is greater than 100000. Display the departments in descending order of total salary.

Q10. Consider only employees earning more than 30000. Among those employees, display departments whose average salary is greater than 40000.

Q11. Find departments where the total bonus is greater than 10000. Display the department ID, total bonus, and number of employees.

Q12. Find departments having at least 2 employees whose performance score is 80 or above. Display the department ID and qualifying employee count, sorted by qualifying employee count in descending order.

*/

--1
SELECT
    DeptID,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DeptID;

--2
SELECT
    DeptID,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DeptID;

--3
SELECT
    DeptID,
    MAX(Salary) AS HighestSalary,
    MIN(Salary) AS LowestSalary
FROM Employees
GROUP BY DeptID;

--4
SELECT
    DeptID,
    Avg(Salary) AS AvgSal
FROM Employees
GROUP BY DeptID;

--5
SELECT
    DeptID,
    PerformanceScore,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DeptID, PerformanceScore;

--6
SELECT
    DeptID,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DeptID
HAVING COUNT(*) > 3;

--7
SELECT
    DeptID,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY DeptID
HAVING AVG(Salary) > 40000;

--8
SELECT
    DeptID,
    PerformanceScore,
    SUM(Salary) AS TotalSalary,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY
    DeptID,
    PerformanceScore;

--9
SELECT
    DeptID,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DeptID
HAVING SUM(Salary) > 100000
ORDER BY TotalSalary DESC;

--10
SELECT
    DeptID,
    AVG(Salary) AS AverageSalary
FROM Employees
WHERE Salary > 30000
GROUP BY DeptID
HAVING AVG(Salary) > 40000;

--11
SELECT
    DeptID,
    SUM(Bonus) AS TotalBonus,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DeptID
HAVING SUM(Bonus) > 10000;

--12
SELECT
    DeptID,
    COUNT(*) AS QualifyingEmployees
FROM Employees
WHERE PerformanceScore >= 80
GROUP BY DeptID
HAVING COUNT(*) >= 2
ORDER BY QualifyingEmployees DESC;
