CREATE DATABASE IF NOT EXISTS shopping_management;

USE shopping_management;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0),
    supplier VARCHAR(100),
    created_date DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50),
    age INT CHECK (age >= 18),
    registration_date DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    payment_mode VARCHAR(30) NOT NULL,
    sale_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

SHOW DATABASES;

USE shopping_management;

SHOW TABLES;

DESC products;

DESC customers;

DESC sales;

INSERT INTO products VALUES
(101, 'Smartphone', 'Electronics', 25000, 20, 'Tech Solutions', '2025-01-01'),
(102, 'Laptop', 'Electronics', 55000, 8, 'Dell Technologies', '2025-01-02'),
(103, 'Headphones', 'Electronics', 2000, 30, 'Sound Tech', '2025-01-03'),
(104, 'Keyboard', 'Electronics', 1500, 15, 'Tech World', '2025-01-04'),
(105, 'Smartwatch', 'Electronics', 8000, 7, 'Samsung Tech', '2025-01-05'),
(106, 'Office Chair', 'Furniture', 5000, 12, 'Home Furniture', '2025-01-06'),
(107, 'Dining Table', 'Furniture', 12000, 5, 'Wooden Works', '2025-01-07'),
(108, 'Sofa', 'Furniture', 30000, 4, 'Comfort Furniture', '2025-01-08'),
(109, 'T-Shirt', 'Clothing', 800, 50, 'Fashion Hub', '2025-01-09'),
(110, 'Jeans', 'Clothing', 1800, 25, 'Style Tech', '2025-01-10'),
(111, 'Shoes', 'Footwear', 3000, 18, 'Sports Tech', '2025-01-11'),
(112, 'Backpack', 'Accessories', 1500, 22, 'Bag World', '2025-01-12'),
(113, 'Camera', 'Electronics', 45000, 6, 'Canon Tech', '2025-01-13'),
(114, 'Printer', 'Electronics', 10000, 9, 'Print Solutions', '2025-01-14'),
(115, 'Water Bottle', 'Accessories', 500, 40, 'Daily Needs', '2025-01-15');

INSERT INTO customers VALUES
(201, 'Arun Kumar', 'arun@gmail.com', 'Bangalore', 25, '2025-01-01'),
(202, 'Ananya Sharma', 'ananya@gmail.com', 'Chennai', 22, '2025-01-02'),
(203, 'Rahul Reddy', 'rahul@gmail.com', 'Hyderabad', 28, '2025-01-03'),
(204, 'Priya Singh', 'priya@gmail.com', 'Mysore', 24, '2025-01-04'),
(205, 'Kiran Kumar', 'kiran@gmail.com', 'Bangalore', 30, '2025-01-05'),
(206, 'Sneha Rao', 'sneha@gmail.com', 'Chennai', 26, '2025-01-06'),
(207, 'Vijay Kumar', 'vijay@gmail.com', 'Mumbai', 32, '2025-01-07'),
(208, 'Divya Reddy', 'divya@gmail.com', 'Hyderabad', 23, '2025-01-08'),
(209, 'Rohit Sharma', 'rohit@gmail.com', 'Mysore', 27, '2025-01-09'),
(210, 'Meena Patel', 'meena@gmail.com', 'Bangalore', 29, '2025-01-10'),
(211, 'Ajay Kumar', 'ajay@gmail.com', 'Chennai', 25, '2025-01-11'),
(212, 'Swathi Rao', 'swathi@gmail.com', 'Delhi', 21, '2025-01-12'),
(213, 'Manoj Kumar', 'manoj@gmail.com', 'Mumbai', 31, '2025-01-13'),
(214, 'Keerthi Reddy', 'keerthi@gmail.com', 'Hyderabad', 24, '2025-01-14'),
(215, 'Nisha Sharma', 'nisha@gmail.com', 'Mysore', 28, '2025-01-15');

