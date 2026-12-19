/* Group 3 – ORDER BY and sorting based on multiple conditions:

1. What is ORDER BY?
ORDER BY is used to arrange records in a specific order based on one or more columns.
Syntax:
SELECT column_names
FROM table_name
ORDER BY column_name;
---
ASC – Ascending order (by default)
ASC arranges records from smallest to largest.
DESC – Descending order
DESC arranges records from largest to smallest.


2. Sorting using multiple columns
EX:
SELECT *
FROM Employees
ORDER BY Salary DESC, PerformanceScore DESC;

Remember the execution order:
1. FROM
2. WHERE
3. ORDER BY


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
1. Display all employees arranged by salary from lowest to highest.

2. Display all employees arranged by salary from highest to lowest.

3. Display all employees arranged alphabetically by employee name.
Intermediate – 4 Questions
4. Display employee names and salaries, arranging employees by performance score from highest to lowest.

5. Display all employees arranged by department ID from lowest to highest.

6. Display employees whose salary is greater than ₹30,000, arranging them by salary from highest to lowest.

7. Display all employees arranged by bonus from lowest to highest.
Advanced – 5 Questions
8. Arrange employees by department ID from lowest to highest. Within each department, arrange employees by salary from highest to lowest.

9. Display employees arranged by performance score from highest to lowest. If two employees have the same performance score, arrange them by salary from highest to lowest.

10. Display employees whose salary is greater than ₹25,000, arranged first by department ID from highest to lowest and then by employee name alphabetically.

11. Display employees whose performance score is greater than 80, arranged by salary from lowest to highest and performance score from highest to lowest.

12. Display only employee names and department IDs. Arrange the records by salary from highest to lowest, and if salaries are equal, arrange them by performance score from highest to lowest.

*/

--1
SELECT * FROM Employees
ORDER BY Salary ASC;

--2
SELECT * FROM Employees
ORDER BY Salary DESC;

--3
SELECT * FROM Employees
ORDER BY Employeename ASC;

--4
SELECT EmployeeName,Salary,PerformanceScore FROM Employees
ORDER BY PerformanceScore DESC;

--5
SELECT * FROM Employees
ORDER BY DeptID ASC;

--6
SELECT * FROM Employees
WHERE Salary>30000
ORDER BY Salary DESC;

--7
SELECT * FROM Employees
ORDER BY Bonus ASC;

--8
SELECT * FROM Employees
ORDER BY DeptID ASC, Salary DESC;

--9
SELECT * FROM Employees
ORDER BY PerformanceScore DESC,Salary DESC;

--10
SELECT * FROM Employees
  WHERE Salary >25000
ORDER BY DeptID DESC,Employeename ASC;

--11
SELECT * FROM Employees
  WHERE PerformanceScore >80
ORDER BY Salary ASC,PerformanceScore DESC;

--12
SELECT EmployeeName,DeptID FROM Employees
ORDER BY Salary DESC,PerformanceScore DESC;
