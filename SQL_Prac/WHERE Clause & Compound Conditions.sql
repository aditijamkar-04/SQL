/* Group 2 – WHERE Clause & Compound Conditions:

1. What is the WHERE clause?
The WHERE clause is used to filter records based on a specified condition.
Syntax:
SELECT column_names
FROM table_name
WHERE condition;
EX:
SELECT *
FROM Employees
WHERE Salary > 30000;

2. Compound conditions:

A. AND
AND returns records only when all conditions are TRUE.
EX: 
SELECT *
FROM Employees
WHERE Salary > 30000
AND DeptID = 1;

B. OR
OR returns records when at least one condition is TRUE.
EX: 
SELECT *
FROM Employees
WHERE DeptID = 1
OR DeptID = 3;

C. NOT
NOT reverses a condition.
EX:
SELECT *
FROM Employees
WHERE NOT DeptID = 2;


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
1. Display all employees whose salary is greater than ₹40,000.

2. Display employees who belong to department 2.

3. Display employees whose performance score is less than 80.
Intermediate – 4 Questions
4. Display employees whose salary is greater than ₹30,000 and whose department ID is 1.

5. Display employees who belong to department 2 or department 3.

6. Display employees whose salary is greater than or equal to ₹40,000 and whose performance score is greater than 85.

7. Display employees whose salary is not equal to ₹30,000.
Advanced – 5 Questions
8. Display employees whose salary is greater than ₹30,000 but less than ₹55,000.

9. Display employees who belong to department 1 or department 3 and have a performance score greater than 90.

10. Display employees who do not belong to department 2 and whose salary is greater than ₹30,000.

11. Display employees whose salary is greater than ₹40,000 or whose performance score is greater than 90, but exclude employees from department 3.

12. Display employees who belong to department 1 or 2, have a salary greater than ₹25,000, and have a performance score greater than or equal to 80.

*/

--1
SELECT * FROM Employees
WHERE Salary > 40000;

--2
SELECT * FROM Employees
WHERE DeptID=2;

--3
SELECT * FROM Employees
WHERE PerformanceScore<80;

--4
SELECT * FROM Employees
WHERE Salary >30000 AND DeptID=1;

--5
SELECT * FROM Employees
WHERE DeptID=2 OR DeptID =3;

--6
SELECT * FROM Employees
WHERE Salary>=40000 AND PerformanceScore>85;

--7
SELECT * FROM Employees
WHERE Salary<>30000;

--8
SELECT * FROM Employees
WHERE Salary>30000 and Salary<55000;

--9
SELECT * FROM Employees
WHERE (DeptID=1 OR DeptID=3)
  AND PerformanceScore>90;

--10
SELECT * FROM Employees
WHERE DeptID<>2 AND Salary>30000;

--11
SELECT *
FROM Employees
WHERE (Salary > 40000 OR PerformanceScore > 90)
AND NOT (DeptID = 3);

--12
SELECT * FROM Employees
WHERE (DeptID=1 OR DeptID=2)
  AND Salary>25000 AND PerformanceScore>=80;

