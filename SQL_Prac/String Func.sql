/* String Functions: CONCAT(), CONCAT_WS(), FORMAT()

1. CONCAT(): combines two or more values into one string.
    Syntax: CONCAT(value1, value2, value3, ...)
    EX: SELECT CONCAT('Aditi', ' ', 'Jamkar') AS FullName;          --> Aditi Jamkar
    EX: SELECT CONCAT(EmployeeName, ' works in ', Department) AS EmployeeDetails  FROM Employees;        --> Rahul works in IT
    EX: SELECT CONCAT('Hello', NULL, 'World') AS Result;           ---> HelloWorld

2. CONCAT_WS() means Concatenate With Separator.
    Syntax: CONCAT_WS(separator, value1, value2, value3, ...)
    EX: SELECT CONCAT_WS(' ', 'Aditi', 'Jamkar') AS FullName;     ---> Aditi Jamkar
    EX: SELECT CONCAT_WS(', ', 'Rahul', 'IT', '45000') AS EmployeeDetails;      ---> Rahul, IT, 45000
    EX: SELECT CONCAT_WS(' - ', EmployeeName, Department, Salary) AS EmployeeDetails;     --> Rahul - IT - 45000
    EX: SELECT CONCAT_WS('-', 'Rahul', NULL, 'IT');

3. FORMAT() formats numeric or date values into a string using a specified format pattern.
    Syntax: FORMAT(value, format, culture)
    EX: SELECT FORMAT(45000, 'N0') AS FormattedSalary;   ---> 45,000
    EX: SELECT FORMAT(45000.5, 'N2') AS FormattedSalary;   ---> 45,000.50
    EX: SELECT FORMAT(45000, 'C', 'en-US') AS Salary;       --->$ 45,000.00
    EX: SELECT FORMAT(1250000, 'N0', 'en-IN') AS Amount;    ---> ₹12,50,000
    EX: SELECT FORMAT(0.25, 'P0') AS Percentage;            ---> 25%
    EX: SELECT FORMAT(0.2567, 'P2') AS Percentage;           --> 25.67%


Common format patterns:
Format	     Meaning	                    Example
N0	         Number, 0 decimal places	    45,000
N2	         Number, 2 decimal places	    45,000.00
C	           Currency	                    $45,000.00
P0	         Percentage, 0 decimals	      25%
P2	         Percentage, 2 decimals	      25.67%
F2	         Fixed 2 decimals	            45000.00

*/


/*

Q1. Display each employee's name and department together in one column, separated by a space.

Q2. Display each employee's name and salary together in one column, separated by a hyphen (-).

Q3. Display each employee's salary with commas and no decimal places.

Q4. Display employee details in this format:
Rahul works in IT Department

Q5. Display employee name, department, and salary together, separated by |.

Q6. Display salaries with exactly 2 decimal places.

Q7. Display salary as currency using Indian culture formatting.

Q8. Display employee name and salary in the following format:
Rahul earns ₹45,000

Q9. Display employee details in this format:
Employee: Rahul | Department: IT | Salary: 45,000

Q10. Display employee name and salary, where salary is formatted as currency using US culture.

Q11. Display employee name, department, and salary in one column separated by -->, and format salary with commas and no decimals.

Q12. Create a final employee report column in the following format:
Rahul | IT | Annual Salary: 5,40,000

*/


--1
SELECT CONCAT(EmployeeName, ' ', Department)
FROM Employees;

--2
SELECT CONCAT(EmployeeName, ' - ', Salary)
FROM Employees;

--3
SELECT FORMAT(Salary, 'N0') AS FormattedSalary
FROM Employees;

--4
SELECT CONCAT(EmployeeName, ' works in ', Department, ' Department')
FROM Employees;

--5
SELECT CONCAT_WS(' | ', EmployeeName, Department, Salary)
FROM Employees;

--6
SELECT FORMAT(Salary, 'N2')
FROM Employees;

--7
SELECT FORMAT(Salary, 'C', 'en-IN')
FROM Employees;

--8
SELECT CONCAT(EmployeeName, ' earns ₹', FORMAT(Salary, 'N0', 'en-IN'))
FROM Employees;

--9
SELECT CONCAT('Employee: ', EmployeeName, ' | ',
              'Department: ', Department, ' | ',
              'Salary: ', Salary)
FROM Employees;

--10
SELECT EmployeeName,
       FORMAT(Salary, 'C', 'en-US')
FROM Employees;

--11
SELECT CONCAT(EmployeeName, ' --> ', Department, ' --> ', FORMAT(Salary, 'N0'))
FROM Employees;

--12
SELECT CONCAT(
    EmployeeName, ' | ',
    Department, ' | Annual Salary: ',
    FORMAT(Salary * 12, 'N0', 'en-IN')
) AS EmployeeReport
FROM Employees;
