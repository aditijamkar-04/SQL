/* Character / String Data Types:

1. CHAR(n): stores fixed-length, non-Unicode character data.
  Syntax: CHAR(n)
  EX: DECLARE @Gender CHAR(10) = 'Male';
      SELECT @Gender AS Gender,
       LEN(@Gender) AS Character_Count,
       DATALENGTH(@Gender) AS Storage_Bytes;

2. VARCHAR(n): stores variable-length, non-Unicode character data.
  Syntax: VARCHAR(n)
  EX: DECLARE @EmployeeName VARCHAR(50) = 'Aditi';
  SELECT @EmployeeName AS EmployeeName,
       LEN(@EmployeeName) AS Character_Count,
       DATALENGTH(@EmployeeName) AS Storage_Bytes;

3. VARCHAR(MAX):stores large variable-length, non-Unicode character data.
It can store up to approximately 2 GB of data (2^31 − 1 bytes).
  Syntax: 
  EX: 
CREATE TABLE ProductDescriptions
(
    ProductID INT,
    ProductDescription VARCHAR(MAX)
);

4. NCHAR(n): stores fixed-length Unicode character data.
Unicode supports a wide range of characters, including many international scripts.
  Syntax: NCHAR(n)
  EX:
DECLARE @NativeName NCHAR(20) = N'आदिती';
SELECT @NativeName AS NativeName,
       LEN(@NativeName) AS Character_Count,
       DATALENGTH(@NativeName) AS Storage_Bytes;

5. NVARCHAR(n): stores variable-length Unicode character data.
  Syntax: NVARCHAR(n)
  EX:
DECLARE @StudentName NVARCHAR(50) = N'आदिती';

SELECT @StudentName AS StudentName,
       LEN(@StudentName) AS Character_Count,
       DATALENGTH(@StudentName) AS Storage_Bytes;

6. NVARCHAR(MAX): stores large variable-length Unicode character data.
It can store up to approximately 2 GB of data (2^31 − 1 bytes).
  Syntax: 
  EX: CREATE TABLE CustomerDocuments
(
    CustomerID INT,
    DocumentText NVARCHAR(MAX)
);

7. LEN() vs DATALENGTH()
These are useful when understanding string storage.
- LEN() returns the number of characters, excluding trailing spaces.
- DATALENGTH() returns the number of bytes used by the expression.
EX: 
DECLARE @A CHAR(10) = 'SQL';
DECLARE @B VARCHAR(10) = 'SQL';

SELECT
    LEN(@A) AS Char_Length,
    DATALENGTH(@A) AS Char_Bytes,
    LEN(@B) AS Varchar_Length,
    DATALENGTH(@B) AS Varchar_Bytes;

*/

/*

Basic – 3 Questions
Q1. Create a table called EmployeeInfo with EmployeeID, Gender, and EmployeeName. Gender will always contain exactly one character, while employee names can have different lengths up to 100 characters.

Q2. Create a table called StudentInfo with StudentID and NativeName. The name may contain Marathi, Hindi or other international-language characters, with a maximum declared length of 100.

Q3. Create a table called CountryDetails with CountryCode and CountryName. The country code always contains exactly two non-Unicode characters, while the country name has variable length up to 50 characters.
Intermediate – 4 Questions
Q4. Create a table called CustomerDetails with CustomerID, Email, and Address. Email can contain up to 150 bytes, and address can contain up to 250 bytes. Both fields contain ordinary non-Unicode text.

Q5. Create a table called ProductDetails with ProductID and ProductDescription. Product descriptions can contain a very large amount of non-Unicode text.

Q6. Create a table called InternationalStudents with StudentID and StudentName. Student names must support international languages and can vary in length up to 100.

Q7. Create a table called EmployeeCodes with EmployeeID, DepartmentCode, and EmployeeName. Department codes always contain exactly five Unicode characters, while employee names are variable-length non-Unicode text up to 80 characters.
Advanced – 5 Questions
Q8. A company stores multilingual customer feedback. Feedback can be extremely long and may contain Marathi, Hindi, Japanese and other scripts. Create a suitable table.

Q9. A database stores a fixed-length identifier containing exactly 10 ordinary non-Unicode characters and a variable-length description containing up to 500 characters. Create a suitable table.

Q10. Create a table called WebsiteContent with PageID and PageContent. Page content may contain a large amount of multilingual text.

Q11. A company stores product codes that always contain exactly eight ordinary non-Unicode characters. Product names may contain different international languages and vary in length up to 200. Create a suitable table.

Q12. Create a table called ApplicationLogs with LogID, StatusCode, Message, and ErrorDetails. Status codes always contain exactly three ordinary non-Unicode characters, messages have variable length up to 200 characters, and error details may contain very large multilingual text.

*/

--1
CREATE TABLE EmployeeInfo
(
  EmployeeID INT, 
  Gender CHAR(1), 
  EmployeeName VARCHAR(100)
);

--2
CREATE TABLE StudentInfo
(
  StudentID INT, 
  NativeName NVARCHAR(100)
);

--3
CREATE TABLE CountryDetails
(
  CountryCode CHAR(2),
  CountryName VARCHAR(50)
);

--4
CREATE TABLE CustomerDetails
(
  CustomerID INT, 
  Email VARCHAR(150), 
  Address VARCHAR(250)
);

--5
CREATE TABLE ProductDetails
(
  ProductID INT, 
   ProductDescription VARCHAR(MAX)
);

--6
CREATE TABLE InternationalStudents
(
  StudentID INT,  
  StudentName NVARCHAR(100)
);

--7
CREATE TABLE EmployeeCodes
(
  EmployeeID INT, 
  DepartmentCode NCHAR(5), 
  EmployeeName VARCHAR(80)
);

--8
CREATE TABLE customer_feedback
(
  Feedback NVARCHAR(MAX)
);

--9
CREATE TABLE database
(
  identifier CHAR(10), 
  description VARCHAR(500)
);

--10
CREATE TABLE WebsiteContent
(
  PageID INT, 
  PageContent NVARCHAR(MAX)
);

--11
CREATE TABLE product
(
  product_codes CHAR(8), 
  Product_names NVARCHAR(200)
);

--12
CREATE TABLE ApplicationLogs
(
  LogID INT, 
  StatusCode CHAR(3), 
  Message VARCHAR(200),
  ErrorDetails NVARCHAR(MAX)
);
