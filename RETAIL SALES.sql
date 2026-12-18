CREATE DATABASE retail_sales;

USE retail_sales;

SHOW TABLES;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    registration_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_method VARCHAR(30),
    payment_status VARCHAR(30),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

SHOW TABLES;

USE retail_sales;

INSERT INTO customers
(customer_name, email, city, registration_date)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Pune', '2025-01-10'),
('Priya Patil', 'priya@gmail.com', 'Mumbai', '2025-02-15'),
('Amit Verma', 'amit@gmail.com', 'Delhi', '2025-03-20'),
('Sneha Joshi', 'sneha@gmail.com', 'Pune', '2025-04-05'),
('Rohan Mehta', 'rohan@gmail.com', 'Mumbai', '2025-05-12'),
('Neha Singh', 'neha@gmail.com', 'Nashik', '2025-06-18'),
('Karan Shah', 'karan@gmail.com', 'Delhi', '2025-07-22'),
('Anjali More', 'anjali@gmail.com', 'Pune', '2025-08-11'),
('Vikas Kumar', 'vikas@gmail.com', 'Nashik', '2025-09-09'),
('Pooja Desai', 'pooja@gmail.com', 'Mumbai', '2025-10-14');

INSERT INTO products
(product_name, category, price, stock)
VALUES
('Laptop', 'Electronics', 55000, 20),
('Smartphone', 'Electronics', 25000, 35),
('Headphones', 'Electronics', 2000, 50),
('Office Chair', 'Furniture', 7500, 15),
('Study Table', 'Furniture', 6000, 12),
('Shoes', 'Fashion', 3000, 40),
('T-Shirt', 'Fashion', 800, 100),
('Watch', 'Accessories', 4500, 25),
('Backpack', 'Accessories', 1500, 30),
('Keyboard', 'Electronics', 1200, 45);

INSERT INTO orders
(customer_id, order_date, order_status)
VALUES
(1, '2025-11-01', 'Delivered'),
(2, '2025-11-02', 'Delivered'),
(3, '2025-11-03', 'Pending'),
(4, '2025-11-04', 'Delivered'),
(5, '2025-11-05', 'Cancelled'),
(1, '2025-11-06', 'Delivered'),
(6, '2025-11-07', 'Delivered'),
(7, '2025-11-08', 'Pending'),
(8, '2025-11-09', 'Delivered'),
(9, '2025-11-10', 'Delivered'),
(10, '2025-11-11', 'Delivered'),
(2, '2025-11-12', 'Delivered');

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 2000),
(2, 2, 1, 25000),
(2, 6, 2, 3000),
(3, 4, 1, 7500),
(4, 5, 1, 6000),
(4, 7, 3, 800),
(5, 8, 1, 4500),
(6, 2, 1, 25000),
(6, 10, 2, 1200),
(7, 9, 2, 1500),
(8, 1, 1, 55000),
(9, 6, 1, 3000),
(9, 7, 2, 800),
(10, 3, 1, 2000),
(11, 8, 1, 4500),
(11, 9, 1, 1500),
(12, 2, 1, 25000);

INSERT INTO payments
(order_id, payment_date, amount, payment_method, payment_status)
VALUES
(1, '2025-11-01', 59000, 'UPI', 'Paid'),
(2, '2025-11-02', 31000, 'Card', 'Paid'),
(3, '2025-11-03', 7500, 'UPI', 'Pending'),
(4, '2025-11-04', 8400, 'Cash', 'Paid'),
(5, '2025-11-05', 4500, 'Card', 'Refunded'),
(6, '2025-11-06', 27400, 'UPI', 'Paid'),
(7, '2025-11-07', 3000, 'Card', 'Paid'),
(8, '2025-11-08', 55000, 'UPI', 'Pending'),
(9, '2025-11-09', 4600, 'Cash', 'Paid'),
(10, '2025-11-10', 2000, 'UPI', 'Paid'),
(11, '2025-11-11', 6000, 'Card', 'Paid'),
(12, '2025-11-12', 25000, 'UPI', 'Paid');

SELECT * FROM customers;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM order_items;

SELECT * FROM payments;

SELECT * FROM customers;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT * FROM products;

SELECT product_name, category, price
FROM products
WHERE price > 5000;

