-- ============================================================
-- SQL FUNDAMENTALS
-- Final Challenge Solutions
-- ============================================================

---------------------------------------------------------------
-- Challenge 1
---------------------------------------------------------------

SELECT
    e.first_name,
    e.last_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

---------------------------------------------------------------
-- Challenge 2
---------------------------------------------------------------

SELECT *
FROM employees
ORDER BY salary DESC;

---------------------------------------------------------------
-- Challenge 3
---------------------------------------------------------------

SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_name;

---------------------------------------------------------------
-- Challenge 4
---------------------------------------------------------------

SELECT
    d.department_name,
    COUNT(*) AS total_employees
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING COUNT(*) > 2;

---------------------------------------------------------------
-- Challenge 5
---------------------------------------------------------------

SELECT *
FROM employees
WHERE salary >
(
    SELECT AVG(salary)
    FROM employees
);

---------------------------------------------------------------
-- Challenge 6
---------------------------------------------------------------

SELECT
    e.first_name,
    e.last_name,
    s.skill_name
FROM employees e
INNER JOIN employee_skills es
ON e.employee_id = es.employee_id
INNER JOIN skills s
ON es.skill_id = s.skill_id;

---------------------------------------------------------------
-- Challenge 7
---------------------------------------------------------------

SELECT
    e.first_name,
    e.last_name,
    COUNT(es.skill_id) AS total_skills
FROM employees e
INNER JOIN employee_skills es
ON e.employee_id = es.employee_id
GROUP BY
    e.employee_id,
    e.first_name,
    e.last_name
ORDER BY total_skills DESC
LIMIT 1;

---------------------------------------------------------------
-- Challenge 8
---------------------------------------------------------------

CREATE VIEW hr_report AS

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;