
-- Create Books Table
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    genre VARCHAR(100),
    published_year INT,
    price DECIMAL(10, 2),
    stock INT
);


-- Create Customers Table
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(50),
    city VARCHAR(100),
    country VARCHAR(100)
);


-- Create Employee Data Table
DROP TABLE IF EXISTS employee_data CASCADE;

CREATE TABLE employee_data (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    department VARCHAR(100),
    salary NUMERIC(12, 2),
    hire_date DATE,
    age INT
);


-- Set Date Format
SET datestyle TO 'ISO, DMY';


-- Create Employee Table With Error Data
DROP TABLE IF EXISTS employee_data_with_error CASCADE;

CREATE TABLE employee_data_with_error (
    employee_id TEXT,
    first_name TEXT,
    last_name TEXT,
    email TEXT,
    department TEXT,
    salary TEXT,
    hire_date TEXT,
    age TEXT
);


-- Create Orders Table
DROP TABLE IF EXISTS orders CASCADE;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    book_id INT REFERENCES books(book_id),
    order_date DATE,
    quantity INT,
    total_amount NUMERIC(12, 2)
);


-- Import CSV Files
-- Change file paths according to your computer.

-- COPY books
-- FROM 'F:/EXCEL/Books.csv'
-- DELIMITER ','
-- CSV HEADER;

-- COPY customers
-- FROM 'F:/EXCEL/Customers.csv'
-- DELIMITER ','
-- CSV HEADER;

-- COPY employee_data
-- FROM 'F:/EXCEL/employee_data.csv'
-- DELIMITER ','
-- CSV HEADER;

-- COPY employee_data_with_error
-- FROM 'F:/EXCEL/employee_data with error.csv'
-- DELIMITER ','
-- CSV HEADER;

-- COPY orders
-- FROM 'F:/EXCEL/Orders.csv'
-- DELIMITER ','
-- CSV HEADER;


-- ================= BASIC QUERIES =================


-- 1) Retrieve all books in the Fiction genre.
SELECT *
FROM books
WHERE genre = 'Fiction';


-- 2) Find books published after 1950.
SELECT *
FROM books
WHERE published_year > 1950;


-- 3) List all customers from Canada.
SELECT *
FROM customers
WHERE country = 'Canada';


-- 4) Show orders placed in November 2023.
SELECT *
FROM orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';


-- 5) Retrieve the total stock of available books.
SELECT SUM(stock) AS total_stock_books
FROM books;


-- 6) Find the most expensive book.
SELECT *
FROM books
ORDER BY price DESC
LIMIT 1;

-- Another way using subquery.
SELECT *
FROM books
WHERE price = (SELECT MAX(price) FROM books);


-- 7) Show customers who ordered more than 1 quantity of a book.
SELECT DISTINCT c.*
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.quantity > 1;


-- 8) Retrieve orders where the total amount exceeds $20.
SELECT *
FROM orders
WHERE total_amount > 20;


-- 9) List all available genres.
SELECT DISTINCT genre
FROM books;


-- 10) Find books with the lowest stock.
SELECT *
FROM books
WHERE stock = (SELECT MIN(stock) FROM books);


-- 11) Calculate total revenue generated from all orders.
SELECT SUM(total_amount) AS revenue
FROM orders;


-- ================= ADVANCED QUERIES =================


-- 12) Retrieve total books sold for each genre.
SELECT
    b.genre,
    SUM(o.quantity) AS total_sold
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.genre;


-- 13) Find the average price of Fantasy books.
SELECT AVG(price) AS average_price
FROM books
WHERE genre = 'Fantasy';


-- 14) List customers who placed at least 2 orders.
SELECT
    c.customer_id,
    c.name,
    c.email,
    COUNT(o.order_id) AS order_count
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name, c.email
HAVING COUNT(o.order_id) >= 2;


-- 15) Find the most frequently ordered book.
SELECT
    b.book_id,
    b.title,
    COUNT(o.order_id) AS order_count
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.book_id, b.title
ORDER BY order_count DESC
LIMIT 1;


-- 16) Show the top 3 most expensive Fantasy books.
SELECT *
FROM books
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;


-- 17) Retrieve total quantity of books sold by each author.
SELECT
    b.author,
    SUM(o.quantity) AS total_books_sold
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.author;


-- 18) List cities where customers spent over $30 in total.
SELECT
    c.city,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.total_amount) > 30;


-- 19) Find the customer who spent the most on orders.
SELECT
    c.customer_id,
    c.name,
    SUM(o.total_amount) AS total_spent
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 1;


-- 20) Calculate remaining stock after fulfilling all orders.
SELECT
    b.book_id,
    b.title,
    b.stock,
    COALESCE(SUM(o.quantity), 0) AS order_quantity,
    b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_quantity
FROM books b
LEFT JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.stock;


-- View all records
SELECT * FROM books;
SELECT * FROM customers;
SELECT * FROM orders;
