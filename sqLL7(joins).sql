DROP TABLE IF EXISTS employees3;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE employees3 (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO departments (department_id, department_name)
VALUES
(101, 'Sales'),
(102, 'Marketing'),
(103, 'IT'),
(104, 'HR');

INSERT INTO employees3 (employee_id, first_name, last_name, department_id)
VALUES
(1, 'Rahul', 'Sharma', 101),
(2, 'Priya', 'Mehta', 102),
(3, 'Ankit', 'Verma', 103),
(4, 'Simran', 'Kaur', NULL),
(5, 'Aman', 'Singh', 101);

SELECT * FROM employees3;
SELECT * FROM departments;

-- INNER JOIN
SELECT e.employee_id, e.first_name, e.last_name, d.department_id, d.department_name
FROM employees3	e
INNER JOIN
departments d
ON e.department_id = d.department_id;

-- LEFT JOIN
SELECT e.employee_id, e.first_name, e.last_name, d.department_id, d.department_name
FROM employees3 e
LEFT JOIN
departments d
ON e.department_id = d.department_id;


-- RIGHT JOIN
SELECT e.employee_id, e.first_name, e.last_name, d.department_id, d.department_name
FROM employees3 e
RIGHT JOIN 	
departments d
ON e.department_id = d.department_id;


--FULL JOIN 
SELECT e.employee_id, e.first_name, e.last_name, d.department_id, d.department_name
FROM employees3 e
FULL JOIN
departments d
ON e.department_id = d.department_id;


-- CROSS JOIN
SELECT e.employee_id, e.first_name, e.last_name, d.department_id, d.department_name
FROM employees3 e
CROSS JOIN
departments d;


-- SELF JOIN
SELECT e1.first_name AS employee_name1, e2.first_name AS employee_name2, d.department_name
FROM employees3 e1 JOIN employees3 e2
ON e1.department_id = e2.department_id AND e1.employee_id != e2.employee_id
JOIN
departments d
ON e1.department_id = d.department_id;
