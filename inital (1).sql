
DROP DATABASE IF EXISTS workson;
CREATE DATABASE workson;
USE workson;


-- Create Tables

CREATE TABLE department(
    departmentNo INT, 
    departmentName VARCHAR(50), 
    managerNo INT,
    PRIMARY KEY(departmentNo)
);

CREATE TABLE employee (
    employeeNo INT PRIMARY KEY, 
    employeeName VARCHAR(50), 
    bdate DATE, 
    title VARCHAR(50), 
    salary DECIMAL(10,2), 
    departmentNo INT,
    FOREIGN KEY (departmentNo) REFERENCES department(departmentNo)
    );

CREATE TABLE project (
    projectNo INT PRIMARY KEY,
    projectName VARCHAR(100),
    budget DECIMAL(12,2),
    departmentNo INT,
    FOREIGN KEY (departmentNo) REFERENCES department(departmentNo)
);

CREATE TABLE workson (
    employeeNo INT,
    projectNo INT,
    responsibility VARCHAR(100),
    hours INT,
    PRIMARY KEY (employeeNo, projectNo),
    FOREIGN KEY (employeeNo) REFERENCES employee(employeeNo),
    FOREIGN KEY (projectNo) REFERENCES project(projectNo)
);
-- Insert Data

INSERT INTO department VALUES
(10, 'IT', 1),
(20, 'Development', 2),
(30, 'HR', 5);

INSERT INTO employee VALUES
(1, 'Alice', '1985-01-15', 'Manager', 90000, 10),
(2, 'Bob', '1990-03-22', 'Developer', 80000, 20),
(3, 'Charlie', '1988-07-30', 'Analyst', 70000, 10),
(4, 'Diana', '1992-11-05', 'Developer', 75000, 20),
(5, 'Eve', '1987-09-12', 'HR Specialist', 60000, 30);

INSERT INTO project VALUES
(101, 'Project Alpha', 500000, 10),
(102, 'Project Beta', 300000, 20),
(103, 'Project Gamma', 200000, 30);

INSERT INTO workson VALUES
(1, 101, 'Lead', 40),
(2, 102, 'Development', 35),
(3, 101, 'Analysis', 30),
(4, 102, 'Development', 40),
(5, 103, 'Recruitment', 20);

-- opens tables
-- SELECT * FROM department;
-- SELECT * FROM employee;
-- SELECT * FROM project;
-- SELECT * FROM workson;