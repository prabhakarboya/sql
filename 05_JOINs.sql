/* ============================================================================== 
   SQL Joins - MySQL Version
------------------------------------------------------------------------------- 
   This document provides an overview of SQL joins, which allow combining data
   from multiple tables to retrieve meaningful insights.

   Table of Contents:
     1. Basic Joins
        - INNER JOIN
        - LEFT JOIN
        - RIGHT JOIN
        - FULL JOIN (Simulated in MySQL)
     2. Advanced Joins
        - LEFT ANTI JOIN
        - RIGHT ANTI JOIN
        - ALTERNATIVE INNER JOIN
        - FULL ANTI JOIN
        - CROSS JOIN
     3. Multiple Table Joins (4 Tables)
=================================================================================
*/

/* ============================================================================== 
   BASIC JOINS 
=============================================================================== */

-- No Join
/* Retrieve all data from customers and orders as separate results */
SELECT * FROM customers;
SELECT * FROM orders;

-- INNER JOIN
/* Get all customers along with their orders, 
   but only for customers who have placed an order */
SELECT
    c.id,
    c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
INNER JOIN orders AS o
ON c.id = o.customer_id;

-- LEFT JOIN---Return all rows from left and only matching from right
/* Get all customers along with their orders, 
   including those without orders */
SELECT
    c.id,
    c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id;

-- RIGHT JOINReturn all rows from rightt and only matching from left
/* Get all customers along with their orders, 
   including orders without matching customers */
SELECT
    c.id,
    c.first_name,
    o.order_id,
    o.customer_id,
    o.sales
FROM customers AS c 
RIGHT JOIN orders AS o 
ON c.id = o.customer_id;

-- Alternative to RIGHT JOIN using LEFT JOIN
SELECT
    c.id,
    c.first_name,
    o.order_id,
    o.sales
FROM orders AS o 
LEFT JOIN customers AS c
ON c.id = o.customer_id;

-- FULL JOIN==Not present in mysql (Simulated in MySQL using UNION)
/* Get all customers and all orders, even if there’s no match */
SELECT
    c.id,
    c.first_name,
    o.order_id,
    o.customer_id,
    o.sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
UNION
SELECT
    c.id,
    c.first_name,
    o.order_id,
    o.customer_id,
    o.sales
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id;

/* ============================================================================== 
   ADVANCED JOINS
=============================================================================== */

-- LEFT ANTI JOIN--returns rows from left that has no match in right
/* Get all customers who haven't placed any order */
SELECT *
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL;

-- RIGHT ANTI JOIN
/* Get all orders without matching customers */
SELECT *
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;

-- Alternative to RIGHT ANTI JOIN using LEFT JOIN
SELECT *
FROM orders AS o 
LEFT JOIN customers AS c
ON c.id = o.customer_id
WHERE c.id IS NULL;

-- Alternative to INNER JOIN using LEFT JOIN
/* Get all customers along with their orders, 
   but only for customers who have placed an order */
SELECT *
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NOT NULL;

-- FULL ANTI JOIN (Simulated using UNION)
/* Find customers without orders and orders without customers */
SELECT *
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL
UNION
SELECT *
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;

-- CROSS JOIN--combines every row from left with every row from right(cartesian join)
/* Generate all possible combinations of customers and orders */
SELECT *
FROM customers
CROSS JOIN orders;

/* ============================================================================== 
   MULTIPLE TABLE JOINS (4 Tables)
=============================================================================== */

/* Task: Using SalesDB, Retrieve a list of all orders, along with the related customer, product, 
   and employee details. For each order, display:
   - Order ID
   - Customer's name
   - Product name
   - Sales amount
   - Product price
   - Salesperson's name */

USE SalesDB;

SELECT 
    o.OrderID,
    o.Sales,
    c.FirstName AS CustomerFirstName,
    c.LastName AS CustomerLastName,
    p.Product AS ProductName,
    p.Price,
    e.FirstName AS EmployeeFirstName,
    e.LastName AS EmployeeLastName
FROM Orders AS o
LEFT JOIN Customers AS c
ON o.CustomerID = c.CustomerID
LEFT JOIN Products AS p
ON o.ProductID = p.ProductID
LEFT JOIN Employees AS e
ON o.SalesPersonID = e.EmployeeID;


