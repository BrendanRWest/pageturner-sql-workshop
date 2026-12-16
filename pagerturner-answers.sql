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


