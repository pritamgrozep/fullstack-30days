-- Day 2: Keys and Constraints

CREATE DATABASE IF NOT EXISTS day2_practice;
USE day2_practice;

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    city VARCHAR(50) DEFAULT 'Patna',
    marks INT CHECK (marks >= 0 AND marks <= 100)
);

INSERT INTO students (name, email, marks)
VALUES ('Rahul', 'rahul@example.com', 85);

SELECT * FROM students;

CREATE TABLE members (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    age INT CHECK (age >= 18),
    city VARCHAR(50) DEFAULT 'Patna',
    status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE issues (
    issue_id INT PRIMARY KEY,
    member_id INT,
    book_name VARCHAR(100),
    FOREIGN KEY (member_id) REFERENCES members(id)
);

-- Constraint Error Testing
-- INSERT INTO students (name, marks) VALUES (NULL, 80);
-- INSERT INTO students (name, marks) VALUES ('Aman', 150);
-- INSERT INTO issues VALUES (101, 999, 'MySQL');

SHOW CREATE TABLE students;
SHOW CREATE TABLE members;
SHOW CREATE TABLE issues;
