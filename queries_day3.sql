-- Day 3: MySQL joins, grouping, aggregates, filters and date functions.
USE library_db;

-- 01. INNER JOIN: show each issue with the member name and book title.
SELECT i.issue_id, m.member_name, b.title, i.issue_date
FROM issues AS i
INNER JOIN members AS m ON i.member_id = m.member_id
INNER JOIN books AS b ON i.book_id = b.book_id;

-- 02. LEFT JOIN: show all members, including those who have never borrowed.
SELECT m.member_name, i.issue_id
FROM members AS m
LEFT JOIN issues AS i ON m.member_id = i.member_id;

-- 03. RIGHT JOIN: show all books, including those without an issue record.
SELECT b.title, i.issue_id
FROM issues AS i
RIGHT JOIN books AS b ON i.book_id = b.book_id;

-- 04. Count historical issue records for each member (including zero).
SELECT m.member_id, m.member_name, COUNT(i.issue_id) AS total_issues
FROM members AS m
LEFT JOIN issues AS i ON m.member_id = i.member_id
GROUP BY m.member_id, m.member_name
ORDER BY total_issues DESC, m.member_id;

-- 05. Count issues per book category and show the most popular category.
-- If categories tie for first, the lower category ID is selected.
SELECT c.category_id, c.category_name, COUNT(i.issue_id) AS issue_count
FROM categories AS c
LEFT JOIN books AS b ON c.category_id = b.category_id
LEFT JOIN issues AS i ON b.book_id = i.book_id
GROUP BY c.category_id, c.category_name
ORDER BY issue_count DESC, c.category_id
LIMIT 1;

-- 06. Show members with two or more issue records using HAVING.
SELECT m.member_id, m.member_name, COUNT(i.issue_id) AS total_issues
FROM members AS m
INNER JOIN issues AS i ON m.member_id = i.member_id
GROUP BY m.member_id, m.member_name
HAVING COUNT(i.issue_id) >= 2;

-- 07. Count titles and sum total physical copies for each category.
SELECT c.category_name, COUNT(b.book_id) AS book_titles,
       SUM(b.total_copies) AS physical_copies
FROM categories AS c
INNER JOIN books AS b ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name;

-- 08. Calculate average book price by category.
SELECT c.category_name, AVG(b.price) AS average_price
FROM categories AS c
INNER JOIN books AS b ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name;

-- 09. Find the lowest and highest book prices.
SELECT MIN(price) AS lowest_price, MAX(price) AS highest_price
FROM books;

-- 10. Calculate total fine amounts grouped by payment status.
SELECT status, SUM(amount) AS total_amount
FROM fines
GROUP BY status;

-- 11. Find book titles containing the word Basics using LIKE.
SELECT book_id, title, price
FROM books
WHERE title LIKE '%Basics%';

-- 12. Show books from categories 1 and 3 using IN.
SELECT book_id, title, category_id
FROM books
WHERE category_id IN (1, 3);

-- 13. Find books priced between 250 and 500, including both endpoints.
SELECT title, price
FROM books
WHERE price BETWEEN 250 AND 500
ORDER BY price;

-- 14. List unique member IDs that have at least one issue record.
SELECT DISTINCT member_id
FROM issues
ORDER BY member_id;

-- 15. Show today's date using CURDATE and a column alias.
SELECT CURDATE() AS today;

-- 16. Show overdue, unreturned books and the number of days overdue.
SELECT i.issue_id, m.member_name, b.title, i.due_date,
       DATEDIFF(CURDATE(), i.due_date) AS days_overdue
FROM issues AS i
INNER JOIN members AS m ON i.member_id = m.member_id
INNER JOIN books AS b ON i.book_id = b.book_id
WHERE i.return_date IS NULL AND i.due_date < CURDATE()
ORDER BY days_overdue DESC;

-- 17. Calculate borrowing duration in days for returned books.
SELECT issue_id, issue_date, return_date,
       DATEDIFF(return_date, issue_date) AS days_borrowed
FROM issues
WHERE return_date IS NOT NULL;

-- 18. List members with unpaid fines and the total unpaid amount.
SELECT m.member_id, m.member_name, SUM(f.amount) AS unpaid_amount
FROM members AS m
INNER JOIN issues AS i ON m.member_id = i.member_id
INNER JOIN fines AS f ON i.issue_id = f.issue_id
WHERE f.status = 'Unpaid'
GROUP BY m.member_id, m.member_name;

-- 19. Find books that have never been issued using LEFT JOIN and IS NULL.
SELECT b.book_id, b.title
FROM books AS b
LEFT JOIN issues AS i ON b.book_id = i.book_id
WHERE i.issue_id IS NULL;

-- 20. Show unreturned books whose due date is today or in the next 7 days.
SELECT i.issue_id, m.member_name, b.title, i.due_date
FROM issues AS i
INNER JOIN members AS m ON i.member_id = m.member_id
INNER JOIN books AS b ON i.book_id = b.book_id
WHERE i.return_date IS NULL
  AND i.due_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY)
ORDER BY i.due_date;
