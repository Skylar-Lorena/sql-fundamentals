-- ============================================================
-- SQL FUNDAMENTALS
-- Lesson 10 Solutions
-- Database Relationships
-- ============================================================

---------------------------------------------------------------
-- Exercise 1
---------------------------------------------------------------

-- Primary Key in employees

PRAGMA table_info(employees);

---------------------------------------------------------------
-- Exercise 2
---------------------------------------------------------------

-- Primary Key in departments

PRAGMA table_info(departments);

---------------------------------------------------------------
-- Exercise 3
---------------------------------------------------------------

-- Foreign Key relationship

PRAGMA foreign_key_list(employees);

---------------------------------------------------------------
-- Exercise 4
---------------------------------------------------------------

-- The employees table contains
-- department_id, which references
-- departments.department_id.
--
-- One department can have many employees,
-- making this a One-to-Many relationship.

---------------------------------------------------------------
-- Verification
---------------------------------------------------------------

.schema employees

.schema departments