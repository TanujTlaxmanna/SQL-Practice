-- DELETING TABLE 
DROP TABLE IF EXISTS users;

-- CREATING TABLE
CREATE TABLE IF NOT EXISTS users(
	user_id SERIAL PRIMARY KEY,
	username VARCHAR(50) NOT NULL,
	email VARCHAR(100) UNIQUE,
	age INTEGER CHECK(age >= 18),
	city VARCHAR(50) NOT NULL
); 

-- INSERTING DATA INTO TABLE 
INSERT INTO users (username, email, age, city)
VALUES ('Rajesh', 'rajesh@gmail.com', 25, 'Mumbai'),
	   ('Priya', 'priya@gmail.com', 30, 'Delhi'),
	   ('Ankit', 'ankit@gmail.com', 28, 'Bangalore'),
	   ('Sneha', 'sneha@gmail.com', 35, 'Pune'),
	   ('Vikram', 'vikram@gmail.com', 22, 'Hyderabad');

-- Accessing entire columns the table
SELECT * FROM users;

-- Accessing specific data from the table
SELECT username,city FROM users;

-- Updating data
UPDATE users 
SET age = 26 WHERE username = 'Rajesh';

SELECT * FROM users ORDER BY user_id ASC;


UPDATE users 
SET city = 'Chennai'
WHERE age >= 30;

UPDATE users 
SET age = 31, city = 'Kolkata'
WHERE username = 'Priya';

UPDATE users
SET email = 'priya@yahoo.com'
WHERE username = 'Priya';


UPDATE users
SET email = 'sneha@yahoo.com'
WHERE username = 'Sneha';

UPDATE users
SET age = age + 1 
WHERE email LIKE '%@gmail.com'

-- TO RENAME THE USERNAME COLUMN TO full_name
ALTER TABLE users
RENAME COLUMN username TO full_name;

-- TO CHANGE THE AGE COLUMN'S DATATYPE FROM INT TO SMALL INT

ALTER TABLE users
ALTER COLUMN age TYPE SMALLINT;

-- TO ADD CONSTRAINT TO city COLUMN

ALTER TABLE users
ALTER COLUMN city SET NOT NULL;

-- TO ADD CHECK COSNTRAINT TO age COLUMN

ALTER TABLE users
ADD CONSTRAINT age CHECK(age >= 18);	

-- TO REMOVE A CONSTRAINT

ALTER TABLE users
DROP CONSTRAINT age;

-- TO REMOVE COSNTRAINT IN city column

ALTER TABLE customers
ALTER COLUMN city DROP NOT NULL;

ALTER TABLE users
RENAME TO customers;

SELECT * FROM customers ORDER BY user_id ASC;