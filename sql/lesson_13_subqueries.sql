-- ============================================================
-- SQL FUNDAMENTALS
-- Lesson 13 Solutions
-- Subqueries
-- ============================================================

---------------------------------------------------------------
-- Exercise 1
---------------------------------------------------------------

SELECT *
FROM employees
WHERE salary >
(
    SELECT AVG(salary)
    FROM employees
);

---------------------------------------------------------------
-- Exercise 2
---------------------------------------------------------------

SELECT *
FROM departments
WHERE department_id IN
(
    SELECT department_id
    FROM employees
);

---------------------------------------------------------------
-- Exercise 3
---------------------------------------------------------------

SELECT *
FROM employees
WHERE employee_id IN
(
    SELECT employee_id
    FROM employee_skills
    WHERE skill_id =
    (
        SELECT skill_id
        FROM skills
        WHERE skill_name = 'SQL'
    )
);

---------------------------------------------------------------
-- Exercise 4
---------------------------------------------------------------

SELECT *
FROM employees e
WHERE NOT EXISTS
(
    SELECT 1
    FROM employee_skills es
    WHERE es.employee_id = e.employee_id
);