-- ============================================================
-- SQL FUNDAMENTALS
-- Lesson 5 Solutions
-- Filtering Data
-- ============================================================

---------------------------------------------------------------
-- Exercise 1
---------------------------------------------------------------

-- Display employees earning above 90,000.

SELECT *
FROM employees
WHERE salary > 90000;

---------------------------------------------------------------
-- Exercise 2
---------------------------------------------------------------

-- Display employees in the Engineering department.
-- (Engineering = department_id 2 based on our sample data.)

SELECT *
FROM employees
WHERE department_id = 2;

---------------------------------------------------------------
-- Exercise 3
---------------------------------------------------------------

-- Display employees earning between
-- 80,000 and 100,000.

SELECT *
FROM employees
WHERE salary BETWEEN 80000 AND 100000;

---------------------------------------------------------------
-- Exercise 4
---------------------------------------------------------------

-- Display employees whose first name
-- starts with the letter M.

SELECT *
FROM employees
WHERE first_name LIKE 'M%';

---------------------------------------------------------------
-- Exercise 5
---------------------------------------------------------------

-- Display employees in Admissions
-- or Finance.

SELECT *
FROM employees
WHERE department_id IN (1,3);

---------------------------------------------------------------
-- Exercise 6
---------------------------------------------------------------

-- Insert an employee without an email.

INSERT INTO employees (
    employee_id,
    first_name,
    last_name,
    salary,
    department_id
)
VALUES (
    9,
    'John',
    'Doe',
    65000,
    4
);

-- Find employees without an email.

SELECT *
FROM employees
WHERE email LIKE '%@moringa.com';

---------------------------------------------------------------
-- Challenge
---------------------------------------------------------------

SELECT *
FROM employees
WHERE department_id = 2
AND salary > 100000;