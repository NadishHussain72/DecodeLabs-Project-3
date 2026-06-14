-- =============================================
-- Data Analytics Project 3 - SQL Data Analysis
-- Batch: 2026 | Powered by DecodeLabs
-- =============================================

-- =============================================
-- SECTION 1: BASIC FILTERING WITH WHERE CLAUSE
-- =============================================

-- Task 1.1: Equality filter - Find all Developers
SELECT * 
FROM Employees
WHERE Role = 'Developer';

-- Task 1.2: Comparison filter - Find employees with salary >= 50000
SELECT * 
FROM Employees
WHERE Salary >= 50000;

-- Task 1.3: Pattern matching - Find emails ending with @gmail.com
SELECT * 
FROM Employees
WHERE Email LIKE '%@gmail.com';

-- Task 1.4: Multiple conditions - Find Developers with salary > 60000
SELECT * 
FROM Employees
WHERE Role = 'Developer' AND Salary > 60000;

-- Task 1.5: Range filter - Find employees hired between 2020 and 2023
SELECT * 
FROM Employees
WHERE HireDate BETWEEN '2020-01-01' AND '2023-12-31';

-- =============================================
-- SECTION 2: GROUPING WITH GROUP BY
-- =============================================

-- Task 2.1: Count employees in each role
SELECT 
    Role, 
    COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Role;

-- Task 2.2: Average salary by role
SELECT 
    Role, 
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Role;

-- Task 2.3: Total salary sum by department
SELECT 
    DepartmentID,
    SUM(Salary) AS TotalSalaryExpense
FROM Employees
GROUP BY DepartmentID;

-- Task 2.4: Min, Max, and Count by role
SELECT 
    Role,
    COUNT(*) AS TotalEmployees,
    MIN(Salary) AS MinimumSalary,
    MAX(Salary) AS MaximumSalary,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Role;

-- Task 2.5: Multiple column grouping
SELECT 
    DepartmentID,
    Role,
    COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DepartmentID, Role
ORDER BY DepartmentID, Role;

-- =============================================
-- SECTION 3: HAVING CLAUSE (Filter grouped data)
-- =============================================

-- Task 3.1: Roles with average salary above 60000
SELECT 
    Role, 
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Role
HAVING AVG(Salary) > 60000;

-- Task 3.2: Departments with more than 10 employees
SELECT 
    DepartmentID,
    COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DepartmentID
HAVING COUNT(*) > 10;

-- Task 3.3: Roles with total salary expense > 500000
SELECT 
    Role,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Role
HAVING SUM(Salary) > 500000;

-- Task 3.4: Combined WHERE and HAVING
SELECT 
    Role,
    COUNT(*) AS EmployeeCount,
    AVG(Salary) AS AverageSalary
FROM Employees
WHERE HireDate >= '2021-01-01'
GROUP BY Role
HAVING COUNT(*) >= 3;

-- =============================================
-- SECTION 4: ORDER BY WITH ALIAS (Avoiding Alias Trap)
-- =============================================

-- Task 4.1: Sort by calculated column (CORRECT way)
-- WRONG: WHERE AnnualSalary > 600000 (alias doesn't exist yet)
-- CORRECT:
SELECT 
    Name,
    Role,
    Salary,
    Salary * 12 AS AnnualSalary
FROM Employees
WHERE Salary * 12 > 600000
ORDER BY AnnualSalary DESC;

-- Task 4.2: Sort by multiple columns
SELECT 
    Role,
    Name,
    Salary
FROM Employees
ORDER BY Role ASC, Salary DESC;

-- Task 4.3: Sort by aggregate result
SELECT 
    Role,
    AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY Role
ORDER BY AvgSalary DESC;

-- =============================================
-- SECTION 5: COMPLETE QUERIES (Proper Execution Order)
-- =============================================
-- Execution Order: FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY

-- Task 5.1: Complete analytics query
SELECT 
    Role,
    COUNT(*) AS TotalEmployees,
    AVG(Salary) AS AvgSalary,
    MAX(Salary) AS HighestSalary,
    MIN(Salary) AS LowestSalary
FROM Employees
WHERE HireDate >= '2020-01-01'
GROUP BY Role
HAVING COUNT(*) > 5
ORDER BY AvgSalary DESC;

-- Task 5.2: Department performance report
SELECT 
    DepartmentID,
    Role,
    COUNT(*) AS Count,
    SUM(Salary) AS TotalSalary,
    AVG(Salary) AS AverageSalary,
    MAX(Salary) AS MaxSalary
FROM Employees
WHERE Salary > 30000
GROUP BY DepartmentID, Role
HAVING COUNT(*) >= 3
ORDER BY TotalSalary DESC;

-- =============================================
-- SECTION 6: ADVANCED AGGREGATIONS
-- =============================================

-- Task 6.1: Using COUNT(*) vs COUNT(column) - NULL handling
SELECT 
    Role,
    COUNT(*) AS AllRows,
    COUNT(Email) AS NonNullEmails,
    COUNT(DISTINCT DepartmentID) AS UniqueDepartments
FROM Employees
GROUP BY Role;

-- Task 6.2: Percentage calculation
SELECT 
    Role,
    COUNT(*) AS EmployeeCount,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM Employees), 2) AS PercentageOfTotal
FROM Employees
GROUP BY Role
ORDER BY PercentageOfTotal DESC;

-- Task 6.3: Running total (if your database supports window functions)
SELECT 
    Name,
    Role,
    Salary,
    SUM(Salary) OVER (PARTITION BY Role ORDER BY Salary DESC) AS RunningTotalByRole
FROM Employees;

-- =============================================
-- SECTION 7: DATA VALIDATION QUERIES
-- =============================================

-- Task 7.1: Check for NULL values
SELECT 
    COUNT(*) AS TotalRows,
    SUM(CASE WHEN Role IS NULL THEN 1 ELSE 0 END) AS NullRoles,
    SUM(CASE WHEN Salary IS NULL THEN 1 ELSE 0 END) AS NullSalaries
FROM Employees;

-- Task 7.2: Find duplicate emails
SELECT 
    Email,
    COUNT(*) AS DuplicateCount
FROM Employees
GROUP BY Email
HAVING COUNT(*) > 1;

-- =============================================
-- END OF PROJECT 3 SQL ANALYSIS
-- =============================================