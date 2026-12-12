-- DAY 1: MySQL Basics and CRUD Operations

-- 1. Create Database
CREATE DATABASE college_db;

-- 2. Select Database
USE college_db;

-- 3. Create Students Table
CREATE TABLE students (
    id INT,
    name VARCHAR(100),
    course VARCHAR(50),
    email VARCHAR(150),
    city VARCHAR(50),
    marks INT
);

-- 4. Check Table Structure
DESC students;
-- 5. Insert 15 Student Records

INSERT INTO students (id, name, course, email, city, marks)
VALUES
(1, 'Rahul', 'BCA', 'rahul@example.com', 'Patna', 85),
(2, 'Shivam', 'BBA', 'shivam@example.com', 'Delhi', 70),
(3, 'Aman', 'BCA', 'aman@example.com', 'Patna', 90),
(4, 'Rohit', 'BCom', 'rohit@example.com', 'Delhi', 75),
(5, 'Vikash', 'BBA', 'vikash@example.com', 'Ranchi', 95),
(6, 'Neha', 'BCA', 'neha@example.com', 'Patna', 88),
(7, 'Priya', 'BCom', 'priya@example.com', 'Mumbai', 65),
(8, 'Ankit', 'BBA', 'ankit@example.com', 'Delhi', 72),
(9, 'Ravi', 'BCA', 'ravi@example.com', 'Ranchi', 55),
(10, 'Sneha', 'BCom', 'sneha@example.com', 'Patna', 92),
(11, 'Karan', 'BBA', 'karan@example.com', 'Mumbai', 45),
(12, 'Simmy', 'BBA', 'simmy@example.com', 'Ranchi', 99),
(13, 'Sumit', 'BCom', 'sumit@example.com', 'Patna', 60),
(14, 'Anjali', 'BBA', 'anjali@example.com', 'Ranchi', 98),
(15, 'Deepak', 'BCA', 'deepak@example.com', 'Mumbai', 35);

-- 6. Display All Students

SELECT * FROM students;

-- 7. Practice Queries

-- Q1: Students with marks above 80
SELECT name, marks FROM students
WHERE marks > 80;

-- Q2: BCA students
SELECT * FROM students
WHERE course = 'BCA';

-- Q3: Delhi students sorted by marks
SELECT name, marks FROM students
WHERE city = 'Delhi'
ORDER BY marks DESC;

-- Q4: Top 5 students
SELECT name, course, marks FROM students
ORDER BY marks DESC
LIMIT 5;

-- Q5: Bottom 2 BCA students
SELECT name, marks FROM students
WHERE course = 'BCA'
ORDER BY marks ASC
LIMIT 2;

-- Q6: Update student city
UPDATE students
SET city = 'Patna'
WHERE id = 8;

-- Q7: Delete a student
DELETE FROM students
WHERE id = 13;

-- Q8: Sort names alphabetically
SELECT name, city FROM students
ORDER BY name ASC;

-- Q9: Students with marks 60 or below
SELECT * FROM students
WHERE marks <= 60;

-- Q10: Update multiple columns
UPDATE students
SET marks = 85, course = 'BCA'
WHERE id = 7;

-- Q11: Insert a new student
INSERT INTO students (id, name, course, email, city, marks)
VALUES (16, 'Mohan', 'BCA', 'mohan@example.com', 'Patna', 78);

-- Q12: Update specific student marks
UPDATE students
SET marks = 100
WHERE id = 4;

-- Q13: Filter by city
SELECT * FROM students
WHERE city = 'Patna';

-- Q14: Display top 5 students
SELECT * FROM students
ORDER BY marks DESC
LIMIT 5;

-- Q15: Top 3 Patna students with marks >= 70
SELECT name, course, marks, city FROM students
WHERE city = 'Patna' AND marks >= 70
ORDER BY marks DESC
LIMIT 3;