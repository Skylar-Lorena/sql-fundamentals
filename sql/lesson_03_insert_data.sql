-- ============================================================
-- SQL FUNDAMENTALS
-- Lesson 3 Solutions
-- Inserting Data
-- ============================================================

---------------------------------------------------------------
-- Insert Departments
---------------------------------------------------------------

INSERT INTO departments (department_id, department_name)
VALUES
    (1, 'Admissions'),
    (2, 'Engineering'),
    (3, 'Finance'),
    (4, 'Student Success');

---------------------------------------------------------------
-- Insert Employees
---------------------------------------------------------------

INSERT INTO employees (
    employee_id,
    first_name,
    last_name,
    email,
    salary,
    department_id
)
VALUES
    (1, 'Mary', 'Wanjiku', 'mary@moringa.com', 85000, 1),
    (2, 'Brian', 'Otieno', 'brian@moringa.com', 120000, 2),
    (3, 'Grace', 'Achieng', 'grace@moringa.com', 95000, 2),
    (4, 'James', 'Kamau', 'james@moringa.com', 70000, 3),
    (5, 'Faith', 'Njeri', 'faith@moringa.com', 92000, 4),
    (6, 'Kevin', 'Mutua', 'kevin@moringa.com', 110000, 2),
    (7, 'Ann', 'Chebet', 'ann@moringa.com', 78000, 1),
    (8, 'David', 'Mwangi', 'david@moringa.com', 88000, 3);

---------------------------------------------------------------
-- Verification
---------------------------------------------------------------

SELECT *
FROM departments;

SELECT *
FROM employees;