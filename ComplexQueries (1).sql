--question 1
SELECT employeeName
FROM employee
WHERE departmentNo = 10
ORDER BY salary DESC;

--question 2
SELECT *
FROM department
ORDER BY departmentName;

--question 3
SELECT employeeName, departmentName, title
FROM employee
INNER JOIN department
ON employee.departmentNo = department.departmentNo;

--OR
--SELECT employeeName, departmentName, title
--FROM employee, department
--WHERE employee.departmentNo = department.departmentNo;

--question 4
SELECT projectName, hours, project.projectNo
FROM workson, project
WHERE workson.projectNo = project.projectNo
AND hours > 10;

--question 5
SELECT projectName, departmentName, budget
FROM project, department
WHERE project.departmentNo = department.departmentNo
AND budget < 50000;


--question 6
SELECT employeeNo, salary
FROM employee, department
WHERE employee.departmentNo = department.departmentNo
AND departmentName = 'Consulting'
ORDER BY salary DESC;

--question 7
SELECT employeeName, projectName, title, hours
FROM employee, project, workson
WHERE employee.employeeNo = workson.employeeNo
AND project.projectNo = workson.projectNo;
