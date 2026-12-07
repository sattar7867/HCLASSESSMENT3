CREATE DATABASE IF NOT EXISTS hcl_sql_assessment3;
USE hcl_sql_assessment3;

DROP TABLE IF EXISTS Project;
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Department;

CREATE TABLE Department (
    Department_ID INT NOT NULL,
    Department_Name VARCHAR(100) NOT NULL,
    CONSTRAINT pk_department PRIMARY KEY (Department_ID),
    CONSTRAINT uq_department_name UNIQUE (Department_Name)
);

CREATE TABLE Employee (
    Employee_ID INT NOT NULL,
    Employee_Name VARCHAR(100) NOT NULL,
    Department_ID INT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    City VARCHAR(100) NOT NULL,
    CONSTRAINT pk_employee PRIMARY KEY (Employee_ID),
    CONSTRAINT chk_employee_salary CHECK (Salary > 0),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE Project (
    Project_ID INT NOT NULL,
    Project_Name VARCHAR(100) NOT NULL,
    Department_ID INT NOT NULL,
    Budget DECIMAL(12, 2) NOT NULL,
    CONSTRAINT pk_project PRIMARY KEY (Project_ID),
    CONSTRAINT chk_project_budget CHECK (Budget > 0),
    CONSTRAINT fk_project_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
