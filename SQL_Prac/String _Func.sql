/* String Functions: SPACE(), QUOTENAME(), and + (String Concatenation)

1. SPACE(): Creates a specified number of blank spaces.  
  Syntax: SPACE(number_of_spaces)
  EX: SELECT SPACE(5) AS BlankSpaces;    --> Creates 5 spaces.
  EX: SELECT EmployeeName + SPACE(5) + Department AS EmployeeDetails    ---> Rahul     IT

2. QUOTENAME(): Adds delimiters around a string to make it a delimited identifier.
In SQL Server, the default delimiter is square brackets [ ].
  Syntax: QUOTENAME(string)
  EX: SELECT QUOTENAME('Employees') AS Result;   ---> [Employees]
  EX: SELECT QUOTENAME('Hello', '''') AS Result;  ---> 'Hello'
  EX: SELECT QUOTENAME('Hello', '"') AS Result;   ---> "Hello"

3. String concatenation using +: The + operator joins strings together.
  Syntax: +
  EX: SELECT 'Hello' + ' ' + 'World' AS Result;   ---> Hello World
  EX: SELECT EmployeeName + ' works in ' + Department AS EmployeeDetails   ---> Rahul works in IT
  EX: SELECT EmployeeName + ' earns ' + CAST(Salary AS VARCHAR(20)) AS SalaryDetails  ---> Rahul earns 45000
  EX: SELECT 'Hello' + NULL + 'World' AS Result;    ---> NULL
  EX: To handle NULL: SELECT CONCAT('Hello', NULL, 'World') AS Result;   ---> HelloWorld


Method	       NULL behavior
+	             Can return NULL if any operand is NULL
CONCAT()	     Converts NULL to an empty string
CONCAT_WS()	   Skips NULL arguments

*/

/*

Use the Employees table:
EmployeeID	EmployeeName	Department	Salary
101	        Rahul	         IT	         45000
102	        Priya	         HR	         35000
103	        Amit	         IT	         55000
104	        Neha	         Finance	   40000


Q1. Display the word SQL, followed by 5 blank spaces, followed by SERVER in a single column named Result.

Q2. Display all employee names surrounded by square brackets.

Q3. Display each employee's name and department together in the following format:
Rahul - IT
Priya - HR
Amit - IT
Neha - Finance

Q4. Display each employee's name followed by exactly 10 blank spaces and then their salary.

Q5. Display all department names surrounded by double quotation marks.
Expected format:
"IT"
"HR"
"Finance"

Q6. Display employee details in this format: Do this for all employees.
Employee ID: 101 | Name: Rahul | Department: IT

Q7. Display the following two columns:
- EmployeeName
- FormattedSalary
The salary must appear in this format:
[45000]
[35000]
[55000]
[40000]

Q8. Create a column named EmployeeReport that displays employee name, department, and salary separated by exactly 3 spaces between each value.

Q9. Display each employee's name surrounded by single quotation marks, and their department surrounded by square brackets.
Example: 'Rahul' [IT]

Q10. Create a report in the following format: The number of stars on both sides of the employee's name must be exactly 10.
********** Rahul ********** | IT | Salary = 45000

Q11. Display employee information in this format: There must be exactly 5 blank spaces between the two bracketed sections.
[EMPLOYEE: Rahul]     [DEPARTMENT: IT]

Q12. Create a single column named CompleteReport in the following format: Do this for all four employees.
[ID: 101] | [NAME: Rahul] | [DEPARTMENT: IT] | [SALARY: 45000]


*/


--1
SELECT 'SQL' + SPACE(5) + 'SERVER' AS Result;

--2
SELECT QUOTENAME(EmployeeName)
FROM Employees;

--3
SELECT EmployeeName + ' - ' + Department
FROM Employees;

--4
SELECT EmployeeName + SPACE(10) + CAST(Salary AS VARCHAR(20))
FROM Employees;
-- Salary is numeric, whereas SPACE() returns text. Convert the salary before joining it.

--5
SELECT QUOTENAME(Department, '"')
FROM Employees;

--6
SELECT 'Employee ID: ' + CAST(EmployeeID AS VARCHAR(10))
       + ' | Name: ' + EmployeeName
       + ' | Department: ' + Department
FROM Employees;

--7
SELECT EmployeeName,
       QUOTENAME(Salary) AS FormattedSalary
FROM Employees;

--8
SELECT EmployeeName + SPACE(3)
       + Department + SPACE(3)
       + CAST(Salary AS VARCHAR(20)) AS EmployeeReport
FROM Employees;

--9
SELECT QUOTENAME(EmployeeName, '''')
       + ' ' + QUOTENAME(Department)
FROM Employees;

--10
SELECT REPLICATE('*', 10)
       + ' ' + EmployeeName + ' '
       + REPLICATE('*', 10)
       + ' | ' + Department
       + ' | Salary = '
       + CAST(Salary AS VARCHAR(20))
FROM Employees;

--11
SELECT QUOTENAME('EMPLOYEE: ' + EmployeeName)
       + SPACE(5)
       + QUOTENAME('DEPARTMENT: ' + Department)
FROM Employees;

--12

SELECT QUOTENAME('ID: ' + CAST(EmployeeID AS VARCHAR(10)))
       + ' | '
       + QUOTENAME('NAME: ' + EmployeeName)
       + ' | '
       + QUOTENAME('DEPARTMENT: ' + Department)
       + ' | '
       + QUOTENAME('SALARY: ' + CAST(Salary AS VARCHAR(20)))
       AS CompleteReport
FROM Employees;



