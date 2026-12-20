/*

1. Transaction Management1. Transaction Management:
1. What is a Transaction?
A Transaction is a group of SQL operations treated as one logical unit of work.

- BEGIN TRANSACTION: 
BEGIN TRANSACTION starts a new transaction.
Syntax:
BEGIN TRANSACTION;
EX:
BEGIN TRANSACTION;
UPDATE Employees
SET Salary = 40000
WHERE EmployeeID = 101;

- COMMIT:
COMMIT saves the changes made within the transaction.
Syntax:
COMMIT TRANSACTION;
Example:
BEGIN TRANSACTION;
UPDATE Employees
SET Salary = 40000
WHERE EmployeeID = 101;
COMMIT TRANSACTION;

- ROLLBACK:
ROLLBACK reverses uncommitted changes made within the current transaction.
Syntax:
ROLLBACK TRANSACTION;
Example:
BEGIN TRANSACTION;
UPDATE Employees
SET Salary = 40000
WHERE EmployeeID = 101;
ROLLBACK TRANSACTION;

- Practical transaction scenarios

2. Scenario-Based SQL Problems:
What are scenario-based problems?
These are questions where a business situation is given, and you must decide how to solve it using SQL.
EX:
UPDATE Employees
SET Salary = Salary + (Salary * 10 / 100)
WHERE DeptID = 2;

- Real-world business requirements
- Employee and department scenarios
- Data modification and validation scenarios
- Combining multiple SQL concepts

Important scenario-solving concepts
Business requirement	                    SQL concepts
Retrieve specific employees	              SELECT, WHERE
Modify employee salaries	                UPDATE
Remove incorrect records	                DELETE
Classify employee performance	            CASE
Calculate department averages	            GROUP BY, AVG
Find highest salary	                      MAX
Compare against department average	      Subquery
Safely modify multiple records	          Transactions
Find employees with no bonus	            IS NULL
Identify duplicate records	              GROUP BY, HAVING

3. CASE Statement – IF-ELSE

- IF...ELSE
What is IF-ELSE?
IF...ELSE is a control-of-flow statement in SQL Server.
It executes different SQL statements depending on whether a condition is TRUE or FALSE.
IF syntax:
IF Condition
BEGIN
    -- Statements when condition is TRUE
END;
Example:
IF 10 > 5
BEGIN
    PRINT 'Condition is TRUE';
END;

---
IF-ELSE syntax:
IF Condition
BEGIN
    -- TRUE statements
END
ELSE
BEGIN
    -- FALSE statements
END;
Example:
DECLARE @Salary INT = 45000;
IF @Salary >= 50000
BEGIN
    PRINT 'High Salary';
END
ELSE
BEGIN
    PRINT 'Salary is below 50000';
END;

- - Nested IF...ELSE:
DECLARE @Salary INT = 60000;
DECLARE @PerformanceScore INT = 95;
IF @Salary >= 50000
BEGIN
    IF @PerformanceScore >= 90
    BEGIN
        PRINT 'Eligible for promotion';
    END
    ELSE
    BEGIN
        PRINT 'Salary eligible, performance not sufficient';
    END
END
ELSE
BEGIN
    PRINT 'Not eligible';
END;

- Multiple conditions:
DECLARE @Salary INT = 45000;
IF @Salary >= 50000
BEGIN
    PRINT 'High Salary';
END
ELSE IF @Salary >= 30000
BEGIN
    PRINT 'Medium Salary';
END
ELSE
BEGIN
    PRINT 'Low Salary';
END;

- Real-world decision-making scenarios

*/

/*

Basic Level – 3 Questions
Q1. EmployeeID 101 receives a salary increase of 5000. Start a transaction, make the change, and reverse it.

Q2. EmployeeID 102 receives a salary increase of 3000. Start a transaction, make the change, and save it permanently.

Q3. The company wants to increase the bonus of department 2 employees by 2000. Make the change inside a transaction and display the affected records before saving the changes.
Intermediate Level – 4 Questions
Q4. A company wants to check whether an employee's salary is at least 50000. If it is, display 'Eligible for Promotion'; otherwise, display 'Not Eligible'. Use a variable.

Q5. A company wants to classify an employee based on performance:
- Score 90 or above: Excellent
- Score 80 or above: Good
- Score 70 or above: Average
- Otherwise: Poor
Use conditional execution to display the appropriate result.

Q6. The company wants to increase an employee's salary by 5000 only if their current salary is below 30000. Otherwise, display 'No Salary Revision'. Use EmployeeID 101.

Q7. A company wants to check a department number:
- Department 1: Display 'HR Department'
- Department 2: Display 'Sales Department'
- Department 3: Display 'IT Department'
- Any other number: Display 'Invalid Department'
Use a variable.
Advanced Level – 5 Questions
Q8. The company wants to check whether EmployeeID 105 exists. If the employee exists, display their complete record. Otherwise, display 'Employee Not Found'.

Q9. The company wants to increase salaries based on the following rules:
- Salary below 30000: Increase by 5000.
- Salary between 30000 and 50000: Increase by 3000.
- Salary above 50000: Increase by 1000.
Apply the appropriate change to all employees.

Q10. The company wants to transfer an employee from department 1 to department 2. Perform the transfer inside a transaction. If the employee's record shows the new department, save the change; otherwise, reverse it. Use EmployeeID 101.

Q11. The company wants to evaluate an employee using their salary and performance score:
- Salary at least 50000 AND PerformanceScore at least 90: 'Top Performer'
- Salary at least 40000 AND PerformanceScore at least 80: 'Good Performer'
- Otherwise: 'Needs Improvement'
Use EmployeeID 102 and display the result.

Q12. The company wants to provide a bonus based on performance:
- PerformanceScore 95 or above: Bonus = 10000
- PerformanceScore 85 or above: Bonus = 7000
- PerformanceScore 75 or above: Bonus = 4000
- Otherwise: Bonus = 1000

*/