----------------------------------------------------------PRACTICE-------------------------------------------------------------------------------------

---

# 🟢 SQL JOIN PRACTICE — COMPLETE SOLUTIONS

---

# 🟢 PART 1 — BASIC JOIN PRACTICE

Tables used:

```sql
customers(id, first_name, city)

orders(order_id, customer_id, sales)
```

---

## 🔹 Q1 — INNER JOIN

### Display customer name and their order details (only customers who placed orders)

```sql
SELECT 
    c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
INNER JOIN orders AS o
ON c.id = o.customer_id;
```

---

## 🔹 Q2 — LEFT JOIN

### Display all customers and their orders (including customers without orders)

```sql
SELECT 
    c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id;
```

---

## 🔹 Q3 — RIGHT JOIN

### Display all orders and customer details (including unmatched orders)

```sql
SELECT 
    o.order_id,
    o.sales,
    c.first_name
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id;
```

---

## 🔹 Q4 — FULL JOIN (MySQL Simulation)

### Display all customers and all orders

```sql
SELECT 
    c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id

UNION

SELECT 
    c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id;
```

---

## 🔹 Q5 — CROSS JOIN

### Display all possible combinations between customers and orders

```sql
SELECT *
FROM customers
CROSS JOIN orders;
```

---

# 🟡 PART 2 — INTERMEDIATE JOIN PRACTICE

---

## 🔹 Q6 — LEFT ANTI JOIN

### Find customers who never placed any order

```sql
SELECT 
    c.*
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL;
```

---

## 🔹 Q7 — RIGHT ANTI JOIN

### Find orders without valid customers

```sql
SELECT 
    o.*
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;
```

---

## 🔹 Q8 — FULL ANTI JOIN

### Find customers without orders and orders without customers

```sql
SELECT 
    c.*
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL

UNION

SELECT 
    o.*
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;
```

---

## 🔹 Q9 — INNER JOIN Using LEFT JOIN

### Show customers who placed orders using LEFT JOIN

```sql
SELECT 
    c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NOT NULL;
```

---

## 🔹 Q10 — Alternative RIGHT JOIN

### Implement RIGHT JOIN using LEFT JOIN

```sql
SELECT 
    o.order_id,
    o.sales,
    c.first_name
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id;
```

---

# 🟠 PART 3 — AGGREGATION + JOIN

---

## 🔹 Q11 — Count Orders per Customer

### Show customer name and number of orders

```sql
SELECT 
    c.first_name,
    COUNT(o.order_id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
GROUP BY c.first_name;
```

---

## 🔹 Q12 — Total Sales per Customer

```sql
SELECT 
    c.first_name,
    SUM(o.sales) AS total_sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
GROUP BY c.first_name;
```

---

## 🔹 Q13 — Customers with No Orders

### Show customers without orders and their city

```sql
SELECT 
    c.first_name,
    c.city
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL;
```

---

## 🔹 Q14 — Highest Spending Customer

```sql
SELECT 
    c.first_name,
    SUM(o.sales) AS total_sales
FROM customers AS c
JOIN orders AS o
ON c.id = o.customer_id
GROUP BY c.first_name
ORDER BY total_sales DESC
LIMIT 1;
```

---

## 🔹 Q15 — Average Sales per Customer

```sql
SELECT 
    c.first_name,
    AVG(o.sales) AS avg_sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
GROUP BY c.first_name;
```

---

# 🔵 PART 4 — MULTIPLE TABLE JOINS

Tables:

```sql
customers(CustomerID, FirstName, LastName)

orders(OrderID, CustomerID, ProductID, SalesPersonID, Sales)

products(ProductID, Product, Price)

employees(EmployeeID, FirstName, LastName)
```

---

## 🔹 Q16 — Basic 4-Table Join

```sql
SELECT 
    o.OrderID,
    c.FirstName,
    p.Product,
    o.Sales,
    e.FirstName AS EmployeeName
FROM orders AS o
LEFT JOIN customers AS c
ON o.CustomerID = c.CustomerID
LEFT JOIN products AS p
ON o.ProductID = p.ProductID
LEFT JOIN employees AS e
ON o.SalesPersonID = e.EmployeeID;
```

