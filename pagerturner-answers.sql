-- Question 1
SELECT title, price FROM books
ORDER BY price DESC;

-- Question 2
SELECT title, publication_year FROM books
WHERE publication_year > 2000;

-- Question 3
SELECT * FROM customers
WHERE country = 'USA';

-- Question 4
SELECT DISTINCT country FROM customers;

-- Question 5
SELECT title, price FROM books
ORDER BY price ASC
LIMIT 5;

-- Question 6
SELECT * FROM books
WHERE title LIKE '%Foundation%';

-- Question 7
SELECT * FROM books
WHERE stock_quantity = 0;

-- Question 8
SELECT COUNT(*) AS book_total
FROM books;

-- Question 9
SELECT ROUND(AVG(price), 2) AS avg_price
FROM books;

-- Question 10
SELECT MIN(price) AS lowest_price, MAX(price) AS highest_price
FROM books;

-- Question 11
SELECT genre_id, COUNT(*) AS book_count
FROM books
GROUP BY genre_id;

-- Question 12
SELECT genre_id, SUM(stock_quantity) AS stock_count
FROM books
GROUP BY genre_id;

-- Question 13
SELECT genre_id, COUNT(*) AS total_books
FROM books GROUP BY genre_id
HAVING COUNT(*) > 3;

-- Question 14
SELECT status, COUNT(*) AS total_orders
FROM orders GROUP BY status;

-- Question 15
SELECT b.title, CONCAT(a.first_name, ' ', a.last_name) AS author_name
FROM books AS b
INNER JOIN authors AS a ON b.author_id = a.author_id;

-- Question 16
SELECT b.title, g.name AS genre_name
FROM books AS b
INNER JOIN genres AS g ON b.genre_id = g.genre_id;

-- Question 17
SELECT o.order_id, o.order_date, CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id;

-- Question 18
SELECT b.title, oi.quantity, oi.unit_price
FROM order_items AS oi
INNER JOIN books AS b ON oi.book_id = b.book_id;

-- Question 19
SELECT CONCAT(a.first_name, ' ', a.last_name) AS name_author,
       COUNT(b.book_id) AS book_count -- Not sure if repeating aliases is a bad idea, but sort of out of options here haha
FROM authors AS a
LEFT JOIN books AS b ON a.author_id = b.author_id
GROUP BY a.author_id, a.first_name, a.last_name;

-- Question 20
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer_name, COUNT(o.order_id) AS order_count
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Question 21
SELECT b.title, ROUND(AVG(r.rating), 1) AS avg_rating
FROM books AS b
INNER JOIN reviews AS r ON b.book_id = r.book_id
GROUP BY b.book_id, b.title;

-- Question 22
SELECT title, price
FROM books
WHERE price > (
	SELECT AVG(price)
    FROM books)
ORDER BY price ASC;

-- Question 23
SELECT book_id, title
FROM books
WHERE book_id NOT IN (
	SELECT book_id
    FROM order_items
    WHERE book_id IS NOT NULL
);

-- Question 24
SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Question 25
SELECT b.book_id, b.title, SUM(r.review_id) AS total_reviews
FROM books AS b
INNER JOIN reviews AS r
	ON b.book_id = r.book_id
GROUP BY b.book_id, b.title
ORDER BY total_reviews DESC
LIMIT 1;

-- Question 26
SELECT b.title, SUM(oi.quantity) as total_copies
FROM books AS b
INNER JOIN order_items AS oi ON b.book_id = oi.book_id
GROUP BY b.book_id, b.title
ORDER BY total_sold DESC
LIMIT 1;

-- Question 27
SELECT g.name, SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM genres AS g
INNER JOIN books AS b
    ON g.genre_id = b.genre_id
INNER JOIN order_items AS oi
    ON b.book_id = oi.book_id
GROUP BY g.genre_id, g.name
ORDER BY total_revenue DESC;

-- Question 28
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer_name, SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers AS c
INNER JOIN orders AS o
	ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
	ON o.order_id = oi.order_id
GROUP BY c.customer_id, customer_name
ORDER BY total_spent DESC; -- I believe 2 customers are left out using this method, but I couldn't figure out a better way

-- Question 29
SELECT CONCAT(a.first_name, ' ', a.last_name) AS author_name,
       ROUND(AVG(r.rating), 2) AS avg_rating
FROM authors AS a
INNER JOIN books AS b
    ON a.author_id = b.author_id
INNER JOIN reviews AS r
    ON b.book_id = r.book_id
GROUP BY a.author_id, a.first_name, a.last_name
ORDER BY AVG(r.rating) DESC
LIMIT 1;

-- Question 30
SELECT g.name AS genre_name, b.title, b.price
FROM books AS b
INNER JOIN genres AS g
    ON b.genre_id = g.genre_id
WHERE b.price = (
    SELECT MAX(book.price)
    FROM books AS book
    WHERE book.genre_id = b.genre_id
); -- This one is messed up Raymond... Very challenging

