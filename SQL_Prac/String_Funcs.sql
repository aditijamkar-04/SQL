/*  String_Functions: Data Cleaning Practice

Employee dataset:
EmployeeName	    Email	            City
Rahul Sharma	    Rahul@gmail.com	  Pune
PRIYA PATIL	      PRIYA@GMAIL.COM	  Mumbai
amit deshmukh	    amit@gmail.com	  Nagpur
Sneha Joshi	      sneha@gmail.com	  Pune
Neha  Kulkarni	  neha@gmail.com	  Mumbai
VARUN SHAH	      varun@gmail.com	  Hyderabad

1. Standardizing employee names:
SELECT
    EmployeeName,
    UPPER(TRIM(EmployeeName)) AS CleanName
FROM Employees;

- Removes leading spaces.
- Removes trailing spaces.
- Converts names into uppercase.

2. Standardizing email addresses: 
SELECT
    Email,
    LOWER(TRIM(Email)) AS CleanEmail      ---> This helps maintain consistent email formatting.
FROM Employees;

3. Removing extra spaces between names: 
SELECT
    EmployeeName,
    TRIM(REPLACE(EmployeeName, '  ', ' ')) AS CleanedName
FROM Employees;

4. Extracting first names: 
SELECT
    EmployeeName,
    LEFT(
        TRIM(EmployeeName),
        CHARINDEX(' ', TRIM(EmployeeName) + ' ') - 1      ---> This handles names without a space as well.
    ) AS FirstName
FROM Employees;

5. Extracting email usernames: 
SELECT
    Email,
    LEFT(Email, CHARINDEX('@', Email) - 1) AS EmailUsername
FROM Employees
WHERE Email IS NOT NULL
  AND CHARINDEX('@', Email) > 0;


*/

/*

Basic
1. Display employee names after removing leading and trailing spaces and converting them into uppercase.
2. Convert all email addresses into lowercase after removing unnecessary leading and trailing spaces.
3. Display employee names and their cleaned character lengths.

Intermediate
4. Remove extra spaces between employee names.
5. Extract the first name from every employee name.
6. Extract the username before @ from every email address.
7. Replace gmail.com with company.com in every email address.

Advanced
8. Display employee names in uppercase and extract their first four characters.
9. Find employees whose cleaned names contain more than 10 characters.
10. Find employees whose names contain the substring an, ignoring differences in letter case.
11. Display a report containing cleaned employee name, lowercase email and city in one column.
12. Clean employee names by trimming spaces, replacing double spaces, converting to uppercase, and displaying the final name with its character length.

*/

--1
SELECT UPPER(TRIM(EmployeeName))
FROM Employees;

--2
SELECT LOWER(TRIM(Email))
FROM Employees;

--3
SELECT EmployeeName,
       LEN(TRIM(EmployeeName)) AS CleanLength
FROM Employees;

--4
SELECT EmployeeName,
       TRIM(REPLACE(EmployeeName, '  ', ' ')) AS CleanedName
FROM Employees;

--5
SELECT EmployeeName,
       LEFT(
           TRIM(EmployeeName),
           CHARINDEX(' ', TRIM(EmployeeName) + ' ') - 1
       ) AS FirstName
FROM Employees;

--6
SELECT Email,
       LEFT(Email, CHARINDEX('@', Email) - 1) AS EmailUsername
FROM Employees
WHERE Email IS NOT NULL
  AND CHARINDEX('@', Email) > 0;

--7
SELECT REPLACE(Email, 'gmail.com', 'company.com')
FROM Employees;

--8
SELECT EmployeeName,
       UPPER(LEFT(TRIM(EmployeeName), 4)) AS FirstFour
FROM Employees;

--9
SELECT TRIM(EmployeeName) AS CleanName
FROM Employees
WHERE LEN(TRIM(EmployeeName)) > 10;

--10
SELECT EmployeeName
FROM Employees
WHERE CHARINDEX('an', LOWER(EmployeeName)) > 0;

--11
SELECT CONCAT(
    TRIM(EmployeeName),
    ' | ',
    LOWER(TRIM(Email)),
    ' | ',
    City
) AS EmployeeReport
FROM Employees;

--12
SELECT
    UPPER(TRIM(REPLACE(EmployeeName, '  ', ' '))) AS CleanName,
    LEN(TRIM(REPLACE(EmployeeName, '  ', ' '))) AS CleanLength
FROM Employees;


