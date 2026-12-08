/* Date Functions: EOMONTH(), FORMAT(), TRANSLATE()

1. EOMONTH(): returns the last day of the month for a given date.
  Syntax: SELECT EOMONTH(start_date, month_to_add);
  EX: SELECT EOMONTH('2026-12-08') AS LastDateOfMonth;   ---> 2026-12-31

2. FORMAT(): formats a date or numeric value into a specified string format.
  Syntax: SELECT FORMAT(value, format);
  EX: SELECT FORMAT('2026-12-08', 'dd-MM-yyyy') AS FormattedDate;    ----> 08-12-2026

Format	Meaning	             Example
dd	    Day	                  08
MM	    Month number	        12
MMM	    Short month name	    Dec
MMMM	  Full month name	     December
yy	    Short year	          26
yyyy	  Full year	           2026
dddd	  Full weekday name	   Tuesday
ddd	    Short weekday name	  Tue

3. TRANSLATE(): replaces individual characters in a string with corresponding characters.
  Syntax: SELECT TRANSLATE(inputString, characters, translations);
  EX: SELECT TRANSLATE('123-456-789', '123', 'ABC') AS Result;     ---> ABC-456-789

*/

/*

Q1. Find the last day of the month for the date '2026-08-15'.

Q2. Display the date '2026-12-08' in dd-MM-yyyy format.

Q3. Replace all occurrences of - with / in the string '2026-12-08' using TRANSLATE().

Q4. Display EmployeeName, JoiningDate, and the last day of the joining month for all employees.

Q5. Display EmployeeName, JoiningDate, and the joining date in dd-MM-yyyy format.

Q6. Display EmployeeName, JoiningDate, and the full month name using FORMAT().

Q7. Add 3 months to the date '2026-08-15' and find the last day of that month.

Q8. Display employees whose joining date falls in the last day of their joining month.

Q9. Display EmployeeName, JoiningDate, and the formatted date in this format: Tuesday, 08 December 2026.

Q10. Replace A with X, B with Y, and C with Z in the string 'ABC123'.

Q11. Display EmployeeName, JoiningDate, and the last day of the month after adding 6 months to their joining date.

Q12. Display EmployeeName, JoiningDate, formatted joining date (dd-MMM-yyyy), full month name, and last day of the joining month.

*/

--1
SELECT EOMONTH('2026-08-15') AS LastDayOfMonth;

--2
SELECT FORMAT('2026-12-08', 'dd-MM-yyyy') AS FormattedDate;

--3
SELECT TRANSLATE('2026-12-08', '-', '/') AS FormattedDate;

--4
SELECT
    EmployeeName,
    JoiningDate,
    EOMONTH(JoiningDate) AS MonthEndDate
FROM Employees;

--5
SELECT
    EmployeeName,
    JoiningDate,
    FORMAT(JoiningDate, 'dd-MM-yyyy') AS FormattedDate
FROM Employees;

--6
SELECT
    EmployeeName,
    JoiningDate,
    FORMAT(JoiningDate, 'MMMM') AS MonthName
FROM Employees;

--7
SELECT
    EOMONTH('2026-08-15', 3) AS LastDayOfNewMonth;

--8
SELECT
    EmployeeName,
    JoiningDate,
    EOMONTH(JoiningDate) AS MonthEndDate
FROM Employees
WHERE JoiningDate = EOMONTH(JoiningDate);

--9
SELECT
    EmployeeName,
    JoiningDate,
    FORMAT(JoiningDate, 'dddd, dd MMMM yyyy') AS FormattedDate
FROM Employees;

--10
SELECT TRANSLATE('ABC123', 'ABC', 'XYZ') AS Result;

--11
SELECT
    EmployeeName,
    JoiningDate,
    EOMONTH(JoiningDate, 6) AS MonthEndDate
FROM Employees;

--12
SELECT
    EmployeeName,
    JoiningDate,
    FORMAT(JoiningDate, 'dd-MMM-yyyy') AS FormattedDate,
    FORMAT(JoiningDate, 'MMMM') AS MonthName,
    EOMONTH(JoiningDate) AS MonthEndDate
FROM Employees;
