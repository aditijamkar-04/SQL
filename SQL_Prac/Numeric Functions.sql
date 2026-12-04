/* Numeric Functions: ABS(),ROUND(),CEILING(),FLOOR()

1. ABS() – Returns the absolute (non-negative) value. - ABS(-50) → 50
  SYNTAX: ABS(number)
2. ROUND() – Rounds a number to specified decimal places. - 	ROUND(125.4567, 2) → 125.46
  SYNTAX: ROUND(number, decimal_places)
3. CEILING() – Rounds a number upwards to the nearest integer. - 	CEILING(12.1) → 13
  SYNTAX: CEILING(number)
4. FLOOR() – Rounds a number downwards to the nearest integer. 	- FLOOR(12.9) → 12
  SYNTAX: FLOOR(number)

*/

/*
Q1. Find the absolute value of -450.

Q2. Round 78.456 upwards to the nearest integer.

Q3. Round 96.789 downwards to the nearest integer.

Q4. Display EmployeeName and Salary, and round each salary to two decimal places using the #Employees table from your ZIP file.

Q5. Find the absolute value of -125.75 and -89.50 in separate output columns.

Q6. Display the result of rounding 456.789 to:
- Two decimal places.
- One decimal place.
- The nearest whole number.

Q7. Display the result of rounding -15.6 upwards and downwards in separate columns.

Q8. Using #Employees, display EmployeeName, Salary, and salary rounded to the nearest whole number.

Q9. Using #Employees, display EmployeeName, Salary, salary rounded upwards, and salary rounded downwards.

Q10. Round 9876.543 to the nearest ten and nearest hundred. Display both results in separate columns.

Q11. Using #Employees, display EmployeeName, PerformanceScore, and the performance score rounded to two decimal places.

Q12. Using #Employees, display EmployeeName, Salary, and the salary truncated to two decimal places instead of rounded.

*/

--1
SELECT ABS(-450);

--2
SELECT CEILING(78.456);

--3
SELECT FLOOR(96.789);

--4
SELECT Employeename,Salary,ROUND(Salary,2)
   FROM Employees;

--5
SELECT ABS(-125.75) ,ABS(-89.50);

--6
SELECT ROUND(456.789,2),ROUND(456.789,1),ROUND(456.789,0);

--7
SELECT CEILING(-15.6),FLOOR(-15.6);

--8
SELECT Employeename,Salary,ROUND(Salary,0)
   FROM Employees;

--9
SELECT Employeename,Salary,CEILING(Salary),FLOOR(Salary)
   FROM Employees;

--10
SELECT
    ROUND(9876.543,-1) AS NearestTen,
    ROUND(9876.543,-2) AS NearestHundred;

--11
SELECT Employeename,PerformanceScore  ,ROUND(PerformanceScore  ,2)
    FROM Employees;

--12
SELECT Employeename,Salary,ROUND(Salary,2,1)
    FROM Employees;




