/* DML Commands (Data Manipulation Language) (INSERT, UPDATE, DELETE, etc.):

1. What is DML?
DML stands for Data Manipulation Language.
DML commands are used to manipulate the data stored inside database tables.

2. INSERT – Adding New Records
The INSERT command adds new rows to an existing table.
Syntax:
INSERT INTO TableName (Column1, Column2, Column3)
VALUES (Value1, Value2, Value3);
EX: 
INSERT INTO Employees
(EmployeeID, EmployeeName, Salary, Bonus, DeptID, PerformanceScore)
VALUES
(111, 'Kiran', 28000, 2000, 1, 82);

Insert records from another table:
EX:
INSERT INTO HighSalaryEmployees
(EmployeeID, EmployeeName, Salary)
SELECT EmployeeID, EmployeeName, Salary
FROM Employees
WHERE Salary >= 50000;

3. UPDATE – Modifying Existing Records
The UPDATE command changes existing data in a table.
Syntax:
UPDATE TableName
SET ColumnName = NewValue
WHERE Condition;
EX:
UPDATE Employees
SET Salary = 50000,
    Bonus = 6000
WHERE EmployeeID = 102;

Update using an expression:
UPDATE Employees
SET Salary = Salary + 5000
WHERE Salary < 30000;

3. DELETE – Removing Existing Records
The DELETE command removes rows from a table.
Syntax:
DELETE FROM TableName
WHERE Condition;
EX:
DELETE FROM Employees
WHERE EmployeeID = 110;

4. TRUNCATE: Removes all rows
Removes all rows while keeping the table structure.
EX:
TRUNCATE TABLE Employees;

5. Transaction Safety – BEGIN TRAN, COMMIT, ROLLBACK
SQL Server provides transactions to help control changes.
- BEGIN TRANSACTION – Starts a transaction.
- COMMIT – Permanently saves the transaction's changes.
- ROLLBACK – Reverses uncommitted changes.
EX:
BEGIN TRANSACTION;

UPDATE Employees
SET Salary = 35000
WHERE EmployeeID = 101;

SELECT *
FROM Employees
WHERE EmployeeID = 101;

ROLLBACK;
*/

/*

Use  Employees table with these columns:
EmployeeID, EmployeeName, Salary, Bonus, DeptID, PerformanceScore
For Question 9, assume a table named EmployeeArchive already exists with compatible columns.

Basic Level – 3 Questions
Q1. A new employee named 'Rohit' joins the company.
- EmployeeID: 111
- Salary: 32000
- Bonus: 2000
- DeptID: 2
- PerformanceScore: 85
Add this employee's complete record.

Q2. EmployeeID 101 receives a salary revision. Their new salary is 40000.

Make the required change.

Q3. EmployeeID 110 has left the company. Remove their complete record.
Intermediate Level – 4 Questions
Q4. All employees belonging to department 1 receive a bonus of 6000.

Make the required changes.

Q5. Employees earning less than 30000 receive a salary increase of 5000.

Apply the increase.

Q6. EmployeeID 105 has incorrect information. Their salary should be 35000 and their performance score should be 90.

Correct both values.

Q7. The company wants to remove all employees whose performance score is below 70.

First display the matching records, then remove them.
Advanced Level – 5 Questions
Q8. The company hires three employees:
EmployeeID	EmployeeName	Salary	Bonus	DeptID	PerformanceScore
112	Meera	45000	5000	2	92
113	Vikas	55000	7000	3	88
114	Riya	38000	3000	1	84
Add all three records using a single SQL statement.

Q9. The company wants to maintain a separate archive of employees earning 50000 or more.

Copy their EmployeeID, EmployeeName, and Salary into EmployeeArchive.

Q10. The company announces a 10% salary increase for employees whose current salary is between 30000 and 50000, including both boundaries.

Apply the revision.

Q11. The HR department wants to remove all employees belonging to department 3. However, before making the change, they want to verify the affected records and retain the ability to reverse the operation if something is incorrect.

Write the complete SQL sequence.

Q12. The company wants to increase the salary of EmployeeID 102 to 60000. Write a complete transaction that:
- Starts a transaction.
- Makes the required change.
- Displays the modified record.
- Reverses the change instead of saving it.

*/

--1
INSERT INTO Employees
(EmployeeID, EmployeeName, Salary, Bonus, DeptID, PerformanceScore)
VALUES (111,'Rohit',32000,2000,2,85);

--2
UPDATE Employees
SET Salary =40000
WHERE EmployeeID =101;

--3
DELETE FROM Employees
WHERE EmployeeID=110;

--4
UPDATE Employees
SET Bonus =6000
WHERE DeptID =1;

--5
UPDATE Employees
SET Salary =Salary+5000
WHERE Salary <30000;

--6
UPDATE Employees
SET Salary =35000,
  PerformanceScore=90
WHERE EmployeeID =105;

--7
SELECT *
FROM Employees
WHERE PerformanceScore < 70;

DELETE FROM Employees
WHERE PerformanceScore < 70;

--8
INSERT INTO Employees
VALUES
(112,	'Meera',	45000,	5000,	2,	92),
(113,	'Vikas',	55000,	7000,	3,	88),
(114,	'Riya',	38000,	3000,	1,	84);

--9
INSERT INTO EmployeeArchive
(EmployeeID, EmployeeName, Salary)
SELECT EmployeeID, EmployeeName, Salary
FROM Employees
WHERE Salary>=50000;

--10
UPDATE Employees
SET Salary = Salary + (Salary * 10 / 100)
WHERE Salary BETWEEN 30000 AND 50000;

--11
BEGIN TRANSACTION;

SELECT *
FROM Employees
WHERE DeptID = 3;

DELETE FROM Employees
WHERE DeptID = 3;

SELECT *
FROM Employees
WHERE DeptID = 3;

ROLLBACK;

--12
BEGIN TRANSACTION;

UPDATE Employees
SET Salary = 60000
WHERE EmployeeID = 102;

SELECT *
FROM Employees
WHERE EmployeeID = 102;

ROLLBACK;
