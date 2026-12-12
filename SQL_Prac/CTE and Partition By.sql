/* CTE and PARTITION BY

1. Offset: Understand the difference between 0 and 1.
2. Ordering: ASC means ascending; DESC means descending.
3. PARTITION BY: Must be inside OVER().
4. CTE: Use it when you need to filter the result of a window function.

1. CTE (Common Table Expression)
A CTE is a temporary named result set that you can use within a single SQL statement.
  Syntax: WITH CTE_Name AS
  (
    SELECT column1, column2
    FROM TableName
  )
  SELECT *
  FROM CTE_Name;

2. PARTITION BY
PARTITION BY divides rows into separate groups for window calculations.
  EX: SELECT
    EmployeeName,
    DeptID,
    Salary,
    RANK() OVER (
        PARTITION BY DeptID
        ORDER BY Salary DESC
    ) AS Salary_Rank
  FROM Employees;

*/

/*

Basic – 3 Questions
Q1. Display employee names, salaries, and a sequential number for each employee. The numbering should restart for every department, with the highest salary receiving number 1.

Q2. Display employee names, department IDs, and salary rankings. Employees with equal salaries should receive the same rank, and the next rank should be skipped. Rankings should restart for each department.

Q3. Display employees whose salary is greater than ₹50,000. First prepare the employee details in a named temporary query result, then retrieve the matching employees from it.
Intermediate – 4 Questions
Q4. Display the two highest-paid employees from each department. If multiple employees share the same salary, include all employees with that salary.

Q5. Display employees whose salary is greater than the salary of the employee who joined immediately before them in the same department.

Q6. Display the employee with the earliest joining date in each department.

Q7. Display employees whose salary is greater than the average salary of their respective departments.
Advanced – 5 Questions
Q8. Display the second-highest distinct salary earner from each department. Include all employees who share that salary.

Q9. Display the top 25% of employees based on salary within each department. Use four approximately equal groups.

Q10. Display employees whose salary is lower than the salary of the employee who joined immediately after them in the same department.

Q11. Display each department's employees with their salary, department-wise average salary, and difference between individual salary and department average.

Q12. Display the top three distinct salary levels in each department, including all employees belonging to those salary levels.

*/

--1
WITH Dept AS
(
    SELECT EmployeeName, Salary, DeptID,
           ROW_NUMBER() OVER (
               PARTITION BY DeptID
               ORDER BY Salary DESC
           ) AS SeqNo
    FROM Employees
)
SELECT *
FROM Dept;

--2
WITH Dept AS
(
    SELECT EmployeeName,DeptID,
           RANK() OVER (
               PARTITION BY DeptID
               ORDER BY Salary DESC
           ) AS SeqNo
    FROM Employees
)
SELECT *
FROM Dept;

--3
WITH temporary_query_result AS
(
    SELECT EmployeeName,
           Salary
    FROM Employees
)
SELECT *
FROM temporary_query_result
  WHERE Salary>50000;

--4
WITH Dept AS
(
    SELECT EmployeeName, Salary, DeptID,
           DENSE_RANK() OVER (
               PARTITION BY DeptID
               ORDER BY Salary DESC
           ) AS Salary_Rank
    FROM Employees
)
SELECT *
FROM Dept
WHERE Salary_Rank <= 2;

--5
WITH Dept AS
(
    SELECT
        EmployeeName,
        Salary,
        DeptID,
        LAG(Salary) OVER (
            PARTITION BY DeptID
            ORDER BY JoiningDate ASC
        ) AS Previous_Salary
    FROM Employees
)
SELECT *
FROM Dept
WHERE Salary > Previous_Salary;

--6
WITH Dept AS
(
    SELECT
        EmployeeName,
        Salary,
        DeptID,
        ROW_NUMBER() OVER (
            PARTITION BY DeptID
            ORDER BY JoiningDate ASC
        ) AS Earliest_Dept
    FROM Employees
)
SELECT *
FROM Dept
WHERE Earliest_Dept = 1;

--7
WITH Dept AS
(
    SELECT
        EmployeeName,
        Salary,
        DeptID,
        AVG(Salary) OVER (
            PARTITION BY DeptID
        ) AS Avg_Sal
    FROM Employees
)
SELECT *
FROM Dept
WHERE Salary>Avg_Sal;

--8
WITH Dept AS
(
    SELECT EmployeeName, Salary, DeptID,
           DENSE_RANK() OVER (
               PARTITION BY DeptID
               ORDER BY Salary DESC
           ) AS Salary_Rank
    FROM Employees
)
SELECT *
FROM Dept
WHERE Salary_Rank = 2;

--9
WITH Dept AS
(
    SELECT EmployeeName, Salary, DeptID,
           NTILE(4) OVER (
               PARTITION BY DeptID
               ORDER BY Salary DESC
           ) AS Salary_Group
    FROM Employees
)
SELECT *
FROM Dept
WHERE Salary_Group =1;

--10
WITH Dept AS
(
    SELECT
        EmployeeName,
        Salary,
        DeptID,
        LEAD(Salary) OVER (
            PARTITION BY DeptID
            ORDER BY JoiningDate ASC
        ) AS After_Emp_Sal
    FROM Employees
)
SELECT *
FROM Dept
WHERE Salary < After_Emp_Sal;

--11
WITH Dept AS
(
    SELECT
        EmployeeName,
        DeptID,
        Salary,
        AVG(Salary) OVER (
            PARTITION BY DeptID
        ) AS Dept_Avg_Salary,

        Salary - AVG(Salary) OVER (
            PARTITION BY DeptID
        ) AS Salary_Difference

    FROM Employees
)
SELECT *
FROM Dept;

--12
WITH Dept AS
(
    SELECT EmployeeName, Salary, DeptID,
           DENSE_RANK() OVER (
               PARTITION BY DeptID
               ORDER BY Salary DESC
           ) AS Salary_level
    FROM Employees
)
SELECT *
FROM Dept
WHERE Salary_level <= 3
