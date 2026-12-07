CREATE DATABASE IF NOT EXISTS hcl_practice_assessment3;
USE hcl_practice_assessment3;

DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Department;

CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100) NOT NULL,
    Department_ID INT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    City VARCHAR(100) NOT NULL,
    CONSTRAINT chk_practice_salary CHECK (Salary > 0),
    CONSTRAINT fk_practice_dept
        FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO Department (Department_ID, Department_Name) VALUES
    (101, 'CSE'),
    (102, 'ECE'),
    (103, 'EEE'),
    (104, 'IT');

INSERT INTO Employee (Employee_ID, Employee_Name, Department_ID, Salary, City) VALUES
    (1, 'Ravi', 101, 45000.00, 'Vijayawada'),
    (2, 'Priya', 102, 55000.00, 'Hyderabad'),
    (3, 'Kiran', 101, 60000.00, 'Guntur'),
    (4, 'Sita', 103, 40000.00, 'Vijayawada'),
    (5, 'Anil', 104, 48000.00, 'Hyderabad');

UPDATE Employee
SET Salary = 50000.00
WHERE Employee_ID = 1;

DELETE FROM Employee
WHERE Employee_ID = 5;

INSERT INTO Employee (Employee_ID, Employee_Name, Department_ID, Salary, City) VALUES
    (5, 'Arjun', NULL, 35000.00, 'Chennai'),
    (6, 'Meena', 104, 65000.00, 'Hyderabad');

SELECT * FROM Employee WHERE Salary > 45000;

SELECT * FROM Employee WHERE City IN ('Hyderabad', 'Vijayawada');

SELECT * FROM Employee WHERE Employee_Name LIKE 'P%';

SELECT e.Employee_ID, e.Employee_Name, d.Department_Name, e.Salary
FROM Employee e
INNER JOIN Department d ON e.Department_ID = d.Department_ID;

SELECT d.Department_ID, d.Department_Name, e.Employee_Name
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
ORDER BY d.Department_ID;

SELECT
    d.Department_ID,
    d.Department_Name,
    COUNT(e.Employee_ID) AS Employee_Count,
    ROUND(AVG(e.Salary), 2) AS Average_Salary
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

SELECT
    d.Department_ID,
    d.Department_Name,
    COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
INNER JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
HAVING COUNT(e.Employee_ID) > 1;

CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Salary > 50000;

SELECT * FROM HighSalaryEmployees;

CREATE INDEX idx_practice_city ON Employee(City);

DROP TABLE IF EXISTS Account;
CREATE TABLE Account (
    Account_ID VARCHAR(10) PRIMARY KEY,
    Balance DECIMAL(12, 2) NOT NULL CHECK (Balance >= 0)
) ENGINE=InnoDB;

INSERT INTO Account VALUES ('A', 10000.00), ('B', 5000.00);

START TRANSACTION;
UPDATE Account SET Balance = Balance - 5000.00 WHERE Account_ID = 'A';
UPDATE Account SET Balance = Balance + 5000.00 WHERE Account_ID = 'B';
COMMIT;
SELECT * FROM Account;

START TRANSACTION;
UPDATE Account SET Balance = Balance - 3000.00 WHERE Account_ID = 'A';
ROLLBACK;
SELECT * FROM Account;

SELECT
    d.Department_ID,
    d.Department_Name,
    COUNT(e.Employee_ID) AS Employee_Count,
    COALESCE(ROUND(AVG(e.Salary), 2), 0.00) AS Average_Salary,
    COALESCE(MAX(e.Salary), 0.00) AS Max_Salary
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
ORDER BY d.Department_ID;
