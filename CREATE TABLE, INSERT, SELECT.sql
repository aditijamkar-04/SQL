/* GROUP 1 – CREATE TABLE, INSERT, SELECT


1. CREATE TABLE
Definition: CREATE TABLE command is used to create a new table in a database.
Syntax:
CREATE TABLE TableName
(
    Column1 DataType,
    Column2 DataType,
    Column3 DataType
);
EX:
CREATE TABLE Employees
(
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
    Department VARCHAR(50)
);

2. INSERT
Definition: INSERT command is used to add new records (rows) into a table.
Syntax:
INSERT INTO TableName
VALUES (Value1, Value2, Value3);
-- Insert values into specific columns
INSERT INTO TableName (Column1, Column2)
VALUES (Value1, Value2);
EX:
INSERT INTO Employees
VALUES (101, 'Aditi', 22, 35000.00, 'AI');

3. SELECT
Definition: SELECT statement is used to retrieve data from a table.
Syntax:
SELECT *
FROM Employees;
--
SELECT EmployeeName, Salary
FROM Employees;

*/

/*

Basic – 3 Questions

Q1. Create a table named Students with the following columns:
- StudentID – integer
- StudentName – maximum 50 characters
- Age – integer
Q2. Insert the following record into Students:
StudentID	StudentName	Age
101	Aditi	22
Q3. Write a query to retrieve all columns and records from the Students table.

Intermediate – 4 Questions

Q4. Create a table named Products with:
- ProductID – integer
- ProductName – maximum 100 characters
- Price – two decimal places
- Quantity – integer
Q5. Insert these three records into Products using a single SQL statement.
ProductID	ProductName	Price	Quantity
1	Laptop	55000.50	10
2	Mouse	500.00	25
3	Keyboard	1200.75	15
Q6. Retrieve only ProductName and Price from the Products table.

Q7. Insert a record into Students by providing values only for StudentID and StudentName. Do not provide the Age value.

Advanced – 5 Questions

Q8. Create an EmployeeDetails table with:
- EmployeeID
- EmployeeName
- Department
- Salary
- JoiningDate
Choose appropriate SQL Server data types for all columns.

Q9. Insert five employee records into EmployeeDetails using a single SQL statement.

Q10. Retrieve only EmployeeName, Department and Salary from EmployeeDetails.

Q11. Create a BankAccounts table with:
- AccountNumber
- AccountHolderName
- Balance
- AccountOpeningDate
Choose suitable data types and insert two records.

Q12. Create a StudentMarks table with:
- StudentID
- StudentName
- PythonMarks
- SQLMarks
- PowerBIMarks
Choose suitable data types, insert three records, and retrieve all records.

*/

--1
CREATE TABLE Students (
  StudentID INT,
  Studentname VARCHAR(50),
  Age INT
  );

--2
INSERT INTO Students
VALUES (101,'Aditi',22);

--3
SELECT * FROM Students;

--4
CREATE TABLE Products (
  ProductID INT,
  Productname VARCHAR(100),
  Price DECIMAL(7,2),
  Quantity INT
  );

--5
INSERT INTO Products
VALUES (1,'Laptop',55000.50,10),
       (2,'Mouse',500.00,25),
       (3,'Keyboard',1200.75,15);

--6
SELECT Productname,Price FROM Products;

--7
INSERT INTO Students (StudentID,Studentname)
VALUES (105,'Ash');

--8
CREATE TABLE EmployeeDetails (
EmployeeID INT,
EmployeeName VARCHAR(100),
Department VARCHAR(100),
Salary MONEY,
JoiningDate DATE 
);

--9
INSERT INTO EmployeeDetails 
VALUES (101,'Ash','Sales',15000,'01-01-2026'),
(102,'Ashwin','HR',45000,'01-02-2026'),
(103,'Ashly','IT',25000,'01-11-2026'),
(104,'Asha','Sales',30000,'01-05-2026'),
(105,'Ashik','IT',30000,'09-01-2026');

--10
SELECT EmployeeName, Department, Salary FROM EmployeeDetails;

--11
CREATE TABLE BankAccounts (
AccountNumber INT,
AccountHolderName VARCHAR(100),
Balance MONEY,
AccountOpeningDate DATE
);
INSERT INTO BankAccounts
VALUES
(1001, 'Aditi', 25000.50, '2026-01-01'),
(1002, 'Ash', 50000.00, '2026-02-01');

SELECT * FROM BankAccounts;

--12
CREATE TABLE StudentMarks (
StudentID INT,
StudentName VARCHAR(100),
PythonMarks TINYINT,
SQLMarks TINYINT,
PowerBIMarks TINYINT
);
INSERT INTO StudentMarks
VALUES
(101, 'Aditi', 85, 90, 88),
(102, 'Ash', 75, 80, 82),
(103, 'Riya', 92, 95, 90);

SELECT * FROM StudentMarks;
