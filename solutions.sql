-- ----------------------------
-- Case Study 1: Danny's Diner
-- ----------------------------

SET search_path TO dannys_diner;

-- 1. What is the total amount each customer spent at the restaurant?

SELECT s.customer_id, SUM(m.price) AS total_spent
FROM sales s
JOIN menu m ON s.product_id = m.product_id
GROUP BY s.customer_id
ORDER BY s.customer_id;

-- 2. How many days has each customer visited the restaurant?
SELECT customer_id, COUNT(order_date) AS number_of_visits
FROM sales
GROUP BY customer_id
ORDER BY customer_id;

