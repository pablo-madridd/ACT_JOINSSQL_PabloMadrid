USE w3schools;

SELECT * FROM customers;
SELECT * FROM employees;
SELECT * FROM orders;

-- 1.
SELECT c.customer_name, o.order_date
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

-- 2. 
SELECT c.customer_name, o.order_id, o.order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 3.
SELECT o.order_id, o.order_date, c.customer_name
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id;

-- 4. 
SELECT c.customer_name, COUNT(o.order_id) AS total
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

-- 5. 
SELECT c.customer_name, COUNT(o.order_id) AS total
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 5;

-- 6.
SELECT c.customer_name, COUNT(o.order_id) AS enviados
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = "Shipped"
GROUP BY c.customer_name;

-- 7. 
SELECT c.customer_name, COUNT(o.order_id) AS pendientes
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = "Pending"
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 3;

-- 8. 
SELECT DISTINCT c.customer_name FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE YEAR(o.order_date) = 2024;

-- 9. 
SELECT o.order_id, o.order_date, c.customer_name, c.country 
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.country IN ("Spain", "Mexico");

-- 10. 
SELECT customer_name FROM customers
WHERE customer_name LIKE "J%";

-- 11. 
SELECT * FROM orders
WHERE order_date BETWEEN "2024-02-01" AND "2024-04-30";

-- 12. 
SELECT * FROM orders
WHERE status IN ("Pending", "Cancelled");

-- 13. 
SELECT o.order_id, o.order_date, c.customer_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.country = "Spain" AND o.status = "Shipped";

-- 14. 
SELECT c.customer_name, o.order_id, o.order_date
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id AND YEAR(o.order_date) = 2024;

-- 15. 
SELECT c.customer_name, COUNT(o.order_id) AS total
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 3;

-- 16. 
SELECT c.customer_name, COUNT(o.order_id) AS enviados
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = "Shipped"
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 5;

-- 17. 
SELECT c.customer_name, o.status, COUNT(o.order_id) AS total
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name, o.status;

-- 18. 
SELECT c.customer_name,
       CASE o.status
           WHEN "Shipped" THEN "enviado"
           WHEN "Pending" THEN "pendiente"
           WHEN "Cancelled" THEN "cancelado"
           ELSE "desconocido"
       END AS mensaje
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

