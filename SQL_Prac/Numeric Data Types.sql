/* Numeric Data Types: 


- Integer Data Type: These store whole numbers without decimal places.

Data type	    Storage	          Range
TINYINT	      1 byte	          0 to 255
SMALLINT	    2 bytes	          -32,768 to 32,767
INT	          4 bytes	          -2,147,483,648 to 2,147,483,647
BIGINT	      8 bytes	          -9.22 quintillion to +9.22 quintillion approximately

EX: 
DECLARE @Age TINYINT = 22;
DECLARE @Employees SMALLINT = 250;
DECLARE @Salary INT = 50000;
DECLARE @Population BIGINT = 9000000000;

SELECT @Age AS Age,
       @Employees AS Employees,
       @Salary AS Salary,
       @Population AS Population;

- DECIMAL(p,s): DECIMAL stores exact decimal values.
  Syntax: DECIMAL(precision, scale)
  EX: DECLARE @Salary DECIMAL(10,2) = 125000.75;
      SELECT @Salary AS Salary;

    Precision (p) = Total number of digits.
    Scale (s) = Number of digits after the decimal point.

- NUMERIC(p,s)
- NUMERIC(p)
NUMERIC works exactly like DECIMAL in SQL Server.
  EX: DECLARE @A NUMERIC(8,2) = 12345.67;
DECLARE @B NUMERIC(5) = 12345;

SELECT @A AS Decimal_Value,
       @B AS Whole_Number;

- FLOAT: FLOAT stores approximate numeric values using floating-point representation.
  Syntax: FLOAT(n)
  EX: DECLARE @Measurement FLOAT = 123.456789123;
      SELECT @Measurement AS Measurement;

- REAL: REAL is also an approximate numeric type.
        Storage: 4 bytes.
        Approximate precision: 7 decimal digits.
  EX: DECLARE @Value REAL = 123.4567;
      SELECT @Value AS Result;

- BIT: BIT stores Boolean-style values.
        Possible values:
        - 0 = False
        - 1 = True
        - NULL = Unknown / missing value
  EX: CREATE TABLE EmployeeStatus
(
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    IsActive BIT
);


Real-world applications:
- IsActive
- IsMarried
- IsVerified
- IsAvailable

*/

/*

Basic – 3 Questions
1. Create a table called Students with StudentID, StudentAge, and Marks. The age must support values from 0 to 255, and marks must support two decimal places.

2. Create a table called CompanyDetails with EmployeeCount and Population. The employee count will never exceed 30,000, and the population may exceed 2 billion.

3. Create a table called ProductDetails with ProductID, ProductPrice, and IsAvailable. The price must support two decimal places, and availability should store True or False.
Intermediate – 4 Questions
4. Create a table called BankTransactions with TransactionID, AccountBalance, and TransactionAmount. Both monetary values must support two decimal places and exact precision.

5. Create a table called ScientificMeasurements with MeasurementID and MeasurementValue. The measurement requires approximate precision of around 7 significant digits.

6. Create a table called EmployeeAttendance with EmployeeID, DaysPresent, and IsPresent. Days present will never exceed 255.

7. Create a table called VehicleDetails with VehicleID, EngineCapacity, and Mileage. Engine capacity requires whole numbers, while mileage can contain approximate decimal values with higher precision.
Advanced – 5 Questions
8. A financial application stores values with 12 total digits, including 4 digits after the decimal point. Create a suitable column definition.

9. A scientific application needs to store extremely precise approximate floating-point measurements. Choose a suitable definition and explain why.

10. Create a table called SalesPerformance with SalesID, SalesAmount, and PerformanceScore. Sales amounts require exact decimal precision, while performance scores can be approximate.

11. A company stores the number of registered users. The value can exceed the maximum supported by ordinary integer storage. Create a suitable table definition.

12. Create a table called EmployeeBenefits with EmployeeID, BonusAmount, IsEligible, and BenefitScore. Bonus must be exact with two decimal places, eligibility must support True/False, and the score requires approximate precision.

*/

--1
CREATE TABLE Students
(
    StudentID INT,
    StudentAge TINYINT,
    Marks DECIMAL(5,2)
);

SELECT *
FROM Students;

--2
CREATE TABLE CompanyDetails
(
    EmployeeCount SMALLINT,
    Population BIGINT
);

SELECT *
FROM CompanyDetails;

--3
CREATE TABLE ProductDetails
(
    ProductID INT,
    ProductPrice DECIMAL(10,2),
    IsAvailable BIT
);

SELECT *
FROM ProductDetails;

--4
CREATE TABLE BankTransactions
(
    TransactionID INT,
    AccountBalance DECIMAL(10,2),
    TransactionAmount DECIMAL(10,2)
);

SELECT *
FROM BankTransactions;

--5
CREATE TABLE ScientificMeasurements
(
    MeasurementID INT,
    MeasurementValue REAL
);

SELECT *
FROM ScientificMeasurements;

--6
CREATE TABLE EmployeeAttendance
(
    EmployeeID INT,
    DaysPresent TINYINT,
    IsPresent BIT
);

SELECT *
FROM EmployeeAttendance;

--7
CREATE TABLE VehicleDetails
(
    VehicleID INT,
    EngineCapacity INT,
    Mileage FLOAT
);

SELECT *
FROM VehicleDetails;

--8
CREATE TABLE FinancialMeasurements
(
    MeasurementID INT,
    MeasurementValue DECIMAL(12,4)
);

--9
CREATE TABLE PrecisionMeasurements
(
    MeasurementID INT,
    MeasurementValue FLOAT(53)
);

--10
CREATE TABLE SalesPerformance
(
    SalesID INT,
    SalesAmount DECIMAL(7,2),
    PerformanceScore FLOAT
);

SELECT *
FROM SalesPerformance;

--11
CREATE TABLE RegisteredUsers
(
    UserCount BIGINT
);

--12
CREATE TABLE EmployeeBenefits
(
    EmployeeID INT,
    BonusAmount DECIMAL(4,2),
    IsEligible BIT,
    BenefitScore FLOAT
);

SELECT *
FROM EmployeeBenefits;
