/* Special Functions (ISNULL() and COALESCE())

1. ISNULL() replaces a NULL value with a specified replacement value.
  Syntax: ISNULL(expression, replacement_value)
  EX: SELECT ISNULL(NULL, 0) AS Result;    ---> 0
  EX: SELECT
    EmployeeName,
    Bonus,
    ISNULL(Bonus, 0) AS Updated_Bonus
  FROM Employees;

2. COALESCE() returns the first non-NULL value from a list of expressions.
  Syntax: COALESCE(expression1, expression2, expression3, ...)
  EX: SELECT COALESCE(NULL, NULL, 100, 200) AS Result;    ---> 100
  EX: SELECT
    EmployeeName,
    COALESCE(Bonus, Salary, 0) AS Available_Amount
  FROM Employees;

*/

/*

Q1. Replace the NULL value with 0 using ISNULL().

Q2. Use COALESCE() to return the first non-NULL value from NULL, NULL, 50, 100.

Q3. Display EmployeeName and Bonus. If Bonus is NULL, display 0.

Q4. Display EmployeeName and Salary. If Salary is NULL, display 0 using ISNULL().

Q5. Display EmployeeName and use COALESCE() to return the first non-NULL value from Bonus, Salary, and 0.

Q6. Use ISNULL() to replace NULL in the following expression with the text 'Not Available':
NULL

Q7. Display EmployeeName and PerformanceScore. If PerformanceScore is NULL, display 1.

Q8. Display EmployeeName and Bonus. Replace NULL Bonus values with 500.

Q9. Display EmployeeName and create a column named Final_Amount. Use COALESCE() to check Bonus, Salary, and finally 1000.

Q10. Write a query using COALESCE() that returns the first non-NULL value from NULL, NULL, NULL, 250, 500.

Q11. Display EmployeeName, Bonus, and Salary. Create a column named Available_Income that returns Bonus if available; otherwise Salary; otherwise 0.

Q12. Write a query that displays EmployeeName and Bonus. Replace NULL Bonus with 0, then display the total of all replaced Bonus values using SUM().

*/

--1
SELECT ISNULL(NULL,0);

--2
SELECT COALESCE(NULL, NULL, 50, 100);

--3
SELECT Employeename,Bonus, ISNULL(Bonus,0)
  FROM Employees;

--4
SELECT Employeename,Salary,ISNULL(Salary,0)
FROM Employees;

--5
SELECT Employeename,COALESCE(Bonus,Salary,0)
FROM Employees;

--6
SELECT ISNULL(NULL, 'Not Available') AS Result;

--7
SELECT Employeename,PerformanceScore,ISNULL(PerformanceScore,1)
FROM Employees;

--8
SELECT Employeename,Bonus, ISNULL(Bonus,500)
  FROM Employees;

--9
SELECT Employeename,COALESCE(Bonus, Salary,1000) AS Final_Amount
  FROM Employees;

--10
SELECT COALESCE(NULL, NULL, NULL, 250, 500);

--11
SELECT Employeename,Bonus,Salary, COALESCE(Bonus,Salary,0) AS Available_Income
  FROM Employees;

--12
SELECT Employeename,Bonus, SUM(ISNULL(Bonus, 0)) AS Total_Bonus
  FROM Employees;
