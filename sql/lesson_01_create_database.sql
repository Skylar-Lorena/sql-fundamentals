-- ============================================================
-- SQL FUNDAMENTALS
-- Lesson 1 Solutions
-- Creating Your First Database
-- ============================================================

---------------------------------------------------------------
-- Solution
---------------------------------------------------------------

-- Navigate to the project directory.

-- Example:

-- cd sql-fundamentals

---------------------------------------------------------------

-- Create the database.

sqlite3 database/moringa.db

---------------------------------------------------------------

-- Verify the database.

.databases

---------------------------------------------------------------

-- Show tables.

.tables

---------------------------------------------------------------

-- Show schema.

.schema

---------------------------------------------------------------

-- Exit SQLite.

.quit

---------------------------------------------------------------
-- Expected Result
---------------------------------------------------------------

-- ✓ database/moringa.db exists
--
-- ✓ .tables returns no tables
--
-- ✓ .schema returns nothing because the
--   database is still empty.