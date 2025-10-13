/* ============================================================================== 
   SQL Subquery Functions
------------------------------------------------------------------------------- 
   This script demonstrates various subquery techniques in SQL.
   It covers result types, subqueries in the FROM clause, in SELECT, in JOIN clauses,
   with comparison operators, IN, ANY, correlated subqueries, and EXISTS.
   
   Table of Contents:
     1. SUBQUERY - RESULT TYPES
     2. SUBQUERY - FROM CLAUSE
     3. SUBQUERY - SELECT
     4. SUBQUERY - JOIN CLAUSE
     5. SUBQUERY - COMPARISON OPERATORS 
     6. SUBQUERY - IN OPERATOR
     7. SUBQUERY - ANY OPERATOR
     8. SUBQUERY - CORRELATED 
     9. SUBQUERY - EXISTS OPERATOR
=============================================================================== 
*/

/* ============================================================================== 
   SUBQUERY | RESULT TYPES
=============================================================================== */

/* Scalar Query */
SELECT
    AVG(sales)
FROM orders;

/* Row Query */
SELECT
    customer_id
FROM orders;

/* Table Query */
SELECT
    order_id,
    order_date
FROM orders;

/* ============================================================================== 
   SUBQUERY | FROM CLAUSE
=============================================================================== */

/* TASK 1:
   Find the products that have a price higher than the average price of all products.
*/
SELECT
    *
FROM (
    SELECT
        product_id,
        price,
        AVG(price) OVER () AS AvgPrice
    FROM products
) AS t
WHERE price > AvgPrice;

/* TASK 2:
   Rank Customers based on their total amount of sales.
*/
SELECT
    *,
    RANK() OVER (ORDER BY TotalSales DESC) AS CustomerRank
FROM (
    SELECT
        customer_id,
        SUM(sales) AS TotalSales
    FROM orders
    GROUP BY customer_id
) AS t;

/* ============================================================================== 
   SUBQUERY | SELECT
=============================================================================== */

/* TASK 3:
   Show the product IDs, product names, prices, and the total number of orders.
*/
SELECT
    product_id,
    product,
    price,
    (SELECT COUNT(*) FROM orders) AS TotalOrders
FROM products;

/* ============================================================================== 
   SUBQUERY | JOIN CLAUSE
=============================================================================== */

/* TASK 4:
   Show customer details along with their total sales.
*/
SELECT
    c.*,
    t.TotalSales
FROM customers AS c
LEFT JOIN ( 
    SELECT
        customer_id,
        SUM(sales) AS TotalSales
    FROM orders
    GROUP BY customer_id
) AS t
    ON c.customer_id = t.customer_id;

/* TASK 5:
   Show all customer details and the total orders of each customer.
*/
SELECT
    c.*,
    o.TotalOrders
FROM customers AS c
LEFT JOIN (
    SELECT
        customer_id,
        COUNT(*) AS TotalOrders
    FROM orders
    GROUP BY customer_id
) AS o
    ON c.customer_id = o.customer_id;

/* ============================================================================== 
   SUBQUERY | COMPARISON OPERATORS
=============================================================================== */

/* TASK 6:
   Find the products that have a price higher than the average price of all products.
*/
SELECT
    product_id,
    price,
    (SELECT AVG(price) FROM products) AS AvgPrice
FROM products
WHERE price > (SELECT AVG(price) FROM products);

/* ============================================================================== 
   SUBQUERY | IN OPERATOR
=============================================================================== */

/* TASK 7:
   Show the details of orders made by customers in Germany.
*/
SELECT
    *
FROM orders
WHERE customer_id IN (
    SELECT customer_id
    FROM customers
    WHERE country = 'Germany'
);

/* TASK 8:
   Show the details of orders made by customers not in Germany.
*/
SELECT
    *
FROM orders
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM customers
    WHERE country = 'Germany'
);

/* ============================================================================== 
   SUBQUERY | ANY OPERATOR
=============================================================================== */

/* TASK 9:
   Find female employees whose salaries are greater than the salaries of any male employees.
*/
SELECT
    employee_id, 
    first_name,
    salary
FROM employees
WHERE gender = 'F'
  AND salary > ANY (
      SELECT salary
      FROM employees
      WHERE gender = 'M'
  );

/* ============================================================================== 
   CORRELATED SUBQUERY
=============================================================================== */

/* TASK 10:
   Show all customer details and the total orders for each customer using a correlated subquery.
*/
SELECT
    *,
    (SELECT COUNT(*)
     FROM orders o
     WHERE o.customer_id = c.customer_id) AS TotalSales
FROM customers AS c;

/* ============================================================================== 
   SUBQUERY | EXISTS OPERATOR
=============================================================================== */

/* TASK 11:
   Show the details of orders made by customers in Germany.
*/
SELECT
    *
FROM orders AS o
WHERE EXISTS (
    SELECT 1
    FROM customers AS c
    WHERE country = 'Germany'
      AND o.customer_id = c.customer_id
);

/* TASK 12:
   Show the details of orders made by customers not in Germany.
*/
SELECT
    *
FROM orders AS o
WHERE NOT EXISTS (
    SELECT 1
    FROM customers AS c
    WHERE country = 'Germany'
      AND o.customer_id = c.customer_id
);
