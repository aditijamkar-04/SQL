/* Date Functions: GETDATE(), DAY(), MONTH(), YEAR()

1. GETDATE() returns the current date and time of the SQL Server system.
  Syntax: SELECT GETDATE();
  EX: SELECT GETDATE() AS CurrentDateTime;      --> 2026-12-07 10:36:25

2. DAY() returns the day number from a given date.
  Syntax: SELECT DAY(date);
  EX: SELECT DAY('2026-12-07') AS DayNumber;    --> 7

3. MONTH() returns the month number from a given date.  
  Syntax: SELECT MONTH(date);
  EX: SELECT MONTH('2026-12-07') AS MonthNumber;     ----> 12

4. YEAR() returns the year from a given date.
  Syntax: SELECT YEAR(date);
  EX: SELECT YEAR('2026-12-07') AS YearNumber;   ---> 2026

*/

/*

Q1. Write a query to display the current system date and time with the column name CurrentDateTime.

Q2. Write a query to extract the day from the date '2026-08-15' and display it as DayNumber.

Q3. Write a query to extract the month and year from the date '2025-11-25' with column names MonthNumber and YearNumber.

Q4. Write a query to display EmployeeName, JoiningDate, and the day of joining for all employees.

Q5. Write a query to display EmployeeName, JoiningDate, and the month number of joining for all employees.

Q6. Write a query to display EmployeeName, JoiningDate, and the joining year for all employees.

Q7. Write a query to display EmployeeName, JoiningDate, day, month, and year separately for all employees.

Q8. Write a query to display employees who joined in the year 2024.

Q9. Write a query to display employees who joined in December.

Q10. Write a query to display employees who joined on the 15th day of any month.

Q11. Write a query to display the total number of employees who joined in the year 2025.

Q12. Write a query to display EmployeeName, JoiningDate, and a new column JoiningDateDetails containing the day, month, and year separately.

*/

--1
SELECT GETDATE() AS CurrentDateTime;

--2
SELECT DAY('2026-08-15') AS DayNumber;

--3
SELECT
    MONTH('2025-11-25') AS MonthNumber,
    YEAR('2025-11-25') AS YearNumber;

--4
SELECT
    EmployeeName,
    JoiningDate,
    DAY(JoiningDate) AS JoiningDay
FROM Employees;

--5
SELECT
    EmployeeName,
    JoiningDate,
    MONTH(JoiningDate) AS JoiningMonth
FROM Employees;

--6
SELECT
    EmployeeName,
    JoiningDate,
    YEAR(JoiningDate) AS JoiningYear
FROM Employees;

--7
SELECT
    EmployeeName,
    JoiningDate,
    DAY(JoiningDate) AS JoiningDay,
    MONTH(JoiningDate) AS JoiningMonth,
    YEAR(JoiningDate) AS JoiningYear
FROM Employees;

--8
SELECT
    EmployeeName,
    JoiningDate
FROM Employees
WHERE YEAR(JoiningDate) = 2024;

--9
SELECT
    EmployeeName,
    JoiningDate
FROM Employees
WHERE MONTH(JoiningDate) = 12;

--10
SELECT
    EmployeeName,
    JoiningDate
FROM Employees
WHERE DAY(JoiningDate) = 15;

--11
SELECT
    COUNT(*) AS TotalEmployees
FROM Employees
WHERE YEAR(JoiningDate) = 2025;

--12
SELECT
    EmployeeName,
    JoiningDate,
    CAST(DAY(JoiningDate) AS VARCHAR(2))
    + '/'
    + CAST(MONTH(JoiningDate) AS VARCHAR(2))
    + '/'
    + CAST(YEAR(JoiningDate) AS VARCHAR(4))
    AS JoiningDateDetails
FROM Employees;


