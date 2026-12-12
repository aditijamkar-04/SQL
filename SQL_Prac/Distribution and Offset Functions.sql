/* Distribution and Offset Functions (NTILE(), LAG(), and LEAD())

1. NTILE() divides the rows in an ordered result set into a specified number of approximately equal groups, called buckets.
  Syntax: NTILE(number_of_buckets) OVER (
    ORDER BY column_name)
  EX: SELECT
    EmployeeName,
    Salary,
    NTILE(4) OVER (ORDER BY Salary DESC) AS Salary_Group
    FROM Employees;

2. LAG() retrieves a value from a previous row without using a self-join.
  Syntax: LAG(column_name, offset, default_value)
       OVER (ORDER BY column_name)
  EX: SELECT
    EmployeeName,
    JoiningDate,
    Salary,
    LAG(Salary) OVER (ORDER BY JoiningDate) AS Previous_Salary
    FROM Employees;

3. LEAD() retrieves a value from a following row without using a self-join.
  Syntax: LEAD(column_name, offset, default_value)
  OVER (ORDER BY column_name)
  EX: SELECT
    EmployeeName,
    JoiningDate,
    Salary,
    LEAD(Salary) OVER (ORDER BY JoiningDate) AS Next_Salary
  FROM Employees;


- Offset 0 = Current row.
- Offset 1 = Previous row.


4. LAG() vs LEAD()
This is a common interview question.
LAG()	                                LEAD()
Retrieves a previous row's value	    Retrieves a following row's value
Looks backwards	                      Looks forwards
Useful for historical comparisons	    Useful for future-row comparisons
First row usually returns NULL	      Last row usually returns NULL

*/

/*

1. Display EmployeeName, Salary, and divide employees into 4 salary groups using NTILE().

2. Display EmployeeName, Salary, and the previous employee's salary using LAG(), ordered by JoiningDate ascending.

3. Display EmployeeName, Salary, and the next employee's salary using LEAD(), ordered by JoiningDate ascending.

4. Divide employees into 3 groups based on PerformanceScore, with the highest score in Group 1.

5. Display each employee's salary and the salary of the employee who joined immediately before them. If no previous employee exists, display 0.

6. Display each employee's salary and the salary of the employee who joined immediately after them. If no next employee exists, display 0.

7. Display EmployeeName, DepartmentID, Salary, and the previous employee's salary within the same department, ordered by JoiningDate.

8. Display the top salary group using NTILE(4) and show only employees belonging to Group 1.

9. Display employees whose salary is greater than the previous employee's salary, based on JoiningDate.

10. Display employees whose salary is lower than the next employee's salary, based on JoiningDate.

11. Display each employee's salary, previous salary, and salary difference from the previous employee, ordered by JoiningDate.

12. Divide employees into 4 salary groups separately within each department. Display EmployeeName, DepartmentID, Salary, and the group number.

*/

--1
SELECT EmployeeName, Salary,
       NTILE(4) OVER (ORDER BY Salary DESC) AS Salary_Group
FROM Employees;

--2
SELECT EmployeeName, Salary,
       LAG(Salary) OVER (ORDER BY JoiningDate ASC) AS Previous_Salary
FROM Employees;

--3
SELECT EmployeeName, Salary,
       LEAD(Salary) OVER (ORDER BY JoiningDate ASC) AS Next_Salary
FROM Employees;

--4
SELECT EmployeeName, Salary,
       NTILE(3) OVER (ORDER BY PerformanceScore DESC) AS Performance_Group
FROM Employees;

--5
SELECT EmployeeName, Salary,
       LAG(Salary, 1, 0) OVER (ORDER BY JoiningDate ASC) AS Previous_Salary
FROM Employees;

--6
SELECT EmployeeName, Salary,
       LEAD(Salary, 1, 0) OVER (ORDER BY JoiningDate ASC) AS Next_Salary
FROM Employees;

--7
SELECT EmployeeName, DeptID, Salary,
       LAG(Salary) OVER (
           PARTITION BY DeptID
           ORDER BY JoiningDate ASC
       ) AS Previous_Salary
FROM Employees;

--8
WITH EmployeeGroups AS
(
    SELECT EmployeeName, Salary,
           NTILE(4) OVER (ORDER BY Salary DESC) AS Salary_Group
    FROM Employees
)
SELECT *
FROM EmployeeGroups
WHERE Salary_Group = 1;

--9
WITH EmployeeSalary AS
(
    SELECT EmployeeName, Salary,
           LAG(Salary) OVER (ORDER BY JoiningDate ASC) AS Previous_Salary
    FROM Employees
)
SELECT *
FROM EmployeeSalary
WHERE Salary > Previous_Salary;

--10
WITH EmployeeSalary AS
(
    SELECT EmployeeName, Salary,
           LEAD(Salary) OVER (ORDER BY JoiningDate ASC) AS Next_Salary
    FROM Employees
)
SELECT *
FROM EmployeeSalary
WHERE Salary < Next_Salary;

--11
SELECT EmployeeName, Salary,
       LAG(Salary) OVER (ORDER BY JoiningDate ASC) AS Previous_Salary,
       Salary - LAG(Salary) OVER (ORDER BY JoiningDate ASC) AS SalDiff
FROM Employees;

--12
SELECT EmployeeName, DeptID, Salary,
       NTILE(4) OVER (
           PARTITION BY DeptID
           ORDER BY Salary DESC
       ) AS Salary_Group
FROM Employees;