INSERT INTO sales VALUES
(301, 201, 101, 2, 50000, 'UPI', '2024-12-15'),
(302, 202, 102, 1, 55000, 'Credit Card', '2024-12-20'),
(303, 203, 103, 3, 6000, 'UPI', '2025-01-05'),
(304, 204, 104, 2, 3000, 'Cash', '2025-01-08'),
(305, 205, 105, 1, 8000, 'Debit Card', '2025-01-10'),
(306, 206, 106, 2, 10000, 'UPI', '2025-02-01'),
(307, 207, 107, 1, 12000, 'Credit Card', '2025-02-05'),
(308, 208, 108, 1, 30000, 'UPI', '2025-02-10'),
(309, 209, 109, 5, 4000, 'Cash', '2025-02-15'),
(310, 210, 110, 2, 3600, 'Debit Card', '2025-03-01'),
(311, 201, 111, 2, 6000, 'UPI', '2025-03-05'),
(312, 202, 112, 3, 4500, 'Credit Card', '2025-03-10'),
(313, 203, 113, 1, 45000, 'UPI', '2025-03-15'),
(314, 204, 101, 1, 25000, 'Cash', '2025-04-01'),
(315, 205, 102, 1, 55000, 'UPI', '2025-04-05'),
(316, 206, 103, 4, 8000, 'Debit Card', '2025-04-10'),
(317, 207, 105, 2, 16000, 'Credit Card', '2025-04-15'),
(318, 208, 106, 3, 15000, 'UPI', '2025-05-01'),
(319, 209, 107, 2, 24000, 'Cash', '2025-05-05'),
(320, 210, 108, 1, 30000, 'UPI', '2025-05-10'),
(321, 211, 109, 4, 3200, 'Debit Card', '2025-05-15'),
(322, 212, 110, 3, 5400, 'Credit Card', '2025-06-01'),
(323, 213, 111, 2, 6000, 'UPI', '2025-06-05'),
(324, 201, 113, 1, 45000, 'Cash', '2025-06-10'),
(325, 202, 101, 2, 50000, 'UPI', '2025-06-15');

SELECT * FROM products;

SELECT * FROM customers;

SELECT * FROM sales;

SELECT * FROM products;

SELECT product_name, price FROM products;

SELECT DISTINCT category FROM products;

SELECT * FROM products WHERE price > 5000;

SELECT * FROM products WHERE price < 2000;

SELECT * FROM products WHERE category = 'Electronics';

SELECT * FROM products WHERE stock_quantity < 10;

SELECT * FROM products WHERE category = 'Electronics' AND price > 10000;

SELECT * FROM products WHERE category = 'Electronics' OR category = 'Furniture';

SELECT * FROM products WHERE NOT category = 'Clothing';

SELECT * FROM products WHERE product_name LIKE 'S%';

SELECT * FROM products WHERE product_name LIKE '%e';

SELECT * FROM products WHERE product_name LIKE '%Phone%';

SELECT * FROM customers WHERE customer_name LIKE 'A%';

SELECT * FROM customers WHERE city IN ('Bangalore', 'Chennai', 'Mysore');

SELECT * FROM products WHERE price BETWEEN 1000 AND 10000;

SELECT * FROM customers WHERE age BETWEEN 20 AND 30;

SELECT * FROM products WHERE supplier LIKE '%Tech%';

SELECT * FROM products ORDER BY price ASC;

SELECT * FROM products ORDER BY price DESC;

SELECT * FROM products ORDER BY price DESC LIMIT 5;

SELECT * FROM products ORDER BY price ASC LIMIT 5;

SELECT * FROM customers ORDER BY customer_name ASC;

SELECT * FROM sales ORDER BY sale_date DESC LIMIT 10;

SELECT * FROM products ORDER BY stock_quantity ASC;

UPDATE products
SET price = 26000
WHERE product_id = 101;

UPDATE products
SET price = price * 1.10
WHERE category = 'Electronics';

UPDATE products
SET stock_quantity = 25
WHERE product_id = 103;

UPDATE customers
SET city = 'Bangalore'
WHERE customer_id = 203;

UPDATE customers
SET email = 'arun.kumar@gmail.com'
WHERE customer_id = 201;

UPDATE sales
SET payment_mode = 'UPI'
WHERE sale_id = 304;

SELECT * FROM sales WHERE product_id = 115;

DELETE FROM products
WHERE product_id = 115;

SELECT * FROM sales WHERE customer_id = 215;

DELETE FROM customers
WHERE customer_id = 215;

DELETE FROM sales
WHERE sale_date < '2025-01-01';

ALTER TABLE products
ADD discount_percentage DECIMAL(5,2) DEFAULT 0;

ALTER TABLE customers
ADD mobile_number VARCHAR(15);

ALTER TABLE products
MODIFY supplier VARCHAR(150);

ALTER TABLE products
RENAME COLUMN created_date TO product_added_date;

ALTER TABLE products
ADD product_status VARCHAR(20) DEFAULT 'Available';

