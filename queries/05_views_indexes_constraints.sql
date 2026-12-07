USE hcl_sql_assessment3;

CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Salary > 50000;

SELECT * FROM HighSalaryEmployees ORDER BY Salary DESC;

CREATE INDEX idx_employee_city ON Employee(City);

SHOW INDEX FROM Employee;

EXPLAIN SELECT Employee_ID, Employee_Name, City
FROM Employee
WHERE City = 'Hyderabad';

DROP TABLE IF EXISTS Employee_Certification;
CREATE TABLE Employee_Certification (
    Cert_ID INT NOT NULL,
    Employee_ID INT NOT NULL,
    Certificate_Code VARCHAR(30) NOT NULL,
    Score INT NOT NULL,
    CONSTRAINT pk_emp_cert PRIMARY KEY (Cert_ID),
    CONSTRAINT uq_cert_code UNIQUE (Certificate_Code),
    CONSTRAINT chk_cert_score CHECK (Score BETWEEN 0 AND 100),
    CONSTRAINT fk_cert_employee
        FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

DROP TABLE IF EXISTS Demo_Task_Cascade;
DROP TABLE IF EXISTS Demo_Member_SetNull;
DROP TABLE IF EXISTS Demo_Team;

CREATE TABLE Demo_Team (
    Team_ID INT PRIMARY KEY,
    Team_Name VARCHAR(50) NOT NULL
);

CREATE TABLE Demo_Member_SetNull (
    Member_ID INT PRIMARY KEY,
    Member_Name VARCHAR(50) NOT NULL,
    Team_ID INT NULL,
    CONSTRAINT fk_member_team
        FOREIGN KEY (Team_ID) REFERENCES Demo_Team(Team_ID)
        ON DELETE SET NULL
);

CREATE TABLE Demo_Task_Cascade (
    Task_ID INT PRIMARY KEY,
    Task_Title VARCHAR(80) NOT NULL,
    Team_ID INT NOT NULL,
    CONSTRAINT fk_task_team
        FOREIGN KEY (Team_ID) REFERENCES Demo_Team(Team_ID)
        ON DELETE CASCADE
);

INSERT INTO Demo_Team VALUES (1, 'Platform'), (2, 'Data');
INSERT INTO Demo_Member_SetNull VALUES (10, 'Asha', 1), (11, 'Vikram', 2);
INSERT INTO Demo_Task_Cascade VALUES (100, 'Setup CI', 1), (101, 'Build ETL', 2);

DELETE FROM Demo_Team WHERE Team_ID = 1;

SELECT * FROM Demo_Member_SetNull;
SELECT * FROM Demo_Task_Cascade;

DROP TABLE Demo_Task_Cascade;
DROP TABLE Demo_Member_SetNull;
DROP TABLE Demo_Team;
