    

CREATE DATABASE employee_db;
USE employee_db;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments VALUES
(1, 'HR'),
(2, 'Engineering'),
(3, 'Finance');

INSERT INTO employees VALUES
(101, 'Rahul', 45000, 2),
(102, 'Kiran', 40000, 1),
(103, 'Sita', 55000, 2),
(104, 'Arjun', 30000, 3);
(105,'Chinnu',40000,5);


SELECT * FROM employees;

SELECT emp_name, salary FROM employees WHERE salary > 40000;

SELECT d.dept_name, COUNT(e.emp_id) AS total_employees
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

SELECT emp_name FROM employees ORDER BY salary DESC LIMIT 1;
