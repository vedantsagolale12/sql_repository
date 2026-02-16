CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    is_active BIT,
    joining_date DATE
);

INSERT INTO employees VALUES
(1, 'Amit', 'IT', 60000, 1, '2022-05-10'),
(2, 'Neha', 'HR', 35000, 1, '2023-03-15'),
(3, 'Rahul', 'Finance', 45000, 0, '2021-11-20'),
(4, 'Sara', 'IT', 70000, 1, '2024-01-05'),
(5, 'John', 'Sales', 30000, 1, '2022-07-18'),
(6, 'Karan', 'IT', 25000, 0, '2023-09-12'),
(7, 'Meena', 'HR', 50000, 1, '2020-02-25'),
(8, 'Arjun', NULL, 40000, 1, '2023-12-01'),
(9, 'Varun', 'Finance', 55000, 0, '2022-04-30'),
(10, 'Anita', 'IT', 65000, 1, '2021-06-17');

SELECT *FROM employees;

-- 🔹 Comparison Operators
-- 	1.	Fetch employees with salary greater than 50,000.
-- 	2.	Fetch employees with salary less than or equal to 40,000.
-- 	3.	Fetch employees whose salary is not equal to 30,000.

SELECT *FROM employees WHERE salary>50000;
SELECT *FROM employees WHERE salary<=40000;
SELECT *FROM employees WHERE salary != 30000;

-- 🔹 Logical Operators (AND / OR / NOT)
-- 	4.	Fetch employees from IT department with salary greater than 50,000.
-- 	5.	Fetch employees from HR or Finance.
-- 	6.	Fetch employees who are active and joined after 2022-01-01.
-- 	7.	Fetch employees who are not active.

SELECT *FROM employees WHERE department='IT' AND salary>50000;
SELECT *FROM employees WHERE department='HR' OR department='Finance';
SELECT *FROM employees WHERE is_active=1 AND joining_date >  '2022-01-01';
SELECT *FROM employees WHERE is_active=0;

-- 🔹 IN
-- 	8.	Fetch employees from departments IT, HR, and Finance.
-- 	9.	Fetch employees whose id is 2, 5, or 8.
-- 	10.	Fetch employees not in Sales department.

SELECT *FROM employees WHERE department IN('IT','HR','Finance');
SELECT *FROM employees WHERE id IN(2,5,8);
SELECT *FROM employees WHERE department NOT IN('Sales');

-- 🔹 BETWEEN
-- 	11.	Fetch employees with salary between 30,000 and 60,000.
-- 	12.	Fetch employees who joined between ‘2022-01-01’ and ‘2023-12-31’.

SELECT  *FROM employees WHERE salary BETWEEN 30000 AND 60000;
SELECT  *FROM employees WHERE  joining_date BETWEEN '2022-01-01' AND '2023-12-31';

-- 🔹 NULL Handling
-- 18.	Fetch employees where department is NULL.
-- 	19.	Fetch employees where department is NOT NULL.

SELECT  *FROM employees WHERE department IS NULL;
SELECT  *FROM employees WHERE department IS NOT NULL;


-- 🔹  LIKE
--  13. Fetch employees whose name starts with ‘A’.
-- 	14.	Fetch employees whose name ends with ‘n’.
-- 	15.	Fetch employees whose name contains ‘ar’.
-- 	16.	Fetch employees whose name has exactly 5 characters.
-- 	17.	Fetch employees whose second letter is ‘a’.

SELECT *FROM  employees WHERE  name LIKE 'A%';
SELECT *FROM  employees WHERE  name LIKE '%N';
SELECT *FROM employees WHERE name LIKE '%ar%' ;
SELECT *FROM employees WHERE name LIKE '_____';
SELECT *FROM employees WHERE name LIKE '_a%';

