SELECT FIRST_NAME, SALARY FROM Worker;

SELECT 44 + 11;

SELECT now();

SELECT ucase('LAKshAY');

SELECT * FROM Worker;

SELECT * FROM Worker WHERE SALARY > 100000;

SELECT * FROM Worker WHERE DEPARTMENT = 'HR';

-- salary [80000, 300000]
SELECT * FROM Worker WHERE SALARY BETWEEN 80000 AND 300000;

-- reduce OR statements
-- HR, ADMIN
SELECT * FROM Worker WHERE DEPARTMENT = 'HR' OR DEPARTMENT = 'Admin';

-- better way: IN
SELECT * FROM Worker WHERE DEPARTMENT IN ('HR', 'ADMIN');

-- NOT
SELECT * FROM Worker WHERE DEPARTMENT NOT IN ('HR', 'ADMIN');

-- wildcard
SELECT * FROM Worker WHERE FIRST_NAME LIKE '%i%';
SELECT * FROM Worker WHERE FIRST_NAME LIKE '_i%';

-- sorting using ORDER BY
SELECT * FROM Worker ORDER BY salary;
SELECT * FROM Worker ORDER BY salary DESC;

-- DISTINCT
SELECT DISTINCT department FROM Worker;

-- GROUP BY COUNT
SELECT department FROM Worker GROUP BY department;
SELECT department, COUNT(department) FROM Worker GROUP BY department;

-- AVG salary per department
SELECT department, AVG(salary) FROM Worker GROUP BY department;

-- MIN
SELECT department, MIN(salary) FROM Worker GROUP BY department;

-- MAX
SELECT department, MAX(salary) FROM Worker GROUP BY department;

-- SUM
SELECT department, SUM(salary) FROM Worker GROUP BY department;

-- GROUP BY HAVING
SELECT department, COUNT(department) FROM Worker GROUP BY department HAVING COUNT(department) > 2;
