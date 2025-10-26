CREATE TABLE Customers_4 (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE Orders_4 (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Products_4 (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    country VARCHAR(50)
);

INSERT INTO Customers_4 VALUES
(1, 'Alice', 'India'),
(2, 'Bob', 'USA'),
(3, 'Charlie', 'UK');

INSERT INTO Orders_4 VALUES
(101, 1, '2024-07-10', 500.00),
(102, 2, '2024-07-12', 150.00),
(103, 1, '2024-07-15', 250.00),
(104, 3, '2024-07-18', 100.00);
SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders_4
GROUP BY customer_id
HAVING SUM(total_amount) > 200;

SELECT c.customer_name, o.order_id, o.total_amount
FROM Customers_4 c
INNER JOIN Orders_4 o ON c.customer_id = o.customer_id;

SELECT c.customer_name, o.order_id, o.total_amount
FROM Customers_4 c
LEFT JOIN Orders_4 o ON c.customer_id = o.customer_id;

SELECT c.customer_name, o.order_id, o.total_amount
FROM Customers_4 c
RIGHT JOIN Orders_4 o ON c.customer_id = o.customer_id;


SELECT 
    ROUND(SUM(total_amount) / COUNT(DISTINCT customer_id), 2) AS avg_revenue_per_user
FROM Orders_4;


SELECT customer_name
FROM Customers_4
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders_4
    WHERE total_amount > 200
);


CREATE INDEX idx_customer_id ON Orders(customer_id);

SELECT customer_id, SUM(total_amount)
FROM Orders_4
WHERE total_amount > 100
GROUP BY customer_id;

CREATE VIEW customer_sales_4 AS
SELECT c.customer_name, SUM(o.total_amount) AS total_spent
FROM Customers_4 c
JOIN Orders_4 o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;


SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders_4
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 3;


