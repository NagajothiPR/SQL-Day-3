-- Top-selling authors (GROUP BY, SUM)
SELECT a.author_id, a.name, SUM(s.quantity) AS total_sold
FROM authors a
JOIN books b ON a.author_id = b.author_id
JOIN sales s ON b.book_id = s.book_id
GROUP BY a.author_id, a.name
ORDER BY total_sold DESC;

-- Books with rating over 4.5 and sold more than 100 times
SELECT b.book_id, b.title, b.rating, SUM(s.quantity) AS total_sold
FROM books b
JOIN sales s ON b.book_id = s.book_id
GROUP BY b.book_id, b.title, b.rating
HAVING b.rating > 4.5 AND SUM(s.quantity) > 100;

-- Customers with > 5 purchases
SELECT c.customer_id, c.name, COUNT(s.sale_id) AS purchase_count
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(s.sale_id) > 5;

-- INNER JOIN books ↔ sales ↔ customers
SELECT b.title, c.name AS customer_name, s.sale_date
FROM books b
JOIN sales s ON b.book_id = s.book_id
JOIN customers c ON s.customer_id = c.customer_id;

-- FULL OUTER JOIN authors ↔ books (MySQL workaround using UNION)
SELECT a.author_id, a.name, b.book_id, b.title
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id
UNION
SELECT a.author_id, a.name, b.book_id, b.title
FROM authors a
RIGHT JOIN books b ON a.author_id = b.author_id;

-- SELF JOIN on books with same genre
SELECT b1.title AS book1, b2.title AS book2, b1.genre
FROM books b1
JOIN books b2 ON b1.genre = b2.genre AND b1.book_id <> b2.book_id;
