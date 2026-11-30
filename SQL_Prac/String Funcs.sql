/* String Functions: REPLICATE()

REPLICATE() repeats a character, word, or string a specified number of times.
    Syntax: REPLICATE(string, number_of_times)
        string → the text you want to repeat.
        number_of_times → how many times you want to repeat it.
    EX: SELECT REPLICATE('*', 5) AS Result;     ----> *****
    EX: SELECT REPLICATE('SQL ', 3) AS Result;   ---> SQL SQL SQL 
    EX: SELECT EmployeeName, REPLICATE(EmployeeName, 2) AS RepeatedName  FROM Employees;   ---> RahulRahul

*/

/*

Q1. Display 5 asterisks (*) using REPLICATE().

Q2. Display each employee's name repeated 2 times.

Q3. Display 10 hyphens (-) for every employee.

Q4. Display each employee's name and a pattern of 8 stars beside their name.

Q5. Display each employee's department repeated 3 times.

Q6. Display each employee's name and create a pattern of stars repeated according to the number of characters in their name.

Q7. Display each employee's name followed by 5 equal signs (=).

Q8. Display EmployeeName and a star pattern whose length is equal to the employee's salary divided by 10,000 (whole number).

Q9. Display each employee's name with a masking pattern of stars equal to the number of characters in their name.

Q10. Display EmployeeName and a pattern of # repeated according to the last digit of EmployeeID.

Q11. Display each employee's name and create a pattern where the number of stars is equal to the number of characters in their department.

Q12. Create a report showing EmployeeName, Department, and a visual salary indicator using stars, where one star represents every ₹10,000 in salary.

*/

--1
SELECT REPLICATE('*', 5) AS Asterisks
FROM Employees;

--2
SELECT REPLICATE(EmployeeName, 2)
FROM Employees;

--3
SELECT EmployeeName, REPLICATE('-', 10)
FROM Employees;

--4
SELECT EmployeeName,
       REPLICATE('*', 8) AS StarPattern
FROM Employees;

--5
SELECT REPLICATE(Department, 3)
FROM Employees;

--6
SELECT EmployeeName,
       REPLICATE('*', LEN(EmployeeName)) AS StarPattern
FROM Employees;

--7
SELECT EmployeeName,
       REPLICATE('=', 5)
FROM Employees;

--8
SELECT EmployeeName,
       REPLICATE('*', Salary / 10000) AS StarPattern
FROM Employees;

--9
SELECT EmployeeName,
       REPLICATE('*', LEN(EmployeeName)) AS MaskingPattern
FROM Employees;

--10
SELECT EmployeeName,
       EmployeeID,
       REPLICATE('#', EmployeeID % 10) AS Pattern
FROM Employees;

--11
SELECT EmployeeName,
       Department,
       REPLICATE('*', LEN(Department)) AS Pattern
FROM Employees;

--12
SELECT EmployeeName,
       Department,
       REPLICATE('*', Salary / 10000) AS SalaryIndicator
FROM Employees;

