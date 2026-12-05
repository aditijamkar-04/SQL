/* Numeric Functions: Real-world Calculations

Columns:
EmployeeID	
EmployeeName	
Department	
Salary	
Bonus	
PerformanceScore

Q1. Using #Employees, display EmployeeName, Salary, Bonus and total earnings for each employee.

Q2. Using #Employees, calculate the annual salary of every employee.

Q3. Using #Employees, calculate a 10% bonus amount for every employee based on their salary.

Q4. Using #Employees, calculate the new salary of every employee after a 15% increment.

Q5. Using #Employees, calculate the salary of every employee after a 5% deduction.

Q6. Using #Employees, calculate the bonus percentage relative to salary for every employee.

Q7. Using #Employees, display EmployeeName, Salary, and salary rounded to the nearest whole number, rounded upwards and rounded downwards in separate columns.

Q8. Using #Employees, calculate the final salary after a 20% increment.

Q9. Using #Employees, calculate the final salary after a 10% increment followed by a 5% deduction on the increased salary.

Q10. Using #Employees, display EmployeeName, PerformanceScore, the rounded performance score, its square and its square root in separate columns.

Q11. Using #Employees, calculate total earnings (salary + bonus) and then calculate the annual total earnings by multiplying the total earnings by 12.

Q12. Using #Employees, display EmployeeName, Salary, Bonus, and bonus percentage rounded to two decimal places.

*/

--1
SELECT
    EmployeeName,
    Salary,
    Bonus,
    (Salary + Bonus) AS Total_Earning
FROM Employees;

--2
SELECT
    EmployeeName,
    Salary,
    Salary * 12 AS AnnualSalary
FROM Employees;

--3
SELECT
    EmployeeName,
    Salary,
    (Salary * 10) / 100.0 AS Bonus_Amount
FROM Employees;

--4
SELECT
    EmployeeName,
    Salary,
    Salary + (Salary * 15) / 100.0 AS NewSalary
FROM Employees;

--5
SELECT
    EmployeeName,
    Salary,
    Salary - (Salary * 5) / 100.0 AS FinalSalary
FROM Employees;

--6
SELECT
    EmployeeName,
    Salary,
    Bonus,
    (Bonus / Salary) * 100.0 AS BonusPercentage
FROM Employees;

--7
SELECT
    EmployeeName,
    Salary,
    ROUND(Salary, 0) AS RoundedSalary,
    CEILING(Salary) AS RoundedUpSalary,
    FLOOR(Salary) AS RoundedDownSalary
FROM Employees;

--8
SELECT
    EmployeeName,
    Salary,
    Salary + (Salary * 20) / 100.0 AS FinalSalary
FROM Employees;

--9
SELECT
    EmployeeName,
    Salary,
    Salary + (Salary * 10) / 100.0 AS IncreasedSalary,

    (Salary + (Salary * 10) / 100.0)
    -
    ((Salary + (Salary * 10) / 100.0) * 5) / 100.0
    AS FinalSalary
FROM Employees;

--10
SELECT
    EmployeeName,
    PerformanceScore,
    ROUND(PerformanceScore, 2) AS RoundedScore,
    SQUARE(PerformanceScore) AS SquaredScore,
    SQRT(PerformanceScore) AS SquareRootScore
FROM Employees;

--11
SELECT
    EmployeeName,
    (Salary + Bonus) AS Total_Earning,
    (Salary + Bonus) * 12 AS Annual_Total_Earning
FROM Employees;

--12
SELECT
    EmployeeName,
    Salary,
    Bonus,
    ROUND((Bonus / Salary) * 100, 2) AS BonusPercentage
FROM Employees;




