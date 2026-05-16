DROP TABLE IF EXISTS employees;
CREATE TABLE employees(
	employee_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	department VARCHAR(50),
	salary NUMERIC(10,2) CHECK (salary > 0),
	joining_date DATE NOT NULL,
	age INT CHECK(age > 18)
);

INSERT INTO employees(first_name, last_name, department, salary, joining_date, age)
VALUES
('Amit', 'Sharma', 'IT', 60000.00, '2025-05-01', 29),
('Neha', 'Patel', 'HR', 55000.00, '2021-08-15', 32),
('Ravi', 'Kumar', 'Finance', 70000.00, '2020-03-10',35),	
('Anjali', 'Verma', 'IT', 65000.00, '2019-11-22',28),
('Suresh', 'Reddy', 'Operations', 50000.00, '2023-01-10',26);

SELECT * FROM employees;

-- RETREIVE ALL EMPLOYEES first_name AND THEIR department
SELECT first_name, department FROM employees;

-- UPDATE THE salary OF ALL EMPLOYEES IN THE 'IT' department BY INCREASING IT BY 10%
UPDATE employees
SET salary = salary + salary*10/100 WHERE department = 'IT';

SELECT * FROM employees ORDER BY employee_id ASC;

-- DELETE ALL EMPLOYEES WHO ARE OLDER THAN 32 YEARS
DELETE FROM employees
WHERE age > 32;

-- ADD A NEW COLUMN email TO THE EMPLOYEE TABLE
ALTER TABLE employees
ADD COLUMN email VARCHAR(100);

-- RENAME THE department COLUMN TO dept_name
ALTER TABLE employees
RENAME department TO dept_name;

-- RETRIVE THE NAMES OF EMPLOYEES WHO JOINED AFTER JANUARY 1, 2021
SELECT first_name,last_name FROM employees WHERE joining_date > '2021-01-01';

-- CHANGE THE DATATYPE OF salary COLUMN TO INTEGER
ALTER TABLE employees
ALTER COLUMN salary TYPE INTEGER;

-- LIST ALL EMPLOYEES IN THEIR age AND salary IN DESCENDING ORDER OF salary
SELECT age,salary FROM employees ORDER BY salary DESC;

-- INSERT A NEW EMPLOYEE WITH THE FOLLOWING DETAILS 'Raj', 'Singh', 'Marketing', 60000, '2023-09-15', 30
INSERT INTO employees(first_name, last_name, dept_name, salary, joining_date, age)
VALUES
('Raj', 'Singh', 'Marketing', 60000.00, '2023-09-15', 30);

SELECT * FROM employees ORDER BY employee_id ASC;

-- UPDATE age OF EMPLOYEE +1 TO EVERY EMPLOYEE
UPDATE employees
SET age = age + 1;