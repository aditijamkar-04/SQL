/* String Functions: ASCII(), CHAR(), UNICODE(), NCHAR()

1. ASCII(): Returns the ASCII numeric code of the first character in a string.
  Syntax: ASCII(character_expression)
  EX: SELECT ASCII('A') AS Code;     ---> 65
  EX: SELECT ASCII('a') AS Code;     ---> 97
  EX: SELECT ASCII('Rahul') AS Code;   ---> 82 (Why 82? Because ASCII reads only the first character R)

Character	ASCII code
A	        65
B	        66
Z	        90
a	        97
b	        98
z	        122
0	        48
9	        57

2. CHAR(): Converts an integer ASCII code into a character.
It is the opposite direction of ASCII() for supported ASCII values.
  Syntax: CHAR(integer_expression)
  EX: SELECT CHAR(65) AS Character;    ---> A
  EX: SELECT CHAR(42) AS Symbol;       ---> *
  EX: SELECT CHAR(ASCII('A')) AS Result; --> A (A → ASCII() → 65 → CHAR() → A)


3. UNICADE(): Returns the Unicode numeric value of the first character in a string.
Unicode supports a much larger range of characters than traditional ASCII, including characters from different languages.
  Syntax: UNICODE(character_expression)
  EX: SELECT UNICODE('A') AS UnicodeCode;   ---> 65
  EX: SELECT UNICODE('₹') AS UnicodeCode;   ---> 8377
  EX: SELECT UNICODE('अ') AS UnicodeCode;   --> 2309


4. NCHAR(): Converts a Unicode integer code into a Unicode character.
  Syntax: NCHAR(integer_expression)
  EX: SELECT NCHAR(65) AS Character;     --> A
  EX: SELECT NCHAR(8377) AS CurrencySymbol;  --> ₹

ASCII() and UNICODE() → characters into numbers.
CHAR() and NCHAR() → numbers into characters.

*/

/*

Q1. Display each employee's name and the ASCII code of the first character in their name.

Q2. Convert ASCII code 65 into its corresponding character.

Q3. Display the Unicode code of the first character of each employee's name.

Q4. Display each employee's name and convert the ASCII code of its first character back into a character.

Q5. Display the ASCII codes of the first characters of all departments.

Q6. Convert the ASCII codes 97, 98, 99, 48, and 49 into their respective characters.

Q7. Display the Unicode code of the first character of each employee's department using Unicode-aware text.

Q8. Display the Unicode code of the rupee symbol ₹.

Q9. Convert Unicode code 8377 into its corresponding character.

Q10. Display the Unicode code of the first character of each employee name, and convert that code back into a character in another column.

Q11. Generate the Hindi character अ using its Unicode code and display it with the text Hindi Character:.

Q12. Create a report for each employee displaying:
- EmployeeName
- ASCII code of the first character
- Unicode code of the first character
- Character generated from that ASCII code
- Character generated from that Unicode code

*/

--1
SELECT EmployeeName,
       ASCII(EmployeeName)
FROM Employees;

--2
SELECT CHAR(65)
FROM Employees;

--3
SELECT UNICODE(EmployeeName)
FROM Employees;

--4
SELECT EmployeeName,
       CHAR(ASCII(EmployeeName))
FROM Employees;

--5
SELECT ASCII(Department)
FROM Employees;

--6
SELECT CHAR(97),
       CHAR(98),
       CHAR(99),
       CHAR(48),
       CHAR(49)
FROM Employees;

--7
SELECT UNICODE(Department)
FROM Employees;

--8
SELECT UNICODE(N'₹') AS RupeeCode;

--9
SELECT NCHAR(8377)
FROM Employees;

--10
SELECT EmployeeName,
       UNICODE(EmployeeName) AS UnicodeCode,
       NCHAR(UNICODE(EmployeeName)) AS GeneratedCharacter
FROM Employees;

--11
SELECT CONCAT('Hindi Character: ', NCHAR(2309)) AS Result;

--12
SELECT EmployeeName,
       ASCII(EmployeeName),
       UNICODE(EmployeeName),
       CHAR(ASCII(EmployeeName)),
       NCHAR(UNICODE(EmployeeName))
FROM Employees;
