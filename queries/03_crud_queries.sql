USE hcl_sql_assessment3;

CREATE TABLE IF NOT EXISTS Employee (
    Employee_ID INT NOT NULL,
    Employee_Name VARCHAR(100) NOT NULL,
    Department_ID INT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    City VARCHAR(100) NOT NULL,
    CONSTRAINT pk_employee PRIMARY KEY (Employee_ID),
    CONSTRAINT chk_employee_salary CHECK (Salary > 0),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

INSERT INTO Employee (Employee_ID, Employee_Name, Department_ID, Salary, City)
VALUES (7, 'Anil', 101, 48000.00, 'Hyderabad');

SELECT * FROM Employee WHERE Employee_ID = 7;

UPDATE Employee
SET Salary = 50000.00
WHERE Employee_ID = 1 AND Employee_Name = 'Ravi';

SELECT * FROM Employee WHERE Employee_ID = 1;

DELETE FROM Employee
WHERE Employee_ID = 7;

SELECT * FROM Employee ORDER BY Employee_ID;

UPDATE Employee SET Salary = 45000.00 WHERE Employee_ID = 1;

SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Salary > 45000;

SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE City IN ('Hyderabad', 'Vijayawada');

SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Salary BETWEEN 40000 AND 60000;

SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Employee_Name LIKE 'P%';

SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Employee_Name LIKE '%a%';

SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Department_ID IS NULL;
