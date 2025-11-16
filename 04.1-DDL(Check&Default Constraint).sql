CREATE DATABASE temp;
USE temp;

CREATE TABLE Account (
	id INT PRIMARY KEY,
    name VARCHAR(255) UNIQUE,
    balance INT,
    CONSTRAINT acc_balance_check CHECK(balance > 1000)
);

INSERT INTO Account
	(id, name, balance) VALUES
		(1, 'A', 10000);
        
INSERT INTO Account
	(id, name, balance) VALUES
		(2, 'A', 10000);

INSERT INTO Account
	(id, name, balance) VALUES
		(2, 'A', 100);

SELECT * FROM Account;

-- DEFAULT

DROP TABLE Account;

CREATE TABLE Account (
	id INT PRIMARY KEY,
    name VARCHAR(255) UNIQUE,
    balance INT DEFAULT 0
);

INSERT INTO Account
	(id, name) VALUES
		(1, 'A');

SELECT * FROM Account;