ALTER TABLE products
DROP COLUMN discount_percentage;

DESC products;

DESC customers;

DESC sales;

SELECT COUNT(*) AS total_products FROM products;

SELECT COUNT(*) AS total_customers FROM customers;

SELECT COUNT(*) AS total_sales FROM sales;

SELECT SUM(total_amount) AS total_revenue FROM sales;

SELECT AVG(price) AS average_product_price FROM products;

SELECT MAX(price) AS highest_product_price FROM products;

SELECT MIN(price) AS lowest_product_price FROM products;

SELECT MAX(total_amount) AS highest_sales_transaction FROM sales;

SELECT SUM(quantity) AS total_quantity_sold FROM sales;

SELECT AVG(total_amount) AS average_sales_value FROM sales;

SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category;

SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category;

SELECT category, SUM(stock_quantity) AS total_stock
FROM products
GROUP BY category;

SELECT p.category, SUM(s.total_amount) AS total_revenue
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.category;

SELECT payment_mode, COUNT(*) AS total_transactions
FROM sales
GROUP BY payment_mode;

SELECT p.product_name, COALESCE(SUM(s.quantity), 0) AS total_quantity_sold
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name;

SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category
HAVING COUNT(*) > 3;

SELECT p.product_name, SUM(s.quantity) AS total_quantity_sold
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(s.quantity) > 5;

SELECT payment_mode, COUNT(*) AS total_transactions
FROM sales
GROUP BY payment_mode
HAVING COUNT(*) > 5;

SELECT c.customer_name, s.sale_id, s.quantity, s.total_amount, s.payment_mode, s.sale_date
FROM customers c
INNER JOIN sales s ON c.customer_id = s.customer_id;

SELECT p.product_name, s.quantity
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id;

SELECT c.customer_name, p.product_name, s.total_amount
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id;

SELECT c.customer_name, p.product_name
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id;

SELECT c.customer_id, c.customer_name, s.sale_id, s.total_amount
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id;

SELECT p.product_id, p.product_name, s.sale_id, s.quantity
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id;

SELECT s.sale_id, c.customer_name, s.total_amount, s.payment_mode
FROM sales s
RIGHT JOIN customers c ON s.customer_id = c.customer_id;

SELECT c.customer_name, p.product_name, p.category, s.quantity, s.payment_mode, s.total_amount
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id;

SELECT * FROM products ORDER BY product_name;

SELECT * FROM products WHERE stock_quantity < 10;

SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

SELECT product_name, price
FROM products
WHERE price = (SELECT MAX(price) FROM products)
UNION
SELECT product_name, price
FROM products
WHERE price = (SELECT MIN(price) FROM products);

SELECT * FROM customers;

SELECT s.sale_id, c.customer_name, p.product_name, s.quantity, s.total_amount, s.payment_mode, s.sale_date
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id;

SELECT SUM(total_amount) AS total_revenue FROM sales;

SELECT payment_mode, COUNT(*) AS total_transactions, SUM(total_amount) AS total_revenue
FROM sales
GROUP BY payment_mode;

SELECT p.product_name, SUM(s.quantity) AS total_quantity_sold
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC;

SELECT c.customer_id, c.customer_name, SUM(s.total_amount) AS total_purchase_amount
FROM customers c
INNER JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name;

SELECT p.product_id, p.product_name, SUM(s.total_amount) AS total_revenue
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 1;

SELECT c.customer_id, c.customer_name, s.sale_id, s.total_amount
FROM customers c
INNER JOIN sales s ON c.customer_id = s.customer_id
ORDER BY s.total_amount DESC
LIMIT 1;

SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.sale_id IS NULL;

SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL;

SELECT p.category, SUM(s.total_amount) AS total_revenue
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY total_revenue DESC
LIMIT 1;

SELECT * FROM products
WHERE stock_quantity < 5;

SELECT payment_mode, SUM(total_amount) AS total_revenue
FROM sales
GROUP BY payment_mode;

SELECT p.product_name, SUM(s.quantity) AS total_quantity_sold
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

SELECT c.customer_id, c.customer_name, COUNT(DISTINCT s.product_id) AS different_products_purchased
FROM customers c
INNER JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT s.product_id) > 1;

SELECT YEAR(sale_date) AS sale_year, MONTH(sale_date) AS sale_month, COUNT(*) AS total_transactions, SUM(quantity) AS total_quantity_sold, SUM(total_amount) AS monthly_revenue
FROM sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sale_year, sale_month;