-- ============================================================
-- SQL FUNDAMENTALS
-- Lesson 11 Solutions
-- Joining Tables
-- ============================================================

---------------------------------------------------------------
-- Exercise 1
---------------------------------------------------------------

SELECT
    e.first_name,
    e.last_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

---------------------------------------------------------------
-- Exercise 2
---------------------------------------------------------------

SELECT
    d.department_name,
    e.first_name,
    e.last_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id;

---------------------------------------------------------------
-- Exercise 3
---------------------------------------------------------------

SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;