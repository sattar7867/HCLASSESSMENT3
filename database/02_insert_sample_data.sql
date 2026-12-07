USE hcl_sql_assessment3;

DELETE FROM Project;
DELETE FROM Employee;
DELETE FROM Department;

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
    (5, 'Arjun', NULL, 35000.00, 'Chennai'),
    (6, 'Meena', 104, 65000.00, 'Hyderabad');

INSERT INTO Project (Project_ID, Project_Name, Department_ID, Budget) VALUES
    (201, 'Automation', 101, 500000.00),
    (202, 'AI Project', 102, 800000.00),
    (203, 'Cloud Migration', 104, 600000.00),
    (204, 'Security Testing', 101, 400000.00);

SELECT * FROM Department ORDER BY Department_ID;
SELECT * FROM Employee ORDER BY Employee_ID;
SELECT * FROM Project ORDER BY Project_ID;
