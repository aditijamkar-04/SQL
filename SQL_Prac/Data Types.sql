/*SQL Server Data Types:

Section 1 – Basic (Q1–Q6)
Q1. A company stores employee ages between 0 and 150. Which numeric data type would you select?

Q2. A banking application stores account balances with exactly two decimal places. Which data type would you prefer for accurate decimal storage?

Q3. A student table stores names in Marathi, Hindi and English. Which string data type should be selected?

Q4. A company stores employee joining dates without time. Which data type is appropriate?

Q5. A product table stores a fixed-length security code containing exactly 12 bytes. Which data type would you select?

Q6. A company needs a unique identifier for each customer that can be used across different databases. Which data type is appropriate?
Section 2 – Intermediate (Q7–Q13)
Q7. An application stores the population of a country, which may exceed 2 billion. Which numeric data type would you choose?

Q8. A scientific application stores approximate measurements with high floating-point precision. Which data type would you choose?

Q9. An employee code always contains exactly 6 ordinary English characters. Which string data type would you select?

Q10. An application stores the date and time of transactions, including seven fractional-second digits. Which data type would you choose?

Q11. A company stores small monetary values, and the supported range is sufficient for its business requirements. Which data type would you select?

Q12. An application stores a large multilingual description that may contain several languages and a large amount of text. Which data type would you choose?

Q13. A database column stores only two possible values: active or inactive, represented as 1 or 0. Which numeric data type is suitable?
Section 3 – Advanced (Q14–Q20)
Q14. An application stores product ratings such as 4.75 and 3.25. It needs exact decimal values with two digits after the decimal point. Which data type would you choose?

Q15. A company stores a meeting date and time, but minute-level precision is sufficient. Which data type would you select?

Q16. A database stores a large text description in ordinary non-Unicode English text. Which data type would you choose?

Q17. A system stores a number of employees that may exceed the maximum range of a regular 32-bit integer. Which data type is suitable?

Q18. A company stores structured employee information using XML tags such as Name, Department and Salary. Which data type would you select?

Q19. A column must automatically generate a new globally unique identifier whenever a record is inserted without providing an identifier. Write the appropriate column definition.

Q20. A company stores a vehicle's mileage as an approximate measurement. It does not require exact decimal calculations. Which data type would you select?

*/

/*

1. SMALLINT
2. DECIMAL(10,2)
3. NVARCHAR(100)
4. DATE
5. BINARY(12)
6. UNIQUEIDENTIFIER
7. BIGINT
8. FLOAT(53)
9. CHAR(6)
10. DATETIME2(7)
11. SMALLMONEY
12. NVARCHAR(MAX)
13. BIT
14. DECIMAL(4,2)
15. DATETIME
16. VARCHAR(MAX)
17. BIGINT
18. XML
19. StudentGUID UNIQUEIDENTIFIER DEFAULT NEWID()
20. REAL

*/
