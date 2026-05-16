DROP TABLE employee;
CREATE TABLE employee(
	employee_id SERIAL PRIMARY KEY,
	emp_name VARCHAR(100) NOT NULL,
	emp_position VARCHAR(50),
	department VARCHAR(50),
	hire_date DATE,
	salary NUMERIC(10,2)
);

SELECT * FROM employee;

ALTER TABLE employee
RENAME COLUMN salary TO emp_salary

INSERT INTO employee(emp_name,emp_position,department,hire_date,emp_salary)
			VALUES ('Aman Gupta','Data Analyst', 'Data Science', '2022-05-15', 65000.00),
			 ('Raj Shankar','Software Engineer', 'IT', '2021-09-20', 75000.00),
			 ('Anand Kumar','HR Manager', 'Human Resource', '2019-03-10', 82000.00),
			 ('Bhumik Singh','Marketing Specialist', 'Marketing', '2020-11-25', 58000.00),
			 ('Parth Sharma','Sales Executive', 'Sales', '2023-02-12', 62000.00);

TRUNCATE TABLE employee;
TRUNCATE TABLE employee RESTART IDENTITY;
DROP TABLE employee;



CREATE DATABASE company2;
CREATE TABLE employee2(
	employee_id SERIAL PRIMARY KEY,
	emp_name VARCHAR(100) NOT NULL,
	emp_position VARCHAR(50),
	department VARCHAR(50),
	hire_date DATE,
	salary NUMERIC(10,2)
);

SELECT * FROM employee2;

INSERT INTO employee2(employee_id, emp_name,emp_position,department,hire_date,salary)
			VALUES (101,'Aman Gupta','Data Analyst', 'Data Science', '2022-05-15', 65000.00),
			 (102,'Raj Shankar','Software Engineer', 'IT', '2021-09-20', 75000.00),
			 (103,'Anand Kumar','HR Manager', 'Human Resource', '2019-03-10', 82000.00),
			 (104,'Bhumik Singh','Marketing Specialist', 'Marketing', '2020-11-25', 58000.00),
			 (105,'Parth Sharma','Sales Executive', 'Sales', '2023-02-12', 62000.00);


DELETE FROM employee2
WHERE employee_id = 105;

ALTER TABLE employee2
DROP COLUMN salary;

DROP TABLE IF EXISTS employee2;