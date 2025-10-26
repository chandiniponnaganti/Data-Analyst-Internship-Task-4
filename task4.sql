-- Q1: Difference between WHERE and HAVING
SELECT customer_id, SUM(total_amount)
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 200;

-- Q2: Types of Joins
SELECT c.customer_name, o.order_id, o.total_amount
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id;

-- Q3: Average Revenue Per User
SELECT ROUND(SUM(total_amount) / COUNT(DISTINCT customer_id), 2) AS avg_revenue_per_user
FROM Orders;

-- Q4: Subquery Example
SELECT customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
    WHERE total_amount > 200
);

-- Q5: Optimization Example
CREATE INDEX idx_customer_id ON Orders(customer_id);
SELECT customer_id, SUM(total_amount)
FROM Orders
WHERE total_amount > 100
GROUP BY customer_id;

-- Q6: Create View
CREATE VIEW customer_sales AS
SELECT c.customer_name, SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

-- Q7: Handling NULL values
SELECT COALESCE(total_amount, 0) AS total_amount
FROM Orders;
