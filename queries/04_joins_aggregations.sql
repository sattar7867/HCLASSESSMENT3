USE hcl_sql_assessment3;

SELECT e.Employee_ID, e.Employee_Name, d.Department_Name
FROM Employee e
INNER JOIN Department d
    ON e.Department_ID = d.Department_ID
ORDER BY e.Employee_ID;

SELECT e.Employee_ID, e.Employee_Name, e.Department_ID, d.Department_Name
FROM Employee e
LEFT JOIN Department d
    ON e.Department_ID = d.Department_ID
ORDER BY e.Employee_ID;

SELECT e.Employee_ID, e.Employee_Name, d.Department_ID, d.Department_Name
FROM Employee e
RIGHT JOIN Department d
    ON e.Department_ID = d.Department_ID
ORDER BY d.Department_ID, e.Employee_ID;

SELECT e.Employee_ID, e.Employee_Name, d.Department_ID, d.Department_Name
FROM Employee e
LEFT JOIN Department d
    ON e.Department_ID = d.Department_ID
UNION
SELECT e.Employee_ID, e.Employee_Name, d.Department_ID, d.Department_Name
FROM Employee e
RIGHT JOIN Department d
    ON e.Department_ID = d.Department_ID;

SELECT d.Department_ID, d.Department_Name, COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
LEFT JOIN Employee e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
ORDER BY d.Department_ID;

SELECT d.Department_ID, d.Department_Name, ROUND(AVG(e.Salary), 2) AS Avg_Salary
FROM Department d
LEFT JOIN Employee e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
ORDER BY d.Department_ID;

SELECT d.Department_ID, d.Department_Name, COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
INNER JOIN Employee e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
HAVING COUNT(e.Employee_ID) > 1
ORDER BY d.Department_ID;

SELECT
    MAX(Salary) AS Max_Salary,
    MIN(Salary) AS Min_Salary
FROM Employee;

SELECT d.Department_ID, d.Department_Name, COALESCE(SUM(e.Salary), 0) AS Total_Salary_Expenditure
FROM Department d
LEFT JOIN Employee e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
ORDER BY d.Department_ID;

SELECT d.Department_Name, COUNT(e.Employee_ID) AS High_Earner_Count
FROM Department d
LEFT JOIN Employee e
    ON d.Department_ID = e.Department_ID
   AND e.Salary > 50000
GROUP BY d.Department_ID, d.Department_Name
ORDER BY d.Department_ID;
