-- ============================================================
-- SQL FUNDAMENTALS
-- Lesson 14 Solutions
-- Database Views
-- ============================================================

---------------------------------------------------------------
-- Exercise 1
---------------------------------------------------------------

CREATE VIEW employee_departments AS

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

---------------------------------------------------------------
-- Exercise 2
---------------------------------------------------------------

SELECT *
FROM employee_departments;

---------------------------------------------------------------
-- Exercise 3
---------------------------------------------------------------

CREATE VIEW employee_skill_view AS

SELECT
    e.first_name,
    e.last_name,
    s.skill_name
FROM employees e
INNER JOIN employee_skills es
ON e.employee_id = es.employee_id
INNER JOIN skills s
ON es.skill_id = s.skill_id;