SELECT *
FROM products
WHERE category = 'Electronics';

SELECT product_name, price
FROM products
ORDER BY price DESC;

SELECT SUM(stock) AS total_stock
FROM products;

SELECT AVG(price) AS average_price
FROM products;

SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

SELECT customer_name, city
FROM customers
WHERE city = 'Pune';

SELECT *
FROM products
WHERE price<3000;

#INNER JOIN
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.order_status
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

#LEFT JOIN – Find all customers
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_status
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

#RIGHT JOIN – Find all orders with customer details
SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.order_status
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;

SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS total_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id;

SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;

SELECT COUNT(*) AS total_products
FROM products;

SELECT SUM(stock) AS total_stock
FROM products;

SELECT ROUND(AVG(price), 2) AS average_price
FROM products;

SELECT MAX(price) AS highest_price
FROM products;

SELECT MIN(price) AS lowest_price
FROM products;

SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city;

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

SELECT
    category,
    ROUND(AVG(price), 2) AS average_price
FROM products
GROUP BY category;

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC;

SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
HAVING COUNT(*) > 2;

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity) > 2;

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;

SELECT
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;

SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

SELECT
    product_name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

SELECT
    product_name,
    price
FROM products
WHERE price = (
    SELECT MAX(price)
    FROM products
);

SELECT MAX(price) AS second_highest_price
FROM products
WHERE price < (
    SELECT MAX(price)
    FROM products
);

SELECT
    customer_id,
    customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);

SELECT
    customer_id,
    customer_name
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
    WHERE customer_id IS NOT NULL
);

SELECT
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
HAVING SUM(oi.quantity * oi.unit_price) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT
            SUM(oi2.quantity * oi2.unit_price) AS customer_total
        FROM orders o2
        JOIN order_items oi2
            ON o2.order_id = oi2.order_id
        WHERE o2.order_status = 'Delivered'
        GROUP BY o2.customer_id
    ) AS customer_spending
);

SELECT
    p.product_id,
    p.product_name
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items oi
    WHERE oi.product_id = p.product_id
);

SELECT
    c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
    GROUP BY o.customer_id
    HAVING COUNT(*) > 1
);

#Practical CTE examples
WITH expensive_products AS (
    SELECT product_name, price
    FROM products
    WHERE price > 5000
)
SELECT *
FROM expensive_products;

WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_spending
ORDER BY total_spending DESC;

WITH customer_spending AS (
    SELECT
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_spending
ORDER BY total_spending DESC
LIMIT 3;

WITH category_revenue AS (
    SELECT
        p.category,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    JOIN order_items oi
        ON p.product_id = oi.product_id
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY p.category
)
SELECT *
FROM category_revenue
ORDER BY revenue DESC;

WITH average_price AS (
    SELECT AVG(price) AS avg_price
    FROM products
)
SELECT
    product_name,
    price
FROM products
WHERE price > (
    SELECT avg_price
    FROM average_price
);

WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
),
high_value_customers AS (
    SELECT *
    FROM customer_spending
    WHERE total_spending > 10000
)
SELECT *
FROM high_value_customers
ORDER BY total_spending DESC;

SELECT
    product_name,
    price,
    ROW_NUMBER() OVER (
        ORDER BY price DESC
    ) AS row_num
FROM products;

SELECT
    product_name,
    price,
    RANK() OVER (
        ORDER BY price DESC
    ) AS product_rank
FROM products;

SELECT
    product_name,
    category,
    price,
    RANK() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS category_rank
FROM products;

SELECT
    order_id,
    order_date,
    LAG(order_date) OVER (
        ORDER BY order_date
    ) AS previous_order_date
FROM orders;

SELECT
    order_id,
    order_date,
    LEAD(order_date) OVER (
        ORDER BY order_date
    ) AS next_order_date
FROM orders;

WITH daily_sales AS (
    SELECT
        o.order_date,
        SUM(oi.quantity * oi.unit_price) AS daily_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.order_date
)
SELECT
    order_date,
    daily_revenue,
    SUM(daily_revenue) OVER (
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_revenue
FROM daily_sales;

WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_name,
    total_spending,
    DENSE_RANK() OVER (
        ORDER BY total_spending DESC
    ) AS customer_rank
FROM customer_sales;

WITH product_ranking AS (
    SELECT
        product_name,
        category,
        price,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY price DESC, product_id
        ) AS product_rank
    FROM products
)
SELECT *
FROM product_ranking
WHERE product_rank <= 3;

