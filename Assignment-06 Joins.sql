DROP DATABASE IF EXISTS join_practice;
CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
emp_id INT PRIMARY KEY,
emp_name VARCHAR(50),
dept_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (dept_id)
REFERENCES departments(dept_id),
FOREIGN KEY (manager_id)
REFERENCES employees(emp_id)
);
INSERT INTO departments (dept_id, dept_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees (emp_id, emp_name, dept_id, salary, manager_id) VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);
-- 01. HR wants employees who belong to a department. Display their names and department names.
SELECT e.emp_name, d.dept_name
from departments d
inner join employees e
on d.dept_id = e.dept_id;
-- 02. HR wants every employee, including those without a department.
SELECT e.emp_name, d.dept_name
from employees e
left join departments d
on e.dept_id = d.dept_id;
-- 03. Management wants every department, including empty departments, with employee names.
SELECT e.emp_name, d.dept_name
from employees e
right join departments d
on e.dept_id = d.dept_id;
-- 04. Find employees who have not been assigned any department.
SELECT e.emp_name, d.dept_name
from employees e
left join departments d
on e.dept_id = d.dept_id
where e.dept_id is Null;
-- 05. Find departments that have no employees.
SELECT e.emp_name, d.dept_name
from employees e
right join departments d
on e.dept_id = d.dept_id
where e.dept_id is Null;
-- 06. Find employees working in Noida-based departments.
SELECT e.emp_name, d.location
from departments d
left join employees e
on d.dept_id = e.dept_id
where d.location = 'Noida';
-- 07. Find IT employees earning more than 55,000.
SELECT e.emp_name, e.salary
from departments d
left join employees e
on d.dept_id = e.dept_id
where e.salary > 55000 and d.dept_name = 'IT';
-- 08. Show employee names, department names and salaries, highest salary first.
SELECT e.emp_name, d.dept_name, e.salary
from employees e
left join 
departments d
on d.dept_id = e.dept_id
where d.dept_name is not null
order by e.salary desc;
-- 09. Display every possible employee-department pairing for a planning exercise.
SELECT e.emp_name, d.dept_name
from employees e
cross join departments d;
-- 10. Show all employees and departments, including unmatched records on both sides.
SELECT e.emp_name, d.dept_name
from employees e
left join departments d
on e.dept_id = d.dept_id
union
SELECT e.emp_name, d.dept_name
from employees e
right join departments d
on e.dept_id = d.dept_id;
-- 11. Count employees in each department, including empty departments.
SELECT count(e.emp_name) as total_emp, d.dept_name
from departments d
left join employees e
on e.dept_id = d.dept_id
group by d.dept_id,d.dept_name;
-- 12. Calculate each department’s total salary expense, showing zero for empty departments.
SELECT d.dept_name, sum(e.salary) as total_expense
from departments d
left join employees e
on e.dept_id = d.dept_id
group by d.dept_id,d.dept_name;
-- 13. Find departments with at least two employees.
SELECT d.dept_name, count(e.emp_id) 
from departments d
left join employees e
on e.dept_id = d.dept_id
group by d.dept_id, d.dept_name
having count(e.emp_id)>=2;
-- 14. Find the average salary for each department with employees.
SELECT d.dept_name, avg(e.salary) as avg_salary
from departments d
left join employees e
on e.dept_id = d.dept_id
group by d.dept_id,d.dept_name;
-- 15. Find the highest-paid employee(s) in each department, including ties.
SELECT d.dept_name, e.emp_name, e.salary
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id
INNER JOIN (
    SELECT dept_id, MAX(salary) AS max_sal
    FROM employees
    GROUP BY dept_id
) m ON e.dept_id = m.dept_id AND e.salary = m.max_sal;
-- 16. Find employees earning more than their department average.
SELECT e.emp_name, e.salary, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id
INNER JOIN (
    SELECT dept_id, AVG(salary) AS avg_sal
    FROM employees
    group by dept_id
) a on e.dept_id = a.dept_id
where e.salary > a.avg_sal;
-- 17. Display every employee with their manager name, including employees without a manager.
SELECT e.emp_name as employee, m.emp_name as manager
FROM employees e
left join
employees m
on e.manager_id = m.emp_id;
-- 18. Find pairs of employees working in the same department without duplicate or reversed pairs.
SELECT e1.emp_name AS employee_1, e2.emp_name AS employee_2, e1.dept_id
FROM employees e1
INNER JOIN employees e2
    ON e1.dept_id = e2.dept_id AND e1.emp_id < e2.emp_id;
-- 19. Show all departments and only employees earning over 50,000, retaining departments with no qualifying
-- employee.
SELECT d.dept_name, e.emp_name, e.salary
FROM departments d
LEFT JOIN employees e
    ON d.dept_id = e.dept_id AND e.salary > 50000;
-- 20. Find managers with at least two direct reports.
SELECT m.emp_name AS manager, COUNT(e.emp_id) AS direct_reports
FROM employees e
INNER JOIN employees m ON e.manager_id = m.emp_id
GROUP BY m.emp_id, m.emp_name
HAVING COUNT(e.emp_id) >= 2;