/* CASE Statement (Simple CASE & Searched CASE):

1. What is a CASE statement?
The CASE statement is used to apply conditional logic in SQL.

2. Simple CASE Statement
A Simple CASE compares one expression against multiple possible values.
Syntax:
CASE expression
    WHEN value1 THEN result1
    WHEN value2 THEN result2
    WHEN value3 THEN result3
    ELSE default_result
END
EX:
SELECT
    EmployeeName,
    DeptID,
    CASE DeptID
        WHEN 1 THEN 'HR'
        WHEN 2 THEN 'Sales'
        WHEN 3 THEN 'IT'
        ELSE 'Other'
    END AS DepartmentName
FROM Employees;

3. Searched CASE Statement
A Searched CASE checks multiple independent conditions.
Syntax:
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    WHEN condition3 THEN result3
    ELSE default_result
END
EX:
SELECT
    EmployeeName,
    Salary,
    CASE
        WHEN Salary >= 50000 THEN 'High Salary'
        WHEN Salary >= 30000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS SalaryCategory
FROM Employees;


Use this Employees table for all questions:
EmployeeID	EmployeeName	Salary	Bonus	DeptID	PerformanceScore
101	        Aditi	        25000	  2000	1	      85
102	        Rahul	        45000	  5000	2	      90
103	        Priya	        35000	  NULL	1	      75
104	        Aman	        55000	  7000	3	      95
105	        Sneha	        30000	  3000	2	      80
106	        Karan	        60000	  8000	3	      88
107	        Neha	        40000	  4000	1	      92
108	        Rohan	        20000	  1000	2	      70
109	        Pooja	        50000	  6000	3	      98
110	        Arjun	        32000	  NULL	1	      65


*/

/*

Basic – 3 Questions
1. Display EmployeeName, DeptID, and a new column named DepartmentName. Show:
- 1 → HR
- 2 → Sales
- 3 → IT
- Any other value → Other.
2. Display EmployeeName, Salary, and a new column named SalaryCategory:
- Salary greater than or equal to 50000 → High
- Salary greater than or equal to 30000 → Medium
- Otherwise → Low.
3. Display EmployeeName, PerformanceScore, and a new column named PerformanceCategory:
- 90 or above → Excellent
- 80 or above → Good
- 70 or above → Average
- Otherwise → Poor.
Intermediate – 4 Questions
4. Display EmployeeName, Salary, and a new column named BonusCategory:
- Bonus greater than or equal to 6000 → High Bonus
- Bonus greater than or equal to 3000 → Medium Bonus
- Otherwise → Low Bonus.
5. Display EmployeeName, DeptID, and a new column named DepartmentType:
- Department 1 or 2 → Common Department
- Department 3 → Technical Department
- Otherwise → Other Department.
6. Display EmployeeName, Salary, and a new column named SalaryStatus:
- Salary greater than 50000 → Above 50000
- Salary equal to 50000 → Exactly 50000
- Otherwise → Below 50000.
7. Display EmployeeName, PerformanceScore, and a new column named Result:
- Score greater than or equal to 80 → Pass
- Otherwise → Fail.
Advanced – 5 Questions
8. Display EmployeeName, Salary, and a new column named EmployeeLevel:
- Salary greater than or equal to 55000 → Senior
- Salary greater than or equal to 40000 → Mid-Level
- Salary greater than or equal to 30000 → Junior
- Otherwise → Trainee.
9. Display EmployeeName, DeptID, and Salary. Arrange employees in this custom department order: IT first, Sales second, HR third.

10. Display EmployeeName, Salary, and PerformanceScore. Create a new column named EmployeeRating:
- Salary greater than or equal to 50000 AND performance score greater than or equal to 90 → Outstanding
- Salary greater than or equal to 40000 → Good
- Otherwise → Needs Improvement.
11. Display the total number of employees in each salary category using a single query:
- Salary greater than or equal to 50000 → High
- Salary greater than or equal to 30000 → Medium
- Otherwise → Low.
12. Display EmployeeName, Bonus, and a new column named BonusStatus:
- Bonus greater than or equal to 6000 → Excellent Bonus
- Bonus greater than or equal to 3000 → Good Bonus
- Otherwise → No or Low Bonus.

*/

