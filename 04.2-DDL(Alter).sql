USE temp;
DROP TABLE Account;

CREATE TABLE Account (
	id INT PRIMARY KEY,
    name VARCHAR(255) UNIQUE,
    balance INT DEFAULT 0
);

SELECT * FROM Account;
DESC Account;

-- Add new column
ALTER TABLE Account ADD interest FLOAT NOT NULL DEFAULT 0;

-- Modify Schema
ALTER TABLE Account MODIFY interest DOUBLE NOT NULL DEFAULT 0;
 
-- rename column name
ALTER TABLE Account CHANGE COLUMN interest saving_interest FLOAT NOT NULL DEFAULT 0;

-- rename table
ALTER TABLE Account RENAME TO Account_details;
DESC Account_details;