--1
BEGIN TRANSACTION;
UPDATE Employees
SET Salary = Salary + 5000
WHERE EmployeeID = 101;
ROLLBACK TRANSACTION;

--2
BEGIN TRANSACTION;
UPDATE Employees
SET Salary = Salary + 3000
WHERE EmployeeID = 102;
COMMIT TRANSACTION;

--3
BEGIN TRANSACTION;
UPDATE Employees
SET Bonus = Bonus + 2000
WHERE DeptID = 2;
SELECT *
FROM Employees
WHERE DeptID = 2;
COMMIT TRANSACTION;

--4
IF EXISTS (
    SELECT 1
    FROM Employees
    WHERE Salary >= 50000
)
BEGIN
    PRINT 'Eligible for Promotion';
END
ELSE
BEGIN
    PRINT 'Not Eligible';
END;

--5
DECLARE @PerformanceScore INT = 92;

IF @PerformanceScore >= 90
BEGIN
    PRINT 'Excellent';
END
ELSE IF @PerformanceScore >= 80
BEGIN
    PRINT 'Good';
END
ELSE IF @PerformanceScore >= 70
BEGIN
    PRINT 'Average';
END
ELSE
BEGIN
    PRINT 'Poor';
END;

--6
DECLARE @EmployeeID INT = 101;
DECLARE @Salary INT;
SELECT @Salary = Salary
FROM Employees
WHERE EmployeeID = @EmployeeID;
IF @Salary < 30000
BEGIN
    UPDATE Employees
    SET Salary = Salary + 5000
    WHERE EmployeeID = @EmployeeID;

    PRINT 'Salary Updated';
END
ELSE
BEGIN
    PRINT 'No Salary Revision';
END;

--7
DECLARE @DeptID INT = 2;
IF @DeptID = 1
BEGIN
    PRINT 'HR Department';
END
ELSE IF @DeptID = 2
BEGIN
    PRINT 'Sales Department';
END
ELSE IF @DeptID = 3
BEGIN
    PRINT 'IT Department';
END
ELSE
BEGIN
    PRINT 'Invalid Department';
END;

--8
IF EXISTS (
    SELECT 1
    FROM Employees
    WHERE EmployeeID = 105
)
BEGIN
    SELECT *
    FROM Employees
    WHERE EmployeeID = 105;
END
ELSE
BEGIN
    PRINT 'Employee Not Found';
END;

--9
UPDATE Employees
SET Salary =
    CASE
        WHEN Salary < 30000 THEN Salary + 5000
        WHEN Salary <= 50000 THEN Salary + 3000
        ELSE Salary + 1000
    END;

--10
BEGIN TRANSACTION;
UPDATE Employees
SET DeptID = 2
WHERE EmployeeID = 101;
IF EXISTS (
    SELECT 1
    FROM Employees
    WHERE EmployeeID = 101
      AND DeptID = 2
)
BEGIN
    COMMIT TRANSACTION;
    PRINT 'Department Transfer Successful';
END
ELSE
BEGIN
    ROLLBACK TRANSACTION;
    PRINT 'Department Transfer Failed';
END;

--11
SELECT
    EmployeeID,
    EmployeeName,
    Salary,
    PerformanceScore,
    CASE
        WHEN Salary >= 50000 AND PerformanceScore >= 90
            THEN 'Top Performer'
        WHEN Salary >= 40000 AND PerformanceScore >= 80
            THEN 'Good Performer'
        ELSE 'Needs Improvement'
    END AS EmployeeRating
FROM Employees
WHERE EmployeeID = 102;

--12
UPDATE Employees
SET Bonus =
    CASE
        WHEN PerformanceScore >= 95 THEN 10000
        WHEN PerformanceScore >= 85 THEN 7000
        WHEN PerformanceScore >= 75 THEN 4000
        ELSE 1000
    END;
