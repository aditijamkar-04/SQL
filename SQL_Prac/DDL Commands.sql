/* DDL Commands (Data Definition Language):

- CREATE
- ALTER
- DROP
- TRUNCATE
- Renaming database objects in SQL Server

1. What is DDL?
DDL stands for Data Definition Language.
DDL commands are used to create, modify, and remove database objects such as:
- Tables
- Views
- Databases
- Schemas
- Indexes

2. Main DDL Commands
Command	   Purpose
CREATE	   Creates database objects
ALTER	     Changes the structure of existing objects
DROP	     Removes database objects
TRUNCATE	 Removes all rows from a table
RENAME	   Changes an object's name (SQL Server uses sp_rename)

3. CREATE – Creating Database Objects
The CREATE command creates new database objects.
Syntax:
CREATE DATABASE DatabaseName;
-- for table 
CREATE TABLE TableName
(
    Column1 DataType,
    Column2 DataType,
    Column3 DataType
);
EX:
CREATE DATABASE CompanyDB;
-- for table
CREATE TABLE Departments
(
    DeptID INT,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);
-- Create a table using another table's structure and data
SELECT EmployeeID, EmployeeName, Salary
INTO EmployeeBackup
FROM Employees;

4. ALTER – Modifying Table Structure
The ALTER TABLE command changes the structure of an existing table.
Syntax:
-- Add a new column
ALTER TABLE TableName
ADD ColumnName DataType;
-- Change a column's data type
ALTER TABLE TableName
ALTER COLUMN ColumnName NewDataType;
EX:
ALTER TABLE Employees
ADD
    JoiningDate DATE,
    City VARCHAR(50);
-- Change a column's data type
ALTER TABLE Employees
ALTER COLUMN EmployeeName VARCHAR(100);
-- Drop a column
ALTER TABLE Employees
DROP COLUMN Email;
-- Add a column with a default constraint
ALTER TABLE Employees
ADD Country VARCHAR(50) DEFAULT 'India';

5. DROP – Removing Database Objects
The DROP command permanently removes a database object.
EX:
-- Drop a table
DROP TABLE EmployeeBackup;
-- Drop a database
DROP DATABASE CompanyDB;
-- Drop a table only if it exists
DROP TABLE IF EXISTS EmployeeBackup;

6. TRUNCATE – Removing All Rows
TRUNCATE TABLE removes all records from a table while preserving its structure.
Syntax:
TRUNCATE TABLE TableName;
EX:
TRUNCATE TABLE EmployeeBackup;

7. RENAME – Renaming Database Objects
In SQL Server, use the stored procedure sp_rename to rename an existing table or column.
Syntax:
EXEC sp_rename 'OldTableName', 'NewTableName';
EX:
EXEC sp_rename 'EmployeeBackup', 'EmployeeArchive';
-- Rename a column
EXEC sp_rename
'Employees.EmployeeName',
'FullName',
'COLUMN';

*/

/*

Basic Level – 3 Questions
Q1. Create a new table named StudentDetails with the following columns:
Column	Data Type
StudentID	INT
StudentName	VARCHAR(100)
Age	TINYINT
Marks	DECIMAL(5,2)
Q2. An existing table named Employees needs a new column called Email that can store up to 150 characters.

Make the required structural change.

Q3. A table named OldStudentRecords is no longer needed. Remove the table completely, but avoid an error if it does not exist.
Intermediate Level – 4 Questions
Q4. The StudentDetails table needs two additional columns:
- City – VARCHAR(50)
- JoiningDate – DATE
Add both columns.

Q5. The EmployeeName column in the Employees table currently supports 50 characters. Increase its capacity to 100 characters.

Q6. The Email column in Employees is no longer required. Remove only that column.

Q7. Create a new table named HighSalaryEmployees containing EmployeeID, EmployeeName, and Salary from Employees. Include only employees whose salary is at least 50000.
Advanced Level – 5 Questions
Q8. Create a table named DepartmentDetails with these columns:
Column	Data Type
DeptID	INT
DeptName	VARCHAR(50)
Location	VARCHAR(100)
EmployeeCount	INT
Q9. A table named TemporaryEmployees contains old records. Remove every record but preserve the table structure.

Q10. Rename the table StudentDetails to StudentInformation.

Q11. Rename the EmployeeName column in Employees to FullName.

Q12. The company wants to remove all records from HighSalaryEmployees, but the table must remain available. Write a complete transaction that:
- Starts a transaction.
- Removes all records.
- Checks whether the table is empty.
- Reverses the operation.

*/

--1
CREATE TABLE StudentDetails (
StudentID	INT,
StudentName	VARCHAR(100),
Age	TINYINT,
Marks	DECIMAL(5,2)
);

--2
ALTER TABLE Employees
ADD Email VARCHAR(150);

--3
DROP TABLE IF EXISTS OldStudentRecords;

--4
ALTER TABLE StudentDetails
ADD City VARCHAR(50),
    JoiningDate DATE;

--5
ALTER TABLE Employees
ALTER COLUMN EmployeeName VARCHAR(100);

--6
ALTER TABLE Employees
DROP COLUMN Email;

--7
SELECT EmployeeID, EmployeeName, Salary
INTO HighSalaryEmployees
FROM Employees
WHERE Salary>=50000;

--8
CREATE TABLE DepartmentDetails (
DeptID	INT,
DeptName	VARCHAR(50),
Location	VARCHAR(100),
EmployeeCount	INT
);

--9
TRUNCATE TABLE TemporaryEmployees;

--10
EXEC sp_rename 'StudentDetails' ,'StudentInformation';

--11
EXEC sp_rename
    'Employees.EmployeeName',
    'FullName',
    'COLUMN';

--12
TRUNCATE TABLE IF EXISTS HighSalaryEmployees;BEGIN TRANSACTION;
TRUNCATE TABLE HighSalaryEmployees;
SELECT *
FROM HighSalaryEmployees;
ROLLBACK;
