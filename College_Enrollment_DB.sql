
/* =========================================================
   PROJECT NAME : College Enrollment & Fee Analytics System
   DATABASE     : SQL Server
   LEVEL        : Fresher – Mini Project
   ========================================================= */

--  Create Database

CREATE DATABASE College_Enrollment_DB;
USE College_Enrollment_DB;

/* =========================================================
    Create Tables
   ========================================================= */

-- Student Table

CREATE TABLE studentinfo (
    studentid INT IDENTITY(100,1) PRIMARY KEY,
    studentname VARCHAR(50) NOT NULL,
    studentage INT NOT NULL,
    studentcourse VARCHAR(30) NOT NULL,
    stgender INT NOT NULL,
    stfee MONEY NOT NULL DEFAULT 5000
);

-- Gender Master Table

CREATE TABLE genderinfo (
    genderid INT IDENTITY(1,1) PRIMARY KEY,
    gendername VARCHAR(10)
);


-- Insert Student Data

INSERT INTO studentinfo (studentname, studentage, studentcourse, stgender, stfee)
VALUES
	('Mahesh', 22, 'EEE', 1, 5000),
	('Rahul', 21, 'ECE', 1, 4800),
	('Sneha', 20, 'CSE', 2, 5200),
	('Anjali', 23, 'MBA', 2, 6000),
	('Kiran', 19, 'MECH', 1, 4500),
	('Priya', 22, 'CSE', 2, 5300),
	('Suresh', 24, 'CIVIL', 1, 4900),
	('Divya', 21, 'ECE', 2, 4700);

-- Insert Gender Master Data

INSERT INTO genderinfo (gendername)
VALUES 
	('Male'), 
	('Female'), 
	('Others');

/* =========================================================
    Basic Select Queries
   ========================================================= */

SELECT * FROM studentinfo;
SELECT * FROM genderinfo;

SELECT studentname, studentcourse, stfee FROM studentinfo;

SELECT TOP 5 * FROM studentinfo;
SELECT TOP 3 studentname, stfee FROM studentinfo;

/* =========================================================
     DISTINCT Queries
    ========================================================= */

SELECT DISTINCT studentname FROM studentinfo;
SELECT DISTINCT studentcourse FROM studentinfo;
SELECT DISTINCT stgender FROM studentinfo;
SELECT DISTINCT studentcourse, studentage FROM studentinfo;
SELECT DISTINCT studentcourse, stgender FROM studentinfo;


/* =========================================================
    Constraints
   ========================================================= */

ALTER TABLE studentinfo
ADD CONSTRAINT FK_Student_Gender
FOREIGN KEY (stgender) REFERENCES genderinfo(genderid);

/* =========================================================
    Join Operations
   ========================================================= */

-- Inner Join

SELECT s.studentid, s.studentname, s.studentcourse, g.gendername, s.stfee
FROM studentinfo s
INNER JOIN genderinfo g
ON s.stgender = g.genderid;

/* =========================================================
   Filtering & Sorting
   ========================================================= */

-- Students below age 22

SELECT * FROM studentinfo WHERE studentage < 22;

-- Order by fee descending

SELECT studentname, stfee
FROM studentinfo
ORDER BY stfee DESC;

/* =========================================================
   Aggregate Functions
   ========================================================= */

-- Total Students

SELECT COUNT(*) AS total_students
FROM studentinfo;

-- Minimum & Maximum Fee

SELECT MIN(stfee) AS min_fee, MAX(stfee) AS max_fee
FROM studentinfo;

-- Average Fee

SELECT AVG(stfee) AS avg_fee
FROM studentinfo;

/* =========================================================
    Group By Analysis
   ========================================================= */

-- Course-wise student count & average fee

SELECT studentcourse,
       COUNT(studentid) AS total_students,
       AVG(stfee) AS avg_fee
FROM studentinfo
GROUP BY studentcourse;

-- Gender-wise student count

SELECT g.gendername,
       COUNT(s.studentid) AS total_students
FROM studentinfo s
JOIN genderinfo g
ON s.stgender = g.genderid
GROUP BY g.gendername;

