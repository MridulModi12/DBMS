USE Joins;

SELECT * FROM Employee;
SELECT * FROM Project;
SELECT * FROM Client;

-- SUB QUERIES
-- WHERE clause same table
-- find employees with age > 30
SELECT * FROM Employee WHERE id IN (SELECT id FROM Employee WHERE age > 30);

-- WHERE clause different table
-- emp details working in more than 1 project.
SELECT * FROM Employee WHERE id IN (SELECT empID FROM Project GROUP BY empID HAVING COUNT(empID) > 1); 

-- single value subquery
-- find emp details having age > avg(age)
SELECT AVG(age) FROM Employee;
SELECT * FROM Employee WHERE AGE > (SELECT AVG(age) FROM Employee);

-- FROM clause - derived tables
-- select max age person whose first name has 'a'
SELECT * FROM Employee WHERE fname LIKE '%a%';
SELECT MAX(age) FROM (SELECT * FROM Employee WHERE fname LIKE '%a%') AS temp;

-- Corelated subquery
-- find 3rd oldest employee
SELECT * FROM Employee e1 WHERE 3 = (SELECT COUNT(age) FROM Employee e2 WHERE e2.age >= e1.age);


-- VIEW
SELECT * FROM Employee;

-- creating a view
CREATE VIEW custom_view AS SELECT fname, age FROM Employee;

-- viewing from view
SELECT * FROM custom_view;

-- altering the view
ALTER VIEW custom_view AS SELECT fname, lname, age FROM Employee;

-- droping the view
DROP VIEW IF EXISTS custom_view;