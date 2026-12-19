/* DISTINCT and TOP Clause:

1. DISTINCT – Removing duplicate values
What is DISTINCT?
DISTINCT is used to retrieve only unique values from a column or combination of columns.
Syntax:
SELECT DISTINCT column_name
FROM table_name;
EX:
SELECT DISTINCT DeptID
FROM Employees;

DISTINCT with COUNT():
EX:
SELECT COUNT(DISTINCT DeptID) AS TotalDepartments
FROM Employees;

4. TOP – Retrieving a limited number of records
What is TOP?
TOP is used to retrieve a specified number or percentage of records from a query result.
Syntax:
SELECT TOP (number)
column_names
FROM table_name;
EX:
SELECT TOP (5) *
FROM Employees;

TOP with PERCENT
EX:
SELECT TOP (20) PERCENT *
FROM Employees
ORDER BY Salary DESC;

TOP WITH TIES
EX:
SELECT TOP (3) WITH TIES *
FROM Employees
ORDER BY Salary DESC;

Combining DISTINCT and TOP
EX:
SELECT DISTINCT TOP (2) Salary
FROM Employees
ORDER BY Salary DESC;


Use this Employees table for all questions:
EmployeeID	EmployeeName	Salary	Bonus	DeptID	PerformanceScore
101	        Aditi	        25000	  2000	1	      85
102	        Rahul	        45000	  5000	2	      90
103	        Priya	        35000	  NULL	1	      75
104	        Aman	        55000	  7000	3	      95
105	        Sneha	        30000	  3000	2	      80
106	        Karan	        60000	  8000	3	      88
107	        Neha	        40000	  4000	1	      92
108	        Rohan	        20000	  1000	2	      70
109	        Pooja	        50000	  6000	3	      98
110	        Arjun	        32000	  NULL	1	      65
*/

/*

Basic – 3 Questions
1. Display all unique department IDs.

2. Display all unique salary values.

3. Display only the first five records from the Employees table.
Intermediate – 4 Questions
4. Display the three employees with the highest salaries.

5. Display the four employees with the lowest salaries.

6. Find the total number of unique departments in the company.

7. Display unique combinations of department ID and performance score.
Advanced – 5 Questions
8. Display the top five employees based on performance score, from highest to lowest.

9. Display the top 20% of employees based on salary, from highest to lowest.

10. Display the top three highest salary values without repeating duplicate salary values.

11. Display the top three employees based on salary, including all employees tied with the third employee.

12. Display the top five employees based on salary from highest to lowest. If two employees have the same salary, arrange them by performance score from highest to lowest.

*/

--1
SELECT DISTINCT DeptID
  FROM Employees;

--2
SELECT DISTINCT Salary 
  FROM Employees;

--3
SELECT TOP(5) * 
  FROM Employees;

--4
SELECT TOP(3) * 
  FROM Employees
  ORDER BY Salary DESC;

--5
SELECT TOP(4) *
  FROM Employees
  ORDER BY Salary ASC;

--6
SELECT COUNT(DISTINCT DeptID)  
  FROM Employees;

--7
SELECT DISTINCT DeptID, PerformanceScore
  FROM Employees;

--8
SELECT TOP(5) * 
  FROM Employees
  ORDER BY PerformanceScore DESC;

--9
SELECT TOP(20) PERCENT * 
  FROM Employees
  ORDER BY Salary DESC;

--10
SELECT DISTINCT TOP(3) Salary 
  FROM Employees
  ORDER BY Salary DESC;

--11
SELECT TOP(3) WITH TIES * 
  FROM Employees
  ORDER BY Salary DESC;

--12
SELECT TOP(5) * 
  FROM Employees
  ORDER BY Salary DESC,PerformanceScore DESC;
