/* Date_Function: DATEPART(), DATENAME(), DATEADD(), DATEDIFF()

1. DATEPART(): extracts a specific part of a date and returns it as an integer.
  Syntax: SELECT DATEPART(datepart, date);
  EX: SELECT
    DATEPART(YEAR, '2026-12-08') AS YearNumber,
    DATEPART(MONTH, '2026-12-08') AS MonthNumber,
    DATEPART(DAY, '2026-12-08') AS DayNumber;

2. DATENAME():  returns the specified part of a date as a string (text).
  Syntax:SELECT DATENAME(datepart, date);
  EX: SELECT
    DATENAME(MONTH, '2026-12-08') AS MonthName,
    DATENAME(WEEKDAY, '2026-12-08') AS DayName;

3. DATEADD(): adds or subtracts a specified number of intervals from a given date.
  Syntax: SELECT DATEADD(datepart, number, date);
  EX: SELECT DATEADD(DAY, 10, '2026-12-08') AS NewDate;
  EX: SELECT DATEADD(MONTH, 2, '2026-12-08') AS NewDate;

4. DATEDIFF(): returns the difference between two dates in a specified date part.
  Syntax:SELECT DATEDIFF(datepart, startdate, enddate);
  EX: SELECT
    DATEDIFF(DAY, '2026-12-01', '2026-12-08') AS TotalDays;

*/

/*

Q1. Extract the year, month, and day from '2026-08-15' using a single query.

Q2. Display the month name and weekday name from '2026-12-08'.

Q3. Add 15 days to the date '2026-08-15' and display the result as NewDate.

Q4. Display EmployeeName, JoiningDate, and the month number using DATEPART().

Q5. Display EmployeeName, JoiningDate, and the month name using DATENAME().

Q6. Display EmployeeName, JoiningDate, and a new date after adding 6 months to each employee's joining date.

Q7. Display EmployeeName, JoiningDate, and the number of days between joining date and current date.

Q8. Display employees who joined in the year 2024 using DATEPART().

Q9. Display employees who joined on Monday using DATENAME().

Q10. Display EmployeeName, JoiningDate, and the date after adding 1 year and 30 days to the joining date.

Q11. Display employees who have completed at least 365 days since their joining date.

Q12. Display EmployeeName, JoiningDate, month name, weekday name, and the number of days between joining date and current date.

*/

--1
SELECT
    DATEPART(YEAR, '2026-08-15') AS YearNumber,
    DATEPART(MONTH, '2026-08-15') AS MonthNumber,
    DATEPART(DAY, '2026-08-15') AS DayNumber;

--2
SELECT
    DATENAME(MONTH, '2026-12-08') AS MonthName,
    DATENAME(WEEKDAY, '2026-12-08') AS WeekdayName;

--3
SELECT DATEADD(DAY, 15, '2026-08-15') AS NewDate;

--4
SELECT
    EmployeeName,
    JoiningDate,
    DATEPART(MONTH, JoiningDate) AS JoiningMonth
FROM Employees;

--5
SELECT
    EmployeeName,
    JoiningDate,
    DATENAME(MONTH, JoiningDate) AS JoiningMonthName
FROM Employees;

--6
SELECT
    EmployeeName,
    JoiningDate,
    DATEADD(MONTH, 6, JoiningDate) AS NewJoiningDate
FROM Employees;

--7
SELECT
    EmployeeName,
    JoiningDate,
    DATEDIFF(DAY, JoiningDate, GETDATE()) AS WorkingDays
FROM Employees;

--8
SELECT
    EmployeeName,
    JoiningDate,
    DATEPART(YEAR, JoiningDate) AS JoiningYear
FROM Employees
WHERE DATEPART(YEAR, JoiningDate) = 2024;

--9
SELECT
    EmployeeName,
    JoiningDate,
    DATENAME(WEEKDAY, JoiningDate) AS WeekdayName
FROM Employees
WHERE DATENAME(WEEKDAY, JoiningDate) = 'Monday';

--10
SELECT
    EmployeeName,
    JoiningDate,
    DATEADD(DAY, 30,
        DATEADD(YEAR, 1, JoiningDate)
    ) AS NewJoiningDate
FROM Employees;

--11
SELECT
    EmployeeName,
    JoiningDate,
    DATEDIFF(DAY, JoiningDate, GETDATE()) AS WorkingDays
FROM Employees
WHERE DATEDIFF(DAY, JoiningDate, GETDATE()) >= 365;

--12
SELECT
    EmployeeName,
    JoiningDate,
    DATENAME(MONTH, JoiningDate) AS MonthName,
    DATENAME(WEEKDAY, JoiningDate) AS WeekdayName,
    DATEDIFF(DAY, JoiningDate, GETDATE()) AS WorkingDays
FROM Employees;

