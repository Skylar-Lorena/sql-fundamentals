-- ============================================================
-- SQL FUNDAMENTALS
-- Lesson 2 Solutions
-- Creating Tables
-- ============================================================

---------------------------------------------------------------
-- Solution 1
---------------------------------------------------------------

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);

---------------------------------------------------------------
-- Explanation
---------------------------------------------------------------

-- department_id
--
-- INTEGER because IDs are whole numbers.
--
-- PRIMARY KEY ensures each department
-- has a unique identifier.
--
-- department_name
--
-- TEXT because it stores words.
--
-- NOT NULL prevents empty department names.

---------------------------------------------------------------
-- Solution 2
---------------------------------------------------------------

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    salary REAL,
    department_id INTEGER NOT NULL,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

---------------------------------------------------------------
-- Explanation
---------------------------------------------------------------

-- employee_id
--
-- Unique identifier.
--
-- email
--
-- UNIQUE prevents duplicate email addresses.
--
-- department_id
--
-- Creates a relationship between
-- employees and departments.

---------------------------------------------------------------
-- Verification
---------------------------------------------------------------

.tables

.schema employees

.schema departments