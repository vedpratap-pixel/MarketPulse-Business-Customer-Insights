USE business_sales_sql_project_dataset;

SHOW TABLES;
SELECT *FROM customers
LIMIT 10;

SELECT COUNT(*) AS total_orders
FROM orders;

# 1.How many orders has the business received?
Select COUNT(*) AS total_orders FROM orders;

# 2.How many customers are registered in the business?
SELECT COUNT(*) AS total_customers FROM customers;

# 3.Which 5 products are most popular among customers?
SELECT p.product_name,SUM(oi.quantity) AS total_sold
FROM products p 
JOIN order_items oi USING (product_id)
JOIN orders o USING (order_id)
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC
limit 5;

# 4.Which product category generates the highest revenue?
SELECT p.category,ROUND(SUM(oi.line_total), 2) AS total_sales
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY total_sales DESC
limit 5;

# 5.Who are the most valuable customers?
SELECT
    c.customer_name,
    c.city,
    ROUND(SUM(oi.line_total), 2) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spending DESC
LIMIT 10;

# 6.Which city contributes the most revenue?
SELECT
    c.city,
    ROUND(SUM(oi.line_total), 2) AS city_sales
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.city
ORDER BY city_sales DESC
limit 5;

# 7.Which payment method is most popular?
SELECT
    payment_method,
    COUNT(*) AS total_orders
FROM orders
GROUP BY payment_method
ORDER BY total_orders DESC;

# 8.How many orders are delivered, shipped, cancelled, or returned?
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;