USE retail_sales;

SHOW TABLES;

SELECT 'customers' AS table_name,
       COUNT(*) AS total_records
FROM customers
UNION ALL
SELECT 'products', COUNT(*)
FROM products
UNION ALL
SELECT 'orders', COUNT(*)
FROM orders
UNION ALL
SELECT 'order_items', COUNT(*)
FROM order_items
UNION ALL
SELECT 'payments', COUNT(*)
FROM payments;

SELECT
    COUNT(*) AS total_customers,
    SUM(customer_name IS NULL) AS missing_names,
    SUM(email IS NULL) AS missing_emails,
    SUM(city IS NULL) AS missing_cities
FROM customers;

SELECT
    COUNT(*) AS total_products,
    SUM(product_name IS NULL) AS missing_names,
    SUM(category IS NULL) AS missing_categories,
    SUM(price IS NULL) AS missing_prices
FROM products;

SELECT
    email,
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;

SELECT
    product_name,
    COUNT(*) AS duplicate_count
FROM products
GROUP BY product_name
HAVING COUNT(*) > 1;

SELECT *
FROM products
WHERE price <= 0
   OR stock < 0;

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

SELECT
    payment_status,
    COUNT(*) AS total_payments
FROM payments
GROUP BY payment_status;

SELECT
    customer_id,
    customer_name,
    TRIM(customer_name) AS cleaned_name
FROM customers
WHERE customer_name <> TRIM(customer_name);

UPDATE customers
SET customer_name = TRIM(customer_name)
WHERE customer_name <> TRIM(customer_name);

SELECT
    customer_id,
    email
FROM customers
WHERE email <> LOWER(TRIM(email));

UPDATE customers
SET email = LOWER(TRIM(email))
WHERE email <> LOWER(TRIM(email));

SELECT *
FROM order_items
WHERE quantity <= 0
   OR unit_price <= 0;

SELECT *
FROM orders
WHERE customer_id IS NULL
   OR order_date IS NULL
   OR order_status IS NULL;

SELECT *
FROM payments
WHERE amount < 0
   OR payment_status IS NULL
   OR payment_method IS NULL;

CREATE OR REPLACE VIEW delivered_sales AS
SELECT
    o.order_id,
    o.order_date,
    c.customer_id,
    c.customer_name,
    c.city,
    p.product_id,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS total_amount
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered';

SELECT * FROM delivered_sales;

CREATE OR REPLACE VIEW customer_sales_summary AS
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    COUNT(DISTINCT ds.order_id) AS total_orders,
    SUM(ds.total_amount) AS total_spending
FROM customers c
JOIN delivered_sales ds
    ON c.customer_id = ds.customer_id
GROUP BY
    c.customer_id,
    c.customer_name,
    c.city;

SELECT *
FROM customer_sales_summary
ORDER BY total_spending DESC;

CREATE OR REPLACE VIEW product_sales_summary AS
SELECT
    product_id,
    product_name,
    category,
    SUM(quantity) AS total_quantity_sold,
    SUM(total_amount) AS total_revenue
FROM delivered_sales
GROUP BY
    product_id,
    product_name,
    category;

SELECT *
FROM product_sales_summary
ORDER BY total_revenue DESC;

CREATE OR REPLACE VIEW city_sales_summary AS
SELECT
    city,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(total_amount) AS total_revenue
FROM delivered_sales
GROUP BY city;

SELECT *
FROM city_sales_summary
ORDER BY total_revenue DESC;

SELECT
    SUM(total_amount) AS total_revenue
FROM delivered_sales;

SELECT
    COUNT(DISTINCT order_id) AS delivered_orders
FROM delivered_sales;

SELECT
    ROUND(
        SUM(total_amount) / COUNT(DISTINCT order_id), 2
    ) AS average_order_value
FROM delivered_sales;

SELECT
    COUNT(DISTINCT customer_id) AS purchasing_customers
FROM delivered_sales;

