-- ============================================================
-- SQL FUNDAMENTALS
-- Lesson 12 Solutions
-- Many-to-Many Relationships
-- ============================================================

---------------------------------------------------------------
-- Exercise 1
---------------------------------------------------------------

CREATE TABLE skills (
    skill_id INTEGER PRIMARY KEY,
    skill_name TEXT UNIQUE NOT NULL
);

---------------------------------------------------------------
-- Exercise 2
---------------------------------------------------------------

CREATE TABLE employee_skills (
    employee_id INTEGER,
    skill_id INTEGER,

    PRIMARY KEY (employee_id, skill_id),

    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id),

    FOREIGN KEY (skill_id)
        REFERENCES skills(skill_id)
);

---------------------------------------------------------------
-- Exercise 3
---------------------------------------------------------------

INSERT INTO skills (skill_id, skill_name)
VALUES
    (1,'SQL'),
    (2,'Python'),
    (3,'Git'),
    (4,'Leadership'),
    (5,'Public Speaking');

---------------------------------------------------------------
-- Exercise 4
---------------------------------------------------------------

INSERT INTO employee_skills
VALUES
    (1,1),
    (1,2),
    (2,1),
    (2,3),
    (3,2),
    (4,4),
    (5,5),
    (6,1),
    (6,2),
    (7,3),
    (8,5);