-- tables
CREATE TABLE Departments
(
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Employees
(
    emp_id     INT PRIMARY KEY,
    name       VARCHAR(50),
    dept_id    INT,
    manager_id INT,
    salary     INT,
    join_date  DATE
);

CREATE TABLE Projects
(
    project_id   INT PRIMARY KEY,
    project_name VARCHAR(50),
    dept_id      INT
);

CREATE TABLE EmployeeProjects
(
    emp_id     INT,
    project_id INT
);

-- values

INSERT INTO Departments
VALUES (10, 'HR'),
       (20, 'IT'),
       (30, 'Finance'),
       (40, 'Marketing');

INSERT INTO Employees
VALUES (1, 'Amit', 10, NULL, 50000, '2022-01-10'),
       (2, 'Neha', 20, 1, 60000, '2023-03-15'),
       (3, 'Raj', 20, 1, 55000, '2021-07-20'),
       (4, 'Priya', 30, 2, 45000, '2024-02-01'),
       (5, 'Karan', NULL, 2, 40000, '2023-09-12'),
       (6, 'Sneha', 40, 3, 70000, '2020-11-05');

INSERT INTO EmployeeProjects
VALUES (1, 101),
       (2, 102),
       (2, 105),
       (3, 102),
       (4, 103),
       (6, 104);

INSERT INTO Projects
VALUES (101, 'Payroll System', 10),
       (102, 'Website Revamp', 20),
       (103, 'Audit Tool', 30),
       (104, 'Ad Campaign', 40),
       (105, 'Mobile App', 20);

Select *
from Employees;
Select *
from Departments;
Select *
from Projects;
Select *
from EmployeeProjects;

-- Basic INNER JOIN
--
-- Q1. List employee names with their department names.
-- Q2. Show employees working in the IT department.
-- Q3. List employees and their project names.

Select e.name, d.dept_name
From Employees e
         join Departments d
              ON e.dept_id = d.dept_id;

select e.name, d.dept_name
from Employees e
         join Departments d
              ON e.dept_id = d.dept_id
where d.dept_name = 'IT';

select e.name, p.project_name
from Employees e
         join Projects p
              on e.dept_id = p.dept_id;


-- LEFT JOIN
--
-- Q4. Show all employees and their departments (include employees without department).
-- Q5. Find employees who are not assigned to any department.
-- Q6. Show all employees and their projects (include employees with no projects).

select e.name, d.dept_name
from Employees e
         left join Departments d
                   on e.dept_id = d.dept_id;

select e.name, d.dept_name
from Employees e
         left join Departments d
                   on e.dept_id = d.dept_id
where d.dept_id IS NULL;

select e.name, p.project_name
from Employees e
         left join Projects p
                   on e.dept_id = p.dept_id;

-- RIGHT / FULL Concept
-- Q7. List all departments and employees working in them (include departments with no employees).
-- Q8. Find departments that have no employees.

select d.dept_name, e.name
from Departments d
         right join Employees e
                    on d.dept_id = e.dept_id;

select d.dept_name, e.name
from Departments d
         right join Employees e
                    on d.dept_id = e.dept_id
where d.dept_name IS NULL;


-- Multiple Table Joins
-- Q9. Show employee name, department name, and project name.
-- Q10. List all projects with their department and assigned employee names.

select e.name, d.dept_name, p.project_name
from Employees e
         join Departments d
              on e.dept_id = d.dept_id
         join Projects p
              on d.dept_id = p.dept_id;

select p.project_name, d.dept_name, e.name
from Projects p
         join Departments d
              on p.dept_id = d.dept_id
         join Employees e
              on d.dept_id = e.dept_id;


-- Self Join
-- Q11. Show employee name and their manager name.
-- Q12. Find employees who report to Amit.

SELECT e.name AS Employee, m.name AS Manager
FROM Employees e
         LEFT JOIN Employees m
                   ON e.manager_id = m.emp_id;

SELECT e.name AS Employee, m.name AS Manager
FROM Employees e
         LEFT JOIN Employees m
                   ON e.manager_id = m.emp_id
where m.name = 'Amit';

-- Many-to-Many
--
-- Q13. Count number of projects each employee is working on.
-- Q14. Find employees working on more than one project.

select e.emp_id,
       e.name,
       count(ep.project_id) AS project_count
from Employees e
         left join EmployeeProjects EP
                   on e.emp_id = EP.emp_id
GROUP BY e.emp_id, e.name
ORDER BY project_count DESC;

SELECT e.emp_id,
       e.name,
       COUNT(ep.project_id) AS project_count
FROM Employees e
         JOIN EmployeeProjects ep
              ON e.emp_id = ep.emp_id
GROUP BY e.emp_id, e.name
HAVING COUNT(ep.project_id) > 1;