/* =========================================================
   Subqueries
   ========================================================= */

-- Students paying above average fee

SELECT studentname, stfee
FROM studentinfo
WHERE stfee > (SELECT AVG(stfee) FROM studentinfo);


/* =========================================================
    AND / OR Conditions
    ========================================================= */

SELECT studentid, studentname
FROM studentinfo
WHERE studentid = 104 AND studentname = 'Mahesh';

SELECT studentname, studentage
FROM studentinfo
WHERE studentname = 'Mahesh' OR studentage = 26;


/* =========================================================
    Wildcards & Between
   ========================================================= */

-- Names starting with 'S'

SELECT * FROM studentinfo
WHERE studentname LIKE 'S%';

-- Fee between 4800 and 5300

SELECT * FROM studentinfo
WHERE stfee BETWEEN 4800 AND 5300;


SELECT * FROM studentinfo WHERE studentname LIKE 'M%';
SELECT * FROM studentinfo WHERE studentname LIKE '%e%';
SELECT * FROM studentinfo WHERE studentcourse LIKE '[^ABC]%';

SELECT * FROM studentinfo WHERE stfee BETWEEN 4000 AND 5000;
SELECT * FROM studentinfo WHERE studentage BETWEEN 15 AND 21;
SELECT * FROM studentinfo WHERE studentid BETWEEN 100 AND 115;

/* =========================================================
    Update & Delete Operations
   ========================================================= */

-- Update fee

UPDATE studentinfo
SET stfee = 5500
WHERE studentname = 'Mahesh';

-- Delete a student

DELETE FROM studentinfo
WHERE studentname = 'Kiran';

/* =========================================================
    ALTER TABLE Operations
    ========================================================= */

-- Add column
ALTER TABLE studentinfo ADD city VARCHAR(10);

-- Rename column
EXEC sp_rename 'studentinfo.studentcourse', 'studentcource';

-- Delete column
alter table studentinfo 
drop column city;


SELECT * FROM studentinfo;



/* =========================================================
   JOIN TYPES DEMONSTRATION (ADVANCED)
   MODULE : Employee – Department Mapping
   ========================================================= */

-- Create Employee Table

CREATE TABLE complex (
    idno INT,
    name VARCHAR(30)
);

-- Create Department Table

CREATE TABLE complexdept (
    idno INT,
    department VARCHAR(20)
);

-- Insert Data into complex

INSERT INTO complex (idno, name)
VALUES
	(1, 'Ramesh'),
	(2, 'Mahesh'),
	(3, 'Jyothi'),
	(5, 'Sita'),
	(7, 'Kalpana'),
	(8, 'Sagar');

-- Insert Data into complexdept

INSERT INTO complexdept (idno, department)
VALUES
	(1, 'HR'),
	(2, 'Finance'),
	(3, 'CEO'),
	(4, 'Marketing'),
	(6, 'Sales');

------------------------------------------------------------
-- INNER JOIN
-- Returns matching records from both tables
------------------------------------------------------------

SELECT c.*, cd.*
FROM complex c
INNER JOIN complexdept cd
ON c.idno = cd.idno;

------------------------------------------------------------
-- LEFT JOIN
-- Returns all records from left table + matching from right
------------------------------------------------------------

SELECT c.*, cd.*
FROM complex c
LEFT JOIN complexdept cd
ON c.idno = cd.idno;

------------------------------------------------------------
-- RIGHT JOIN
-- Returns all records from right table + matching from left
------------------------------------------------------------

SELECT c.*, cd.*
FROM complex c
RIGHT JOIN complexdept cd
ON c.idno = cd.idno;

------------------------------------------------------------
-- FULL JOIN
-- Returns all records when there is a match in either table
------------------------------------------------------------

SELECT c.*, cd.*
FROM complex c
FULL JOIN complexdept cd
ON c.idno = cd.idno;

------------------------------------------------------------
-- CROSS JOIN
-- Returns Cartesian product of both tables
------------------------------------------------------------

SELECT c.*, cd.*
FROM complex c
CROSS JOIN complexdept cd;



/* =========================================================
   END OF PROJECT
   ========================================================= */
