CREATE TABLE Employees (
    emp_id INT,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    active INT,
    join_date DATE
);

INSERT INTO Employees VALUES
(1, 'Amit', 'IT', 60000, 1, '2023-01-10'),
(2, 'Neha', 'HR', 40000, 1, '2022-05-01'),
(3, 'Raj', 'IT', 70000, 0, '2021-03-15'),
(4, 'Priya', 'HR', 45000, 1, '2024-02-20'),
(5, 'Karan', 'Finance', 50000, 1, '2023-06-12'),
(6, 'Meera', 'Finance', 55000, 0, '2022-11-25'),
(7, 'Arjun', 'IT', 65000, 1, '2024-01-05');

-- Total number of employees
SELECT COUNT(*) FROM Employees;

-- Count employees per department
SELECT COUNT(*) FROM Employees GROUP BY department;

-- Average salary per department
SELECT department,AVG(salary) FROM  Employees GROUP BY department;

-- Maximum salary in each department
SELECT department,MAX(salary) AS max_salary_dpt
FROM Employees
GROUP BY department;

-- Departments where average salary is greater than 55,000
SELECT department , AVG(salary) as avg_salary_dpt
FROM Employees
GROUP BY department
HAVING AVG(salary)>55000;

-- Count only active employees per department
SELECT COUNT(name) FROM Employees
WHERE active=1 GROUP BY ACTIVE;

-- Count active and inactive employees separately per department
SELECT department,COUNT(*) AS Total,
       SUM(CASE WHEN active=1 THEN 1 ELSE 0 END) AS active_count
FROM Employees GROUP BY department;

--  Total salary expense per department

SELECT department,SUM(salary) as total_salary_per_dpt
FROM Employees GROUP BY department;

-- Number of employees joined after 2023 per department
SELECT  COUNT(*) FROM Employees WHERE join_date>'2023';

-- Departments having more than 2 employees
SELECT department,COUNT(department) AS employee_per_dbt
FROM Employees
GROUP BY department
HAVING COUNT(department)>2;

------------------------------------------------------------------------------------------------------------------------

DROP TABLE Orders;

CREATE TABLE Orders (
    order_id INT,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    amount INT,
    status VARCHAR(20),
    order_date DATE
);

INSERT INTO Orders VALUES
(1, 'Rahul', 'Mumbai', 5000, 'Completed', '2024-01-10'),
(2, 'Sneha', 'Delhi', 3000, 'Pending', '2024-01-12'),
(3, 'Amit', 'Mumbai', 7000, 'Completed', '2024-01-15'),
(4, 'Priya', 'Bangalore', 2000, 'Cancelled', '2024-01-18'),
(5, 'Raj', 'Delhi', 4500, 'Completed', '2024-02-02'),
(6, 'Meera', 'Mumbai', 6000, 'Pending', '2024-02-10'),
(7, 'Karan', 'Bangalore', 8000, 'Completed', '2024-02-15'),
(8, 'Neha', 'Delhi', 3500, 'Completed', '2024-02-18');

-- Total sales amount (all orders)

SELECT SUM(amount) FROM Orders;

-- Total sales per city
SELECT city,COUNT(*)  FROM Orders GROUP BY city; 

--  Average order amount per city
SELECT city,AVG(amount)  FROM Orders GROUP BY city;

--  Cities where total sales exceed 10,000
SELECT
    city,
    SUM(amount) AS total_sales
FROM Orders
GROUP BY city
HAVING SUM(amount) > 10000;

--  Count orders by status
SELECT status,COUNT(status) as status_value
FROM Orders GROUP BY  status;