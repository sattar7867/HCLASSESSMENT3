# Part F – AI-Assisted SQL Generation and Validation (Questions 41–46 & Task 6)

This document records AI-generated SQL queries, independent validation checks against the `Department` / `Employee` schema, identified issues, and corrected MySQL 8.0 queries.

---

## Q41. Join `Employee` and `Department`
**Prompt given to AI:** *"Write a MySQL query to join Employee and Department and show employee names with their department names."*

**AI-Generated Query:**
```sql
SELECT e.Employee_Name, d.Department_Name
FROM Employee e
INNER JOIN Department d ON e.Department_ID = d.Department_ID;
```
**Validation:**
- Table names (`Employee`, `Department`) match schema: **Yes**.
- Column names (`Employee_Name`, `Department_Name`, `Department_ID`) match schema: **Yes**.
- Join condition (`e.Department_ID = d.Department_ID`) uses the foreign key to primary key relationship without Cartesian product duplicates: **Yes**.
- Note on `NULL`: `INNER JOIN` intentionally excludes `Arjun` (`Department_ID IS NULL`); use `LEFT JOIN` if unmatched employees must be included.

---

## Q42. Calculate Average Salary per Department
**Prompt given to AI:** *"Write a MySQL query to calculate average salary per department."*

**AI-Generated Query:**
```sql
SELECT d.Department_Name, ROUND(AVG(e.Salary), 2) AS Average_Salary
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;
```
**Validation:**
- `GROUP BY` includes both `d.Department_ID` and `d.Department_Name`, which satisfies MySQL 8.0 `ONLY_FULL_GROUP_BY` mode and avoids collapsing two departments if names ever overlapped.
- `LEFT JOIN` ensures departments without employees still appear rather than being silently dropped.

---

## Q43. Fix Broken `GROUP BY` Query
**Given AI Query (with defect):**
```sql
SELECT Department_ID, AVG(Salary) FROM Employee;
```
**Issue Identified:**
- `AVG(Salary)` is an aggregate function, while `Department_ID` is a non-aggregated column missing from a `GROUP BY` clause.
- In MySQL 8.0 (with default `ONLY_FULL_GROUP_BY` SQL mode enabled), this fails with **Error 1140**: *"In aggregated query without GROUP BY, expression #1 of SELECT list contains nonaggregated column 'Employee.Department_ID'"*.

**Corrected Query:**
```sql
SELECT
    Department_ID,
    ROUND(AVG(Salary), 2) AS Avg_Salary
FROM Employee
GROUP BY Department_ID;
```

---

## Q44. Fix `INNER JOIN` When All Departments Are Required
**Requirement:** Display every department, including departments without employees.

**Defective AI Query:**
```sql
SELECT d.Department_ID, d.Department_Name, e.Employee_Name
FROM Department d
INNER JOIN Employee e ON d.Department_ID = e.Department_ID;
```
**Issue Identified:**
- `INNER JOIN` returns only departments that have at least one matching row in `Employee`. Any department with zero employees is excluded from the result.

**Corrected Query:**
```sql
SELECT d.Department_ID, d.Department_Name, e.Employee_Name
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
ORDER BY d.Department_ID, e.Employee_ID;
```

---

## Q45. Employees Earning More Than Overall Average Salary
**AI-Generated Query:**
```sql
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Salary > (SELECT AVG(Salary) FROM Employee);
```
**Subquery Validation:**
- On the sample dataset (`45000, 55000, 60000, 40000, 35000, 65000`), `SUM = 300000`, `COUNT = 6`, so overall `AVG(Salary) = 50000.00`.
- Employees with `Salary > 50000.00`: `Priya` (`55000`), `Kiran` (`60000`), and `Meena` (`65000`).
- Validated: `AVG()` cannot be placed directly in a `WHERE` clause (`WHERE Salary > AVG(Salary)` is invalid SQL), so using a scalar subquery is correct.

---

## Q46 & Practice Task 6. Department Summary (Name, Employee Count, Average Salary, Max Salary)
**Initial AI Draft (potential issues to check):**
```sql
SELECT d.Department_Name, COUNT(*) AS Employee_Count, AVG(e.Salary) AS Avg_Salary, MAX(e.Salary) AS Max_Salary
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_Name;
```
**Issues Identified during Validation:**
1. **`COUNT(*)` vs `COUNT(e.Employee_ID)`:** With a `LEFT JOIN`, a department having 0 employees produces 1 row with `e.Employee_ID = NULL`. `COUNT(*)` would wrongly report `1` instead of `0`! `COUNT(e.Employee_ID)` counts non-null employees accurately (`0` for empty departments).
2. **`GROUP BY` Key:** Grouping by `(d.Department_ID, d.Department_Name)` guarantees one row per department by primary key.
3. **`NULL` Formatting:** `AVG(e.Salary)` and `MAX(e.Salary)` return `NULL` for empty departments; `COALESCE(..., 0.00)` makes reports cleaner when numeric zeros are desired.

**Corrected & Validated Query:**
```sql
SELECT
    d.Department_ID,
    d.Department_Name,
    COUNT(e.Employee_ID) AS Employee_Count,
    COALESCE(ROUND(AVG(e.Salary), 2), 0.00) AS Avg_Salary,
    COALESCE(MAX(e.Salary), 0.00) AS Max_Salary
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
ORDER BY d.Department_ID;
```

---

## AI Validation Checklist
- [x] **Does the query satisfy the exact requirement?** Verified against each prompt (including empty departments and `NULL` `Department_ID` cases).
- [x] **Are table and column names correct?** Verified against `Department`, `Employee`, and `Project` definitions.
- [x] **Are join keys correct and are unintended duplicate rows avoided?** All joins use `Department_ID` PK–FK; `Employee` is not needlessly joined with `Project` when summarizing only employee metrics (avoiding fan-out multiplication).
- [x] **Are `NULL` values handled appropriately?** Checked `LEFT JOIN` behavior, `COUNT(e.Employee_ID)` vs `COUNT(*)`, and `Department_ID IS NULL` for Arjun.
- [x] **Are `GROUP BY` and aggregate functions used correctly?** Verified compliance with MySQL 8.0 `ONLY_FULL_GROUP_BY`.
- [x] **Does the query run cleanly in MySQL 8.0?** Verified syntax compatibility for MySQL 8.0 (`ONLY_FULL_GROUP_BY`, `InnoDB`, `CHECK` constraints, `UNION` emulation for `FULL OUTER JOIN`).
- [x] **Can every clause be explained independently?** Yes—every `JOIN`, `ON`, `WHERE`, `GROUP BY`, `HAVING`, and aggregate clause is documented above.
