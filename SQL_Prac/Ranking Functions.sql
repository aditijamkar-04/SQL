/* Ranking Functions: ROW_NUMBER(), RANK(), DENSE_RANK()

1. ROW_NUMBER() assigns a unique sequential number to every row based on the specified order.
  Syntax: ROW_NUMBER() OVER (ORDER BY column_name)
  EX: SELECT
    EmployeeName,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS Row_Num
FROM Employees;

2. RANK() assigns the same rank to rows with equal values. However, it skips the next rank after a tie.
  Synatx: RANK() OVER (ORDER BY column_name DESC)
  EX: SELECT
    EmployeeName,
    Salary,
    RANK() OVER (ORDER BY Salary DESC) AS Employee_Rank
FROM Employees;

3. DENSE_RANK() assigns the same rank to rows with equal values but does not skip the next rank.
  Syntax:DENSE_RANK() OVER (ORDER BY column_name DESC)
  EX:SELECT
    EmployeeName,
    Salary,
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS Dense_Rank
FROM Employees;


Q1. What is a Window Function?
A window function performs calculations across a set of related rows without reducing the number of rows returned.

Q2. What is the difference between RANK() and DENSE_RANK()?
RANK() skips the next rank after tied values, whereas DENSE_RANK() does not skip ranks.

Q3. Can ROW_NUMBER() assign the same number to two rows?
No. It assigns a unique sequential number to each row within its window partition. For predictable ordering, use a unique tie-breaker in ORDER BY.
*/

/*
1. ORDER BY
Controls the sorting order inside the window.
ORDER BY Salary DESC

2. PARTITION BY
Divides records into groups and restarts ranking for each group.
PARTITION BY DepartmentID

3. CTE (Common Table Expression)
Allows you to calculate a window function first and filter its result in the outer query.
WITH CTE AS (...)
SELECT *
FROM CTE
WHERE Row_Num <= 3;

*/

/*

Q1. Display EmployeeName and Salary. Assign a unique sequential row number based on Salary in descending order.

Q2. Display EmployeeName and Salary. Assign ranks based on Salary in descending order.

Q3. Display EmployeeName and Salary. Assign dense ranks based on Salary in descending order.

Q4. Display EmployeeName, DepartmentID, and Salary. Assign a unique row number to employees within each department, ordering by Salary in descending order.

Q5. Display EmployeeName and PerformanceScore. Assign ranks based on PerformanceScore in descending order.

Q6. Display EmployeeName, Salary, and a dense rank based on Salary in ascending order.

Q7. Display EmployeeName, DepartmentID, and Salary. Assign ranks separately within each department based on Salary in descending order.

Q8. Display the top 3 employees based on Salary using ROW_NUMBER().

Q9. Display employees who have the second-highest distinct Salary using DENSE_RANK().

Q10. Display EmployeeName, Salary, and Rank. Find employees whose salary rank is less than or equal to 3 using RANK().

Q11. Assign a unique row number to employees within each department based on their JoiningDate in ascending order.

Q12. Find the top 2 highest-paid employees from each department using DENSE_RANK().

*/

--1
SELECT
    EmployeeName,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS Row_Num
FROM Employees;

--2
SELECT Employeename,Salary,RANK() OVER (ORDER BY Salary DESC)
FROM Employees;

--3
SELECT Employeename,Salary,DENSE_RANK() OVER (ORDER BY Salary DESC)
FROM Employees;

--4
SELECT
    EmployeeName,
    DepartmentID,
    Salary,
    ROW_NUMBER() OVER (
        PARTITION BY DepartmentID
        ORDER BY Salary DESC
    ) AS Row_Num
FROM Employees;

--5
SELECT Employeename,PerformanceScore,RANK() OVER (ORDER BY PerformanceScore DESC)
FROM Employees;

--6
SELECT
    EmployeeName,
    DepartmentID,
    Salary,
    RANK() OVER (
        PARTITION BY DepartmentID
        ORDER BY Salary DESC
    ) AS Employee_Rank
FROM Employees;

--7
SELECT Employeename,DeptID,Salary,RANK() OVER (ORDER BY Salary DESC)
FROM Employees;

--8
WITH RankedEmployees AS
(
    SELECT
        EmployeeName,
        Salary,
        ROW_NUMBER() OVER (ORDER BY Salary DESC) AS Row_Num
    FROM Employees
)
SELECT *
FROM RankedEmployees
WHERE Row_Num <= 3;

--9
WITH RankedEmployees AS
(
    SELECT
        EmployeeName,
        Salary,
        DENSE_RANK() OVER (ORDER BY Salary DESC) AS Salary_Rank
    FROM Employees
)
SELECT *
FROM RankedEmployees
WHERE Salary_Rank = 2;

--10
WITH RankedEmployees AS
(
    SELECT
        EmployeeName,
        Salary,
        RANK() OVER (ORDER BY Salary DESC) AS Salary_Rank
    FROM Employees
)
SELECT *
FROM RankedEmployees
WHERE Salary_Rank <= 3;

--11
SELECT
    EmployeeName,
    DepartmentID,
    JoiningDate,
    ROW_NUMBER() OVER (
        PARTITION BY DepartmentID
        ORDER BY JoiningDate ASC
    ) AS Row_Num
FROM Employees;

--12
WITH RankedEmployees AS
(
    SELECT
        EmployeeName,
        DepartmentID,
        Salary,
        DENSE_RANK() OVER (
            PARTITION BY DepartmentID
            ORDER BY Salary DESC
        ) AS Salary_Rank
    FROM Employees
)
SELECT *
FROM RankedEmployees
WHERE Salary_Rank <= 2;
