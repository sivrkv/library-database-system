--QUERIES

--1. View all books
SELECT * FROM books;

--2. View all active members
SELECT * 
FROM members
WHERE is_active = 'YES';

--3. List books with price greater than 400
SELECT title, price
FROM books
WHERE price > 400;


--4. Show books with publisher name
SELECT b.title, p.publisher_name
FROM books b
JOIN publishers p
ON b.publisher_id = p.publisher_id;

--5. Show book title with category
SELECT b.title, c.category_name
FROM books b
JOIN categories c
ON b.category_id = c.category_id;

--6. Show book with author name
SELECT b.title, a.author_name
FROM books b
JOIN book_authors ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id;


--7. Show all issued books (not returned)
SELECT t.transaction_id, b.title, m.member_name
FROM transactions t
JOIN books b ON t.book_id = b.book_id
JOIN members m ON t.member_id = m.member_id
WHERE t.status = 'ISSUED';

--8. Show late returned books with fine
SELECT t.transaction_id, b.title, t.fine_amount
FROM transactions t
JOIN books b ON t.book_id = b.book_id
WHERE t.fine_amount > 0;

--9. Total fine collected
SELECT SUM(fine_amount) AS total_fine
FROM transactions;


--10. Count books per category
SELECT c.category_name, COUNT(b.book_id) AS total_books
FROM categories c
LEFT JOIN books b ON c.category_id = b.category_id
GROUP BY c.category_name;

--11. Most borrowed book
SELECT b.title, COUNT(t.book_id) AS borrow_count
FROM books b
JOIN transactions t ON b.book_id = t.book_id
GROUP BY b.title
ORDER BY borrow_count DESC;

--12. Members who borrowed more than 1 book
SELECT m.member_name, COUNT(t.transaction_id) AS total_books
FROM members m
JOIN transactions t ON m.member_id = t.member_id
GROUP BY m.member_name
HAVING COUNT(t.transaction_id) > 1;


--13. Find books that were never borrowed

SELECT title
FROM books
WHERE book_id NOT IN (
    SELECT book_id FROM transactions
);

--14. Find member who paid highest fine
SELECT member_name
FROM members
WHERE member_id = (
    SELECT member_id
    FROM transactions
    GROUP BY member_id
    ORDER BY SUM(fine_amount) DESC
    FETCH FIRST 1 ROW ONLY
);


--15. Deactivate a member
UPDATE members
SET is_active = 'NO'
WHERE member_id = 3;


--16. Rank books by borrow count
SELECT title,
       COUNT(t.book_id) AS borrow_count,
       RANK() OVER (ORDER BY COUNT(t.book_id) DESC) AS ranking
FROM books b
JOIN transactions t ON b.book_id = t.book_id
GROUP BY title;