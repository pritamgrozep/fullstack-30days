-- Day 3: sample data for the Day 2 library_db schema.
-- Run once on the empty Day 2 tables. Do not run on a populated database.
USE library_db;
START TRANSACTION;
SET @today = CURDATE();

INSERT INTO categories (category_id, category_name, description) VALUES
(1, 'Programming', 'Software and coding'),
(2, 'Science', 'Science and technology'),
(3, 'Commerce', 'Business and accounting'),
(4, 'History', 'History and culture'),
(5, 'Literature', 'Fiction and poetry');

INSERT INTO members (member_id, member_name, email, phone, joining_date, status) VALUES
(1, 'Rahul', 'rahul@example.com', '0000000001', DATE_SUB(@today, INTERVAL 90 DAY), 'Active'),
(2, 'Amit', 'amit@example.com', '0000000002', DATE_SUB(@today, INTERVAL 80 DAY), 'Active'),
(3, 'Neha', 'neha@example.com', '0000000003', DATE_SUB(@today, INTERVAL 70 DAY), 'Active'),
(4, 'Ravi', 'ravi@example.com', '0000000004', DATE_SUB(@today, INTERVAL 60 DAY), 'Active'),
(5, 'Priya', 'priya@example.com', '0000000005', DATE_SUB(@today, INTERVAL 50 DAY), 'Active'),
(6, 'Anjali', 'anjali@example.com', '0000000006', DATE_SUB(@today, INTERVAL 40 DAY), 'Active'),
(7, 'Vikas', 'vikas@example.com', '0000000007', DATE_SUB(@today, INTERVAL 30 DAY), 'Active'),
(8, 'Suman', 'suman@example.com', '0000000008', DATE_SUB(@today, INTERVAL 25 DAY), 'Active'),
(9, 'Karan', 'karan@example.com', '0000000009', DATE_SUB(@today, INTERVAL 15 DAY), 'Active'),
(10, 'Meera', 'meera@example.com', '0000000010', DATE_SUB(@today, INTERVAL 10 DAY), 'Inactive');

-- Titles, authors, prices and identification codes are fictional practice data.
-- DEMO codes are placeholders, not real ISBNs.
INSERT INTO books (book_id, title, author, isbn, category_id, price, total_copies, available_copies) VALUES
(1, 'HTML Basics', 'A. Kumar', 'DEMO-001', 1, 250.00, 5, 5),
(2, 'CSS Essentials', 'B. Singh', 'DEMO-002', 1, 300.00, 4, 4),
(3, 'JavaScript Basics', 'C. Sharma', 'DEMO-003', 1, 450.00, 5, 5),
(4, 'MySQL Guide', 'D. Verma', 'DEMO-004', 1, 500.00, 4, 4),
(5, 'Python Fundamentals', 'E. Gupta', 'DEMO-005', 1, 550.00, 3, 3),
(6, 'Node.js in Practice', 'F. Kumar', 'DEMO-006', 1, 600.00, 3, 3),
(7, 'Physics Basics', 'G. Singh', 'DEMO-007', 2, 350.00, 4, 4),
(8, 'Chemistry Essentials', 'H. Sharma', 'DEMO-008', 2, 400.00, 4, 4),
(9, 'Biology Guide', 'I. Verma', 'DEMO-009', 2, 420.00, 3, 3),
(10, 'Space Science', 'J. Gupta', 'DEMO-010', 2, 650.00, 2, 2),
(11, 'Environmental Science', 'K. Kumar', 'DEMO-011', 2, 320.00, 3, 3),
(12, 'Accounting Basics', 'L. Singh', 'DEMO-012', 3, 300.00, 5, 5),
(13, 'Business Studies', 'M. Sharma', 'DEMO-013', 3, 380.00, 4, 4),
(14, 'Economics Guide', 'N. Verma', 'DEMO-014', 3, 450.00, 3, 3),
(15, 'Financial Management', 'O. Gupta', 'DEMO-015', 3, 700.00, 2, 2),
(16, 'Marketing Basics', 'P. Kumar', 'DEMO-016', 3, 480.00, 3, 3),
(17, 'Ancient India', 'Q. Singh', 'DEMO-017', 4, 350.00, 3, 3),
(18, 'Modern India', 'R. Sharma', 'DEMO-018', 4, 400.00, 3, 3),
(19, 'World History', 'S. Verma', 'DEMO-019', 4, 550.00, 2, 2),
(20, 'Indian Culture', 'T. Gupta', 'DEMO-020', 4, 280.00, 3, 3),
(21, 'Short Stories', 'U. Kumar', 'DEMO-021', 5, 200.00, 4, 4),
(22, 'English Poetry', 'V. Singh', 'DEMO-022', 5, 250.00, 3, 3),
(23, 'Hindi Stories', 'W. Sharma', 'DEMO-023', 5, 220.00, 3, 3),
(24, 'Creative Writing', 'X. Verma', 'DEMO-024', 5, 350.00, 2, 2),
(25, 'Reading Skills', 'Y. Gupta', 'DEMO-025', 5, 180.00, 4, 4);

