BEGIN;
CREATE SCHEMA demo;
CREATE TABLE demo.orders (id int primary key, product text, qty int, status text);
INSERT INTO demo.orders VALUES (101,'键盘',2,'已发货'),(102,'鼠标',5,'待发货'),(103,'支架',4,'已发货'),(104,'键盘',1,'待发货'),(105,'鼠标',3,'已发货'),(106,'支架',1,'待发货');
SELECT product, SUM(qty) AS total
FROM demo.orders
WHERE status = '已发货'
GROUP BY product
ORDER BY total DESC;
SELECT COUNT(*) AS orders,
       SUM(qty) AS shipped
FROM demo.orders
WHERE status = '已发货';
ROLLBACK;
