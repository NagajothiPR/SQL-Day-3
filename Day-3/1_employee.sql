CREATE DATABASE employee_db;
USE employee_db;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    salary DECIMAL(10,2),
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);
INSERT INTO departments VALUES
(1, 'HR'),
(2, 'Engineering'),
(3, 'Marketing'),
(4, 'Sales');
INSERT INTO employees VALUES
(101, 'Alice', 70000, 2, NULL),
(102, 'Bob', 60000, 2, 101),
(103, 'Charlie', 50000, 2, 101),
(104, 'David', 45000, 1, NULL),
(105, 'Eve', 40000, 3, NULL),
(106, 'Frank', 39000, 3, 105),
(107, 'Grace', 80000, 4, NULL),
(108, 'Heidi', 30000, 4, 107),
(109, 'Ivan', 29000, 4, 107),
(110, 'Judy', 60000, 4, 107);
SELECT dept_id, AVG(salary) AS avg_salary
FROM employees
GROUP BY dept_id;
SELECT dept_id, COUNT(*) AS emp_count
FROM employees
GROUP BY dept_id;
SELECT dept_id, COUNT(*) AS emp_count
FROM employees
GROUP BY dept_id
HAVING COUNT(*) > 5;
SELECT e.emp_id, e.name, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;
SELECT d.dept_id, d.dept_name, e.emp_id
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL;
SELECT 
    e1.name AS employee_name,
    e2.name AS manager_name
FROM 
    employees e1
LEFT JOIN 
    employees e2 ON e1.manager_id = e2.emp_id;