-- Negative day offsets are past dates; positive offsets are future dates.
-- NULL return_date means the book has not yet been returned.
INSERT INTO issues (issue_id, member_id, book_id, issue_date, due_date, return_date) VALUES
(1, 1, 1, DATE_SUB(@today, INTERVAL 30 DAY), DATE_SUB(@today, INTERVAL 16 DAY), DATE_SUB(@today, INTERVAL 12 DAY)),
(2, 2, 2, DATE_SUB(@today, INTERVAL 28 DAY), DATE_SUB(@today, INTERVAL 14 DAY), DATE_SUB(@today, INTERVAL 15 DAY)),
(3, 3, 3, DATE_SUB(@today, INTERVAL 25 DAY), DATE_SUB(@today, INTERVAL 11 DAY), NULL),
(4, 4, 4, DATE_SUB(@today, INTERVAL 24 DAY), DATE_SUB(@today, INTERVAL 10 DAY), DATE_SUB(@today, INTERVAL 8 DAY)),
(5, 5, 5, DATE_SUB(@today, INTERVAL 22 DAY), DATE_SUB(@today, INTERVAL 8 DAY), NULL),
(6, 6, 6, DATE_SUB(@today, INTERVAL 20 DAY), DATE_SUB(@today, INTERVAL 6 DAY), DATE_SUB(@today, INTERVAL 7 DAY)),
(7, 7, 7, DATE_SUB(@today, INTERVAL 19 DAY), DATE_SUB(@today, INTERVAL 5 DAY), NULL),
(8, 8, 8, DATE_SUB(@today, INTERVAL 18 DAY), DATE_SUB(@today, INTERVAL 4 DAY), DATE_SUB(@today, INTERVAL 2 DAY)),
(9, 1, 9, DATE_SUB(@today, INTERVAL 17 DAY), DATE_SUB(@today, INTERVAL 3 DAY), NULL),
(10, 2, 10, DATE_SUB(@today, INTERVAL 16 DAY), DATE_SUB(@today, INTERVAL 2 DAY), DATE_SUB(@today, INTERVAL 3 DAY)),
(11, 3, 11, DATE_SUB(@today, INTERVAL 14 DAY), @today, NULL),
(12, 4, 12, DATE_SUB(@today, INTERVAL 13 DAY), DATE_ADD(@today, INTERVAL 1 DAY), NULL),
(13, 5, 13, DATE_SUB(@today, INTERVAL 12 DAY), DATE_ADD(@today, INTERVAL 2 DAY), NULL),
(14, 6, 14, DATE_SUB(@today, INTERVAL 11 DAY), DATE_ADD(@today, INTERVAL 3 DAY), DATE_SUB(@today, INTERVAL 1 DAY)),
(15, 7, 15, DATE_SUB(@today, INTERVAL 10 DAY), DATE_ADD(@today, INTERVAL 4 DAY), NULL),
(16, 8, 16, DATE_SUB(@today, INTERVAL 9 DAY), DATE_ADD(@today, INTERVAL 5 DAY), NULL),
(17, 1, 1, DATE_SUB(@today, INTERVAL 7 DAY), DATE_ADD(@today, INTERVAL 7 DAY), NULL),
(18, 2, 3, DATE_SUB(@today, INTERVAL 6 DAY), DATE_ADD(@today, INTERVAL 8 DAY), NULL),
(19, 3, 4, DATE_SUB(@today, INTERVAL 4 DAY), DATE_ADD(@today, INTERVAL 10 DAY), NULL),
(20, 4, 12, DATE_SUB(@today, INTERVAL 2 DAY), DATE_ADD(@today, INTERVAL 12 DAY), NULL);

-- Example fines, using Rs 5 per late day for returned books only.
INSERT INTO fines (fine_id, issue_id, amount, status) VALUES
(1, 1, 20.00, 'Paid'),
(2, 4, 10.00, 'Unpaid'),
(3, 8, 10.00, 'Unpaid');

-- Keep available copies consistent with outstanding issues in the seed data.
-- This is a one-time update, not automatic stock management.
UPDATE books AS b
SET available_copies = total_copies - (
    SELECT COUNT(*) FROM issues AS i
    WHERE i.book_id = b.book_id AND i.return_date IS NULL
);
COMMIT;

-- Verify expected counts: 10, 25, 20, 5, 3.
SELECT COUNT(*) AS total_members FROM members;
SELECT COUNT(*) AS total_books FROM books;
SELECT COUNT(*) AS total_issues FROM issues;
SELECT COUNT(*) AS total_categories FROM categories;
SELECT COUNT(*) AS total_fines FROM fines;
