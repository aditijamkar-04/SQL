/* Numeric Functions: POWER(), SQRT(), EXP()

1. POWER(): Raises a number to a specified power. 
It multiplies a number by itself a specified number of times.
  Syntax: POWER(number, power)
  EX: SELECT POWER(2,3);  -- 8 
      SELECT POWER(5,2);  -- 25
      SELECT POWER(3,4);  -- 81

2. SQRT(): Returns the square root of a number.
It finds the number that, when multiplied by itself, gives the original number.
  Syntax: SQRT(number)
  EX: SELECT SQRT(25);   -- 5
      SELECT SQRT(144);  -- 12
      SELECT SQRT(225);  -- 15

3. EXP(): Returns e raised to the specified power.
Here, e is a mathematical constant approximately equal to 2.71828.
  Syntax: EXP(number)
  EX: SELECT EXP(1);
      SELECT EXP(2);
      SELECT EXP(3);

*/

/*
Q1. Calculate 2 raised to the power of 5.

Q2. Find the square root of 196.

Q3. Calculate the value of e raised to the power of 1.

Q4. Calculate 5 raised to the power of 3 and 4 raised to the power of 2 in separate columns.

Q5. Find the square roots of 625 and 1024 in separate columns.

Q6. Calculate the values of e raised to the powers of 2 and 3 in separate columns.

Q7. Display the following calculations in separate columns:
- 3 raised to the power of 4.
- Square root of 729.
- e raised to the power of 2.

Q8. Using #Employees, display EmployeeName, Salary, and the square of each employee's salary.

Q9. Using #Employees, display EmployeeName, PerformanceScore, and the square of each performance score.

Q10. Using #Employees, display EmployeeName, Salary, and the square root of each salary.

Q11. Calculate the square root of the total of 144 and 256. Display the result in one column.

Q12. Display the following three calculations in separate columns:
- 10 raised to the power of 3.
- Square root of 2025.
- e raised to the power of 4.

*/

--1
SELECT POWER(2,5);

--2
SELECT SQRT(196);

--3
SELECT EXP(1);

--4
SELECT POWER(5,3), POWER(4,2);

--5
SELECT SQRT(625),SQRT(1024);

--6
SELECT EXP(2),EXP(3);

--7
SELECT POWER(3,4),SQRT(729),EXP(2);

--8
SELECT EmployeeName, Salary ,POWER(Salary,2) 
  FROM Employees;

--9
SELECT EmployeeName, PerformanceScore ,POWER(PerformanceScore,2) 
  FROM Employees;

--10
SELECT EmployeeName, Salary,SQRT(Salary) 
  FROM Employees;

--11
SELECT SQRT(144+256);

--12
SELECT POWER(10,3),SQRT(2025),EXP(4);