SELECT
    ROUND(
        100.0 * SUM(order_status = 'Cancelled') / COUNT(*),
        2
    ) AS cancellation_percentage
FROM orders;

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(total_amount) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS average_item_value
FROM delivered_sales;

SELECT
    ROUND(
        SUM(order_revenue) / COUNT(*), 2
    ) AS average_order_value
FROM (
    SELECT
        order_id,
        SUM(total_amount) AS order_revenue
    FROM delivered_sales
    GROUP BY order_id
) AS order_summary;

SELECT
    product_name,
    SUM(quantity) AS units_sold
FROM delivered_sales
GROUP BY product_id, product_name
ORDER BY units_sold DESC
LIMIT 5;

SELECT
    product_name,
    SUM(total_amount) AS total_revenue
FROM delivered_sales
GROUP BY product_id, product_name
ORDER BY total_revenue DESC
LIMIT 5;

SELECT
    category,
    SUM(total_amount) AS category_revenue
FROM delivered_sales
GROUP BY category
ORDER BY category_revenue DESC;

SELECT
    city,
    SUM(total_amount) AS total_revenue
FROM delivered_sales
GROUP BY city
ORDER BY total_revenue DESC;

SELECT
    customer_name,
    SUM(total_amount) AS total_spending
FROM delivered_sales
GROUP BY customer_id, customer_name
ORDER BY total_spending DESC
LIMIT 5;

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(total_amount) AS monthly_revenue
FROM delivered_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_payment_amount
FROM payments
WHERE payment_status = 'Paid'
GROUP BY payment_method
ORDER BY total_payment_amount DESC;

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage
FROM orders
GROUP BY order_status;

SELECT
    p.product_id,
    p.product_name,
    p.category
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

SELECT
    product_name,
    category,
    stock
FROM products
WHERE stock < 20
ORDER BY stock ASC;

SELECT
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM delivered_sales
GROUP BY customer_id, customer_name
HAVING COUNT(DISTINCT order_id) > 1;

SELECT
    category,
    SUM(total_amount) AS category_revenue,
    ROUND(
        SUM(total_amount) * 100.0 /
        (SELECT SUM(total_amount) FROM delivered_sales),
        2
    ) AS revenue_percentage
FROM delivered_sales
GROUP BY category
ORDER BY category_revenue DESC;

SELECT
    order_id,
    SUM(total_amount) AS order_value
FROM delivered_sales
GROUP BY order_id
ORDER BY order_value DESC
LIMIT 1;

SELECT
    customer_name,
    COUNT(DISTINCT order_id) AS purchase_frequency,
    SUM(total_amount) AS total_spending
FROM delivered_sales
GROUP BY customer_id, customer_name
ORDER BY purchase_frequency DESC, total_spending DESC;

USE retail_sales;

SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(ds.total_amount), 0) AS total_spending,
    CASE
        WHEN COALESCE(SUM(ds.total_amount), 0) > 50000 THEN 'VIP'
        WHEN COALESCE(SUM(ds.total_amount), 0) >= 10000 THEN 'Regular'
        ELSE 'Occasional'
    END AS customer_segment
FROM customers c
LEFT JOIN delivered_sales ds
    ON c.customer_id = ds.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;

SELECT
    customer_name,
    total_spending,
    RANK() OVER (
        ORDER BY total_spending DESC
    ) AS spending_rank
FROM customer_sales_summary;

WITH product_rank AS (
    SELECT
        category,
        product_name,
        SUM(quantity) AS total_quantity,
        RANK() OVER (
            PARTITION BY category
            ORDER BY SUM(quantity) DESC
        ) AS product_rank
    FROM delivered_sales
    GROUP BY category, product_name
)
SELECT *
FROM product_rank
WHERE product_rank = 1;

SELECT
    category,
    SUM(total_revenue) AS category_revenue,
    ROUND(
        SUM(total_revenue) * 100.0 /
        (SELECT SUM(total_amount) FROM delivered_sales),
        2
    ) AS revenue_percentage
FROM product_sales_summary
GROUP BY category
ORDER BY category_revenue DESC;

SELECT
    customer_id,
    customer_name,
    total_orders,
    total_spending
FROM customer_sales_summary
WHERE total_orders > 1
ORDER BY total_orders DESC;


