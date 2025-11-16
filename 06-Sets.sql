CREATE DATABASE Department;
USE Department;

CREATE TABLE Dept1 (
	empid INT PRIMARY KEY,
    name VARCHAR(50),
    role VARCHAR(50)
);

INSERT INTO Dept1
	(empid, name, role) VALUES
    (1, 'A', 'engineer'),
    (2, 'B', 'salesman'),
    (3, 'C', 'manager'),
    (4, 'D', 'salesman'),
    (5, 'E', 'engineer');
    
SELECT * FROM Dept1;

CREATE TABLE Dept2 (
	empid INT PRIMARY KEY,
    name VARCHAR(50),
    role VARCHAR(50)
);

INSERT INTO Dept2
	(empid, name, role) VALUES
    (3, 'C', 'manager'),
    (6, 'F', 'marketing'),
    (7, 'G', 'salesman');
    
SELECT * FROM Dept2;

-- List out all the employees in the company
SELECT * FROM Dept1
UNION
SELECT * FROM Dept2;

-- list out all the employees in all departments who work as salesman
SELECT * FROM Dept1 WHERE role = 'salesman'
UNION
SELECT * FROM Dept2 WHERE role = 'salesman';

-- list out all the employees who work for both the departments. (INTERSECT)
SELECT * FROM Dept1 INNER JOIN Dept2 USING(empid);
SELECT Dept1.* FROM Dept1 INNER JOIN Dept2 USING(empid);

-- List out all the employees working in dept1 but not in dept2. (MINUS)
SELECT * FROM Dept1 LEFT JOIN Dept2 USING(empid)
WHERE Dept2.empid is NULL;

SELECT Dept1.* FROM Dept1 LEFT JOIN Dept2 USING(empid)
WHERE Dept2.empid is NULL;
