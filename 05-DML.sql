CREATE DATABASE DML;

USE DML;

CREATE TABLE Customer (
    id integer PRIMARY KEY,
    cname varchar(225),
    Address varchar(225),
    Gender char(2),
    City varchar(225),
    Pincode integer
);

SELECT * FROM Customer;

-- INSERT data
INSERT INTO Customer
	(id, cname, Address, Gender, City, Pincode) VALUES 
		(1251, 'Ram Kumar3', 'Dilibagh Nagar', 'M', 'Jalandhar', NULL);

INSERT INTO Customer
	(id, cname, Address, Gender, City, Pincode) VALUES 
		(1300, 'Shayam Singh', 'Ludhiana H.O.', 'M', 'Ludhiana', 141001),
		(245, 'Neelabh Shukla', 'Ashok Nagar', 'M', 'Jalandhar', 144003),
		(210, 'Barkha Singh', 'Dilibagh Nagar', 'F', 'Jalandhar', 144002),
		(500, 'Rohan Arora', 'Ludhiana H.O.', 'M', 'Ludhiana', 141001);
        
INSERT INTO Customer VALUES (1, 'codehelp', 'ashok nagar', 'M', 'Delhi', 110000);

INSERT INTO Customer (id, cname)
	VALUES (121, 'Bob');
    
-- UPDATE column's value in a row
UPDATE Customer SET Address='Mumbai', Gender='M' WHERE id = 121;

-- update multiple rows
SET SQL_SAFE_UPDATES = 0;
UPDATE Customer SET Pincode = 110000;
UPDATE Customer SET Pincode = Pincode + 1;
SET SQL_SAFE_UPDATES = 1;

-- DELETE row
DELETE FROM Customer WHERE id = 121;
-- DELETE all rows
DELETE FROM Customer;

SELECT * FROM Customer;

CREATE TABLE Order_details (
    Order_id integer PRIMARY KEY,
    delivery_date DATE,
    cust_id INT,
    FOREIGN KEY(cust_id) references Customer(id) ON DELETE CASCADE
);

INSERT INTO Customer VALUES 
	(1, 'Ram Kumar3', 'Dilibagh Nagar', 'M', 'Jalandhar', NULL);
    
INSERT INTO Order_details
VALUES (3, '2019-03-11', 1);

INSERT INTO Order_details
VALUES (4, '2019-03-12', 1);

SELECT * FROM Order_details;

DELETE FROM Customer WHERE id = 1;

DROP TABLE Order_details;

CREATE TABLE Order_details (
    Order_id integer PRIMARY KEY,
    delivery_date DATE,
    cust_id INT,
    FOREIGN KEY(cust_id) references Customer(id) ON DELETE SET NULL
);

SELECT * FROM Customer;

INSERT INTO Customer
	(id, cname, Address, Gender, City, Pincode) VALUES 
		(1300, 'Shayam Singh', 'Ludhiana H.O.', 'M', 'Ludhiana', 141001),
		(245, 'Neelabh Shukla', 'Ashok Nagar', 'M', 'Jalandhar', 144003),
		(210, 'Barkha Singh', 'Dilibagh Nagar', 'F', 'Jalandhar', 144002),
		(500, 'Rohan Arora', 'Ludhiana H.O.', 'M', 'Ludhiana', 141001),
        (1251, 'Ram Kumar3', 'Dilibagh Nagar', 'M', 'Jalandhar', 144002),
        (1252, 'Ram Kumar3', 'Dilibagh Nagar', 'M', 'Jalandhar', NULL);
        
-- REPLACE
REPLACE INTO Customer (id, city)
	VALUES (1251, 'colony');

REPLACE INTO Customer (id, cname, city)
	VALUES (1333, 'codehelp', 'New Colony');

REPLACE INTO Customer SET id = 1300, cname = 'Mac', city = 'Utah';

REPLACE INTO Customer (id, cname, city)
	SELECT id, cname, city
    FROM Customer WHERE id = 500;