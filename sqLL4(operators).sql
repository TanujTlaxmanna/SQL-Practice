DROP TABLE IF EXISTS employee2;

CREATE TABLE employee2(
	employee_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	email VARCHAR(100) NOT NULL,
	department VARCHAR(50) NOT NULL,
	salary NUMERIC(10,2) NOT NULL,
	joining_date DATE,	
	age	INTEGER	CHECK(age>18)
)

SELECT * FROM employee2;

COPY
employee2(employee_id, first_name, last_name, email, department, salary, joining_date, age)
FROM 'C:\\Users\\Acer\\Desktop\\employee_data.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM employee2;

-- RETRIVE first_name, salary, and calculate 10% bonus on the salary
SELECT first_name,salary,(salary*0.10) AS bonus FROM employee2

-- CALCULATE THE ANNUAL SALARY AND salary INCREMENT BY 5%- SHOW THE MONTHLY NEW SALARY AS WELL
SELECT first_name, last_name, salary, 
	(salary*12) AS annual_salary,
	(salary*0.05) AS increment_salary,
	(salary + salary*0.05) AS new_salary,
	(salary * 1.05) AS new_salary2
FROM employee2;


SELECT * FROM employee2;

SELECT * FROM employee2 WHERE age = 32;
SELECT first_name, last_name FROM employee2 WHERE age != 32;
SELECT * FROM employee2 WHERE salary >= 50000;
SELECT * FROM employee2 WHERE salary <= 50000;

-- LOGICAL OPERATORS
SELECT * FROM employee2 WHERE age >=40 AND salary >= 90000;
SELECT * FROM employee2 WHERE age >=40 OR salary >= 90000;
SELECT * FROM employee2 WHERE NOT department = 'IT';


-- RETREIVE EMPLOYEES WHOSE salary IS BETWEEN 40000 AND 60000
SELECT first_name, last_name, salary FROM employee2 WHERE salary BETWEEN 40000 AND 60000;

-- FIND EMPLOYEES WHOSE email ADDRESS ENDS WITH @gmail.com
SELECT first_name, last_name, email FROM employee2 WHERE email LIKE '%@gmail.com';

-- RETREIVE EMPLOYEES WHO BELONG TO EITHER THE 'Finance' OR 'Marketing' DEPARTMENT
SELECT first_name, last_name, department FROM employee2 WHERE department IN ('Finance','Marketing');


-- FIND EMPLOYEES WHERE THE email COLUMN IS NULL
SELECT first_name, last_name, email FROM employee2 WHERE email IS NULL;

-- LIST EMPLOYEES SORTED BY salaries IN DESCENDING ORDEER
SELECT first_name, last_name, salary FROM employees ORDER BY salary DESC;

-- RETREIVE THE TOP 5 HIGHEST PAID EMPLOYEES
SELECT first_name, last_name, salary FROM employees ORDER BY salary DESC LIMIT 5;

-- RETREIVE A LIST OF UNIQUE departments 
SELECT DISTINCT department FROM employee2;
SELECT COUNT(DISTINCT department) AS dept_unique_count FROM employee2;