---

## 🔹 Q17 — Orders with Product Price

```sql
SELECT 
    o.OrderID,
    p.Product,
    p.Price,
    o.Sales
FROM orders AS o
LEFT JOIN products AS p
ON o.ProductID = p.ProductID;
```

---

## 🔹 Q18 — Customer Order History

```sql
SELECT 
    c.FirstName,
    p.Product,
    o.Sales
FROM orders AS o
LEFT JOIN customers AS c
ON o.CustomerID = c.CustomerID
LEFT JOIN products AS p
ON o.ProductID = p.ProductID;
```

---

## 🔹 Q19 — Employee Sales Report

```sql
SELECT 
    e.FirstName,
    SUM(o.Sales) AS total_sales
FROM employees AS e
LEFT JOIN orders AS o
ON e.EmployeeID = o.SalesPersonID
GROUP BY e.FirstName;
```

---

## 🔹 Q20 — Most Sold Product

```sql
SELECT 
    p.Product,
    SUM(o.Sales) AS total_sales
FROM products AS p
JOIN orders AS o
ON p.ProductID = o.ProductID
GROUP BY p.Product
ORDER BY total_sales DESC
LIMIT 1;
```

---

# 🔴 PART 5 — INTERVIEW LEVEL

---

## 🔹 Q21 — Customers with Multiple Orders

```sql
SELECT 
    c.first_name,
    COUNT(o.order_id) AS order_count
FROM customers AS c
JOIN orders AS o
ON c.id = o.customer_id
GROUP BY c.first_name
HAVING COUNT(o.order_id) > 1;
```

---

## 🔹 Q22 — Customers Who Bought Expensive Products

```sql
SELECT 
    c.FirstName,
    p.Product,
    p.Price
FROM orders AS o
JOIN customers AS c
ON o.CustomerID = c.CustomerID
JOIN products AS p
ON o.ProductID = p.ProductID
WHERE p.Price > 1000;
```

---

## 🔹 Q23 — Orders Above Average Sales

```sql
SELECT *
FROM orders
WHERE Sales > (
    SELECT AVG(Sales)
    FROM orders
);
```

---

## 🔹 Q24 — Top Selling Employee

```sql
SELECT 
    e.FirstName,
    SUM(o.Sales) AS total_sales
FROM employees AS e
JOIN orders AS o
ON e.EmployeeID = o.SalesPersonID
GROUP BY e.FirstName
ORDER BY total_sales DESC
LIMIT 1;
```

---

## 🔹 Q25 — Products Never Ordered

```sql
SELECT 
    p.Product
FROM products AS p
LEFT JOIN orders AS o
ON p.ProductID = o.ProductID
WHERE o.ProductID IS NULL;
```

---

# 🟣 PART 6 — HARD PRACTICE

---

## 🔹 Q26 — Customers Who Bought All Products

```sql
SELECT 
    c.CustomerID
FROM customers AS c
JOIN orders AS o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID
HAVING COUNT(DISTINCT o.ProductID) = (
    SELECT COUNT(*)
    FROM products
);
```

---

## 🔹 Q27 — Second Highest Sales Order

```sql
SELECT DISTINCT Sales
FROM orders
ORDER BY Sales DESC
LIMIT 1 OFFSET 1;
```

---

## 🔹 Q28 — Monthly Sales Report

(Assume `OrderDate` column exists)

```sql
SELECT 
    MONTH(OrderDate) AS month,
    SUM(Sales) AS total_sales
FROM orders
GROUP BY MONTH(OrderDate);
```

---

## 🔹 Q29 — Customers with Same City (Self Join)

```sql
SELECT 
    c1.first_name,
    c2.first_name,
    c1.city
FROM customers c1
JOIN customers c2
ON c1.city = c2.city
AND c1.id <> c2.id;
```

---

## 🔹 Q30 — Employee Manager Self Join

(Assume `ManagerID` column exists)

```sql
SELECT 
    e.FirstName AS Employee,
    m.FirstName AS Manager
FROM employees e
LEFT JOIN employees m
ON e.ManagerID = m.EmployeeID;
```

---
