/* Date Functions – Final Revision Test

Q1. Display the current system date and time with the column name CurrentDateTime.

Q2. Extract day, month and year from '2025-09-21' in a single query.

Q3. Display the full month name and weekday name for '2026-12-08'.

Q4. Add 45 days to '2026-01-15' and display the result.

Q5. Find the last day of the previous month for '2026-12-08'.

Q6. Display EmployeeName, JoiningDate, joining year and joining month name for all employees.

Q7. Display employees who joined in 2025 using DATEPART().

Q8. Display EmployeeName, JoiningDate and the number of days between joining date and current date.

Q9. Add 2 years to each employee's joining date and display the new date in dd-MM-yyyy format.

Q10. Display employees who joined on the last day of their joining month.

Q11. Display employees who joined on Saturday or Sunday using DATENAME().

Q12. Display EmployeeName, JoiningDate, and the last day of the month after adding 3 months to their joining date.

Q13. Display employees who have completed at least 1000 days since their joining date.

Q14. Replace A with 1, B with 2, and C with 3 in the string 'ABC-2026' using one query.

Q15. Display EmployeeName, JoiningDate, day, month name, year, formatted joining date (dd-MMM-yyyy), and last day of the joining month.

*/

--1
SELECT GETDATE() AS CurrentDateTime;

--2
SELECT
    DATEPART(DAY, '2025-09-21') AS DayNumber,
    DATEPART(MONTH, '2025-09-21') AS MonthNumber,
    DATEPART(YEAR, '2025-09-21') AS YearNumber;

--3
SELECT
    DATENAME(MONTH, '2026-12-08') AS MonthName,
    DATENAME(WEEKDAY, '2026-12-08') AS WeekdayName;

--4
SELECT DATEADD(DAY, 45, '2026-01-15') AS NewDate;

--5
SELECT EOMONTH('2026-12-08', -1) AS PreviousMonthEnd;

--6
SELECT
    EmployeeName,
    JoiningDate,
    DATENAME(MONTH, JoiningDate) AS JoiningMonth,
    DATENAME(YEAR, JoiningDate) AS JoiningYear
FROM Employees;

--7
SELECT
    EmployeeName,
    JoiningDate,
    DATEPART(YEAR, JoiningDate) AS JoiningYear
FROM Employees
WHERE DATEPART(YEAR, JoiningDate) = 2025;

--8
SELECT
    EmployeeName,
    JoiningDate,
    DATEDIFF(DAY, JoiningDate, GETDATE()) AS TotalDays
FROM Employees;

--9
SELECT
    EmployeeName,
    JoiningDate,
    DATEADD(YEAR, 2, JoiningDate) AS NewDate,
    FORMAT(DATEADD(YEAR, 2, JoiningDate), 'dd-MM-yyyy') AS FormattedDate
FROM Employees;

--10
SELECT
    EmployeeName,
    JoiningDate,
    EOMONTH(JoiningDate) AS MonthEndDate
FROM Employees
WHERE JoiningDate = EOMONTH(JoiningDate);

--11
SELECT
    EmployeeName,
    JoiningDate,
    DATENAME(WEEKDAY, JoiningDate) AS WeekdayName
FROM Employees
WHERE DATENAME(WEEKDAY, JoiningDate) IN ('Saturday', 'Sunday');

--12
SELECT
    EmployeeName,
    JoiningDate,
    DATENAME(WEEKDAY, JoiningDate) AS WeekdayName
FROM Employees
WHERE DATENAME(WEEKDAY, JoiningDate) IN ('Saturday', 'Sunday');

--13
SELECT
    EmployeeName,
    JoiningDate,
    DATEDIFF(DAY, JoiningDate, GETDATE()) AS TotalDays
FROM Employees
WHERE DATEDIFF(DAY, JoiningDate, GETDATE()) >= 1000;

--14
SELECT TRANSLATE('ABC-2026', 'ABC', '123') AS Result;

--15
SELECT
    EmployeeName,
    JoiningDate,
    DAY(JoiningDate) AS JoiningDay,
    DATENAME(MONTH, JoiningDate) AS MonthName,
    YEAR(JoiningDate) AS JoiningYear,
    FORMAT(JoiningDate, 'dd-MMM-yyyy') AS FormattedDate,
    EOMONTH(JoiningDate) AS MonthEndDate
FROM Employees;
