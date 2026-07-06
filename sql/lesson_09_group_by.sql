-- ============================================================
-- SQL FUNDAMENTALS
-- Lesson 9 Solutions
-- Grouping Data
-- ============================================================

---------------------------------------------------------------
-- Exercise 1
---------------------------------------------------------------

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department_id;

---------------------------------------------------------------
-- Exercise 2
---------------------------------------------------------------

SELECT
    department_id,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department_id;

---------------------------------------------------------------
-- Exercise 3
---------------------------------------------------------------

SELECT
    department_id,
    MAX(salary) AS highest_salary
FROM employees
GROUP BY department_id;

---------------------------------------------------------------
-- Exercise 4
---------------------------------------------------------------

SELECT
    department_id,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id;

---------------------------------------------------------------
-- Exercise 5
---------------------------------------------------------------

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 1;