--1
SELECT
    EmployeeName,
    DeptID,
    CASE DeptID
        WHEN 1 THEN 'HR'
        WHEN 2 THEN 'Sales'
        WHEN 3 THEN 'IT'
        ELSE 'Other'
    END AS DepartmentName
FROM Employees;

--2
SELECT
    EmployeeName,
    Salary,
    CASE 
        WHEN Salary>=50000 THEN 'High'
        WHEN Salary>=30000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;

--3
SELECT
    EmployeeName,
    PerformanceScore,
    CASE 
        WHEN PerformanceScore>=90 THEN 'Excellent'
        WHEN PerformanceScore>=80 THEN 'Good'
        WHEN PerformanceScore>=70 THEN 'Average'
        ELSE 'Poor'
    END AS PerformanceCategory
FROM Employees;

--4
SELECT
    EmployeeName,
    Salary,
    CASE 
        WHEN Bonus>=6000 THEN 'High Bonus'
        WHEN Bonus>=3000 THEN 'Medium Bonus'
        ELSE 'Low Bonus'
    END AS BonusCategory
FROM Employees;

--5
SELECT
    EmployeeName,
    DeptID,
    CASE 
        WHEN DeptID=1 or DeptID=2 THEN 'Common Department'
        WHEN DeptID=3 THEN 'Technical Department'
        ELSE 'Other Department.'
    END AS DepartmentType
FROM Employees;

--6
SELECT
    EmployeeName,
    Salary,
    CASE 
        WHEN Salary>50000 THEN 'Above 50000'
        WHEN Salary=50000 THEN 'Exactly 50000'
        ELSE 'Below 50000'
    END AS SalaryStatus
FROM Employees;

--7
SELECT
    EmployeeName,
    PerformanceScore,
    CASE 
        WHEN PerformanceScore>=80 THEN 'pass'
        ELSE 'Fail'
    END AS Result
FROM Employees;

--8
SELECT
    EmployeeName,
    Salary,
    CASE 
        WHEN Salary>=55000 THEN 'Senior'
        WHEN Salary>=40000 THEN 'Mid-Level'
        WHEN Salary>=30000 THEN 'Junior'
        ELSE 'Trainee'
    END AS EmployeeLevel
FROM Employees;

--9
SELECT
    EmployeeName,
    DeptID,
    Salary
FROM Employees
ORDER BY
    CASE DeptID
        WHEN 3 THEN 1
        WHEN 2 THEN 2
        WHEN 1 THEN 3
        ELSE 4
    END;

--10
SELECT
    EmployeeName,
    Salary,
    PerformanceScore,
    CASE
        WHEN Salary >= 50000 AND PerformanceScore >= 90
            THEN 'Outstanding'
        WHEN Salary >= 40000
            THEN 'Good'
        ELSE 'Needs Improvement'
    END AS EmployeeRating
FROM Employees;

--11
SELECT
    SalaryCategory,
    COUNT(*) AS TotalEmployees
FROM
(
    SELECT
        CASE
            WHEN Salary >= 50000 THEN 'High'
            WHEN Salary >= 30000 THEN 'Medium'
            ELSE 'Low'
        END AS SalaryCategory
    FROM Employees
) AS EmployeeCategories
GROUP BY SalaryCategory;

--12
SELECT
    EmployeeName,
    Bonus,
    CASE
        WHEN Bonus >= 6000 THEN 'Excellent Bonus'
        WHEN Bonus >= 3000 THEN 'Good Bonus'
        ELSE 'No or Low Bonus'
    END AS BonusStatus
FROM Employees;
