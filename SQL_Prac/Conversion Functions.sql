/* Conversion Functions: CAST(), CONVERT(),TRY_CAST(), TRY_CONVERT()

1. CAST(): CAST() is used to convert a value from one data type to another data type.
  Syntax: CAST(expression AS data_type)
  EX: SELECT CAST(100 AS VARCHAR(10)) AS Result;        ---> 100 (INT to VARCHAR)
  EX: SELECT CAST('45000' AS INT) + 5000 AS TotalSalary;

2. CONVERT(): Converts a value from one data type to another. 
It also supports a style parameter, especially useful for date formatting.
  Syntax: CONVERT(data_type, expression, style)
  EX: SELECT CONVERT(VARCHAR(10), GETDATE(), 105) AS Result;    ---> 10-12-2026
      Here, style 105 represents the dd-mm-yyyy date format.

3. TRY_CAST(): Converts a value into another data type. 
If conversion fails, it returns NULL instead of an error.
  Syntax: TRY_CAST(expression AS data_type)
  EX: SELECT TRY_CAST('ABC' AS INT) AS Result;       -->NULL

4. TRY_CONVERT(): Similar to TRY_CAST(). 
It attempts data type conversion and returns NULL if conversion fails. It also supports a style parameter.
  Syntax: TRY_CONVERT(data_type, expression, style)
  EX: SELECT TRY_CONVERT(INT, 'ABC') AS Result;

*/

/*

Q1. Convert the integer value 500 into VARCHAR(10) using a conversion function.

Q2. Convert the string '2500' into the INT data type.

Q3. Convert the decimal value 125.75 into INT. Display the result with the alias Converted_Value.

Q4. Display EmployeeName and Salary. Convert the Salary column into VARCHAR(20).

Q5. Convert the current date into VARCHAR(10) using the format dd-mm-yyyy.

Q6. Try converting the string 'ABC123' into an integer. The query should return NULL instead of an error.

Q7. Display EmployeeName and Bonus. Convert Bonus into INT using a safe conversion function.

Q8. Convert the string '15-08-2026' into the DATE data type using the appropriate style code.

Q9. Display EmployeeName, Salary, and Salary as VARCHAR(20). Name the converted column Salary_Text.

Q10. Try converting the string '2026-12-10' into DATE using a conversion function that supports a style parameter.

Q11. Display the following three values in separate columns:
- '100' converted into INT.
- '250.75' converted into DECIMAL(10,2).
- 'ABC' safely converted into INT.

Q12. Display EmployeeName and Bonus. If Bonus contains invalid text, return NULL instead of an error while converting it into INT. (Assume Bonus is stored as VARCHAR.)

*/

--1
SELECT CAST(500 AS VARCHAR(10));

--2
SELECT CAST('2500' AS INT);

--3
SELECT CAST(125.75 AS INT) AS Converted_Value;

--4
SELECT Employeename,Salary,CAST(Salary AS VARCHAR(20))
FROM Employees;

--5
SELECT CONVERT(VARCHAR(10), GETDATE(), 105);

--6
SELECT TRY_CAST('ABC123' AS INT);

--7
SELECT Employeename ,Bonus, TRY_CAST(Bonus AS INT)
FROM Employees;

--8
SELECT CONVERT(DATE, '15-08-2026', 105);

--9
SELECT Employeename ,Salary ,CAST(Salary AS VARCHAR(20)) AS Salary_Text
  FROM Employees;

--10
SELECT TRY_CONVERT(DATE, '2026-12-10', 23);

--11
SELECT CAST('100' AS INT), CAST('250.75' AS DECIMAL(10,2)), TRY_CAST('ABC' AS INT );

--12
SELECT Employeename ,Bonus, TRY_CAST(Bonus AS INT)
FROM Employees;
