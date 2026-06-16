DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
                           id INT PRIMARY KEY AUTO_INCREMENT,
                           first_name VARCHAR(50),
                           last_name VARCHAR(50)
);

CREATE TABLE orders (
                        id INT PRIMARY KEY,
                        customer_id INT NULL,
                        order_date DATE,
                        total_amount DECIMAL(10, 2),
                        FOREIGN KEY (customer_id) REFERENCES customers(id)
);

INSERT INTO customers (id, first_name, last_name) VALUES
                                                      (1, 'John', 'Doe'),
                                                      (2, 'Jane', 'Smith'),
                                                      (3, 'Alice', 'Smith'),
                                                      (4, 'Bob', 'Brown');

INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
                                                                   (1, 1, '2023-01-01', 100.00),
                                                                   (2, 1, '2023-02-01', 150.00),
                                                                   (3, 2, '2023-01-01', 200.00),
                                                                   (4, 3, '2023-04-01', 250.00),
                                                                   (5, 3, '2023-04-01', 300.00),
                                                                   (6, NULL, '2023-04-01', 100.00);
SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id;

SELECT customer_id, order_date, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id;

SELECT customer_id, order_date, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id, order_date;

SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
WHERE total_amount > 200
GROUP BY customer_id;

SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > 200;

SELECT orders.id, customers.first_name, customers.last_name, orders.order_date, orders.total_amount
FROM orders
         INNER JOIN customers ON orders.customer_id = customers.id;

SELECT orders.id, customers.first_name, customers.last_name, orders.order_date, orders.total_amount
FROM orders
         LEFT JOIN customers ON orders.customer_id = customers.id;

SELECT * FROM customers;
SELECT * FROM orders;

-- Task 1: Join
SELECT orders.id, orders.order_date, orders.total_amount, customers.first_name, customers.last_name
FROM orders
         LEFT JOIN customers ON orders.customer_id = customers.id;

-- Task 2: GROUP BY
SELECT customers.id, customers.first_name, customers.last_name,
       COUNT(orders.id) AS total_orders,
       SUM(orders.total_amount) AS total_spent
FROM customers
         JOIN orders ON customers.id = orders.customer_id
GROUP BY customers.id, customers.first_name, customers.last_name;

-- Task 3: Where and Having
SELECT customers.id, customers.first_name, SUM(orders.total_amount) AS total_spent
FROM customers
         JOIN orders ON customers.id = orders.customer_id
WHERE orders.order_date >= '2023-01-01'
GROUP BY customers.id, customers.first_name
HAVING SUM(orders.total_amount) > 200;

-- Task 4: Subquery
SELECT customers.id, customers.first_name, SUM(orders.total_amount) AS total_spent
FROM customers
         JOIN orders ON customers.id = orders.customer_id
GROUP BY customers.id, customers.first_name
HAVING SUM(orders.total_amount) > (SELECT AVG(total_amount) FROM orders);