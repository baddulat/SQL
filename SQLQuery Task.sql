Select * from employees
SET IDENTITY_INSERT Employees ON;


INSERT INTO Employees (empid, empname, empaddress, empage)
VALUES 
(3, 'tejasvi', 'hyderabad', 25),
(4, 'gayatri', 'tanuku', 23),
(5, 'praveen', 'rajamundhry', 27);

SET IDENTITY_INSERT Employees OFF;

SELECT empname, empaddress, empage
FROM Employees
WHERE empage > 24
ORDER BY empname;

SELECT empaddress, COUNT(*) AS emp_count
FROM Employees
GROUP BY empaddress;
CREATE TABLE Departments (
    deptid INT PRIMARY KEY,
    deptname VARCHAR(50)
);
CREATE TABLE EmployeeDepartments (
    empid INT,
    deptid INT,
    FOREIGN KEY (empid) REFERENCES Employees(empid),
    FOREIGN KEY (deptid) REFERENCES Departments(deptid)
);
SELECT e.empname, d.deptname
FROM Employees e
INNER JOIN EmployeeDepartments ed ON e.empid = ed.empid
INNER JOIN Departments d ON ed.deptid = d.deptid;
SELECT e.empname, d.deptname
FROM Employees e
LEFT JOIN EmployeeDepartments ed ON e.empid = ed.empid
LEFT JOIN Departments d ON ed.deptid = d.deptid;
SELECT e.empname, d.deptname
FROM Employees e
RIGHT JOIN EmployeeDepartments ed ON e.empid = ed.empid
RIGHT JOIN Departments d ON ed.deptid = d.deptid;
SELECT empname
FROM Employees
WHERE empid IN (
    SELECT ed.empid
    FROM EmployeeDepartments ed
    JOIN Departments d ON ed.deptid = d.deptid
    WHERE d.deptname = 'HR'
);
SELECT AVG(empage) AS average_age
FROM Employees;
SELECT empaddress, SUM(empage) AS total_age
FROM Employees
GROUP BY empaddress;
CREATE VIEW EmployeeDepartmentView AS
SELECT e.empid, e.empname, d.deptname
FROM Employees e
JOIN EmployeeDepartments ed ON e.empid = ed.empid
JOIN Departments d ON ed.deptid = d.deptid;