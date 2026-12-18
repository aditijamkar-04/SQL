/* Currency and Other Data Types:

1. MONEY
Definition: MONEY stores monetary values such as salaries, prices, payments, and account balances.
- Storage: 8 bytes
- Range: -922,337,203,685,477.5808 to +922,337,203,685,477.5807
- Precision: 4 digits after the decimal point.
Syntax: ColumnName MONEY
Example:
CREATE TABLE EmployeeSalary
(
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    Salary MONEY
);
INSERT INTO EmployeeSalary
VALUES (1, 'Aditi', 45000.75);
SELECT * FROM EmployeeSalary;

2. SMALLMONEY
Definition: SMALLMONEY stores monetary values but supports a smaller range than MONEY.
- Storage: 4 bytes
- Range: -214,748.3648 to +214,748.3647
- Precision: 4 digits after the decimal point.
Syntax: ColumnName SMALLMONEY
Example:
CREATE TABLE ProductPrice
(
    ProductID INT,
    ProductName VARCHAR(50),
    Price SMALLMONEY
);
INSERT INTO ProductPrice
VALUES (101, 'Keyboard', 850.50);
SELECT * FROM ProductPrice;

3. BINARY(n)
Definition: BINARY(n) stores fixed-length binary data.
Binary data means information stored as bytes rather than ordinary readable text.
- Storage: Exactly n bytes.
- Range of n: 1 to 8000.
- If the supplied value is shorter than n, SQL Server pads it with zero bytes.
Syntax: ColumnName BINARY(n)
Example:
CREATE TABLE EmployeeCodes
(
    EmployeeID INT,
    SecurityCode BINARY(4)
);
INSERT INTO EmployeeCodes
VALUES (1, 0x123456);
SELECT * FROM EmployeeCodes;

4. UNIQUEIDENTIFIER
Definition: UNIQUEIDENTIFIER stores a globally unique identifier (GUID).

It is used to identify records uniquely, even across different systems or databases.
- Storage: 16 bytes
- Format: xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
Syntax:ColumnName UNIQUEIDENTIFIER
Example:
CREATE TABLE CustomerDetails
(
    CustomerID UNIQUEIDENTIFIER,
    CustomerName VARCHAR(50)
);
INSERT INTO CustomerDetails
VALUES (NEWID(), 'Aditi');
SELECT * FROM CustomerDetails;

5. XML
Definition: XML stores XML-formatted data in SQL Server.
XML stands for Extensible Markup Language.
It stores structured information using tags.
Syntax: ColumnName XML
Example:
CREATE TABLE EmployeeDetails
(
    EmployeeID INT,
    EmployeeData XML
);

INSERT INTO EmployeeDetails
VALUES
(
    1,
    '<Employee>
        <Name>Aditi</Name>
        <Department>AI and Data Science</Department>
        <Salary>45000</Salary>
    </Employee>'
);
SELECT * FROM EmployeeDetails;


Data type	           Purpose	                          Storage
MONEY	               Large-range monetary values	      8 bytes
SMALLMONEY	         Smaller-range monetary values	    4 bytes
BINARY(n)	           Fixed-length binary data	          n bytes
UNIQUEIDENTIFIER	   Globally unique identifier	        16 bytes
XML	                 Structured XML data	              Variable

*/

/*

Basic (1–3)
Q1. Create EmployeePayment with:
- EmployeeID
- EmployeeName
- Salary (monetary value with a large supported range)
Q2. Create ProductInformation with:
- ProductID
- ProductName
- Price (monetary value with a smaller supported range)
Q3. Create EmployeeSecurity with:
- EmployeeID
- SecurityCode (fixed-length binary value of 4 bytes)
Intermediate (4–7)
Q4. Create CustomerRecords with:
- CustomerID (globally unique identifier)
- CustomerName
Q5. Create EmployeeDocuments with:
- EmployeeID
- EmployeeData (structured XML information)
Q6. Create OrderPayments with:
- PaymentID
- PaymentAmount (monetary value with a large supported range)
- RefundAmount (monetary value with a smaller supported range)
Q7. Create ProductSecurity with:
- ProductID
- ProductCode (fixed-length binary value of 8 bytes)
Advanced (8–12)
Q8. Create StudentRecords with:
- StudentID
- StudentGUID (unique identifier generated automatically when inserting a record using a SQL Server function)
Q9. A company stores employee information in a structured XML document. Create CompanyEmployees with:
- EmployeeID
- EmployeeDetails (XML data)
Q10. Create TransactionDetails with:
- TransactionID
- TransactionGUID (globally unique identifier)
- TransactionAmount (large-range monetary value)
Q11. Create InventorySecurity with:
- InventoryID
- SecurityHash (fixed-length binary value of 16 bytes)
Q12. Create FinancialRecords with:
- RecordID
- TotalAmount (large-range monetary value)
- TaxAmount (smaller-range monetary value)
- RecordGUID (globally unique identifier)

*/

--1
CREATE TABLE EmployeePayment (
EmployeeID INT,
EmployeeName VARCHAR(50),
Salary MONEY
);

--2
CREATE TABLE ProductInformation (
ProductID INT,
ProductName VARCHAR(50),
Price SMALLMONEY
);

--3
CREATE TABLE EmployeeSecurity (
EmployeeID INT,
SecurityCode BINARY(4)
);

--4
CREATE TABLE CustomerRecords (
CustomerID UNIQUEIDENTIFIER,
CustomerName VARCHAR(50)
);

--5
CREATE TABLE EmployeeDocuments (
EmployeeID INT,
EmployeeData XML
);

--6
CREATE TABLE OrderPayments (
  PaymentID INT,
  Paymentamount MONEY,
  Refundamount SMALLMONEY
  );

--7
CREATE TABLE ProductSecurity (
ProductID INT,
ProductCode BINARY(8)
);

--8
CREATE TABLE StudentRecords (
StudentID INT,
StudentGUID UNIQUEIDENTIFIER DEFAULT NEWID()
);

--9
CREATE TABLE CompanyEmployees (
EmployeeID INT, 
EmployeeDetails XML
  );
  
--10
CREATE TABLE TransactionDetails (
TransactionID INT,
TransactionGUID UNIQUEIDENTIFIER,
TransactionAmount MONEY
  );

--11
CREATE TABLE InventorySecurity (
InventoryID INT,
SecurityHash BINARY(16)
  );

--12
CREATE TABLE FinancialRecords (
RecordID INT,
TotalAmount MONEY,
TaxAmount SMALLMONEY,
RecordGUID UNIQUEIDENTIFIER
);
