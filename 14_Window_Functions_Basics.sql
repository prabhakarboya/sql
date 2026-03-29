/* ============================================================================== 
   SQL Window Functions
------------------------------------------------------------------------------- 
   SQL window functions enable advanced calculations across sets of rows 
   related to the current row without resorting to complex subqueries or joins.
   This script demonstrates the fundamentals and key clauses of window functions,
   including the OVER, PARTITION, ORDER, and FRAME clauses, as well as common rules 
   and a GROUP BY use case.

   Table of Contents:
     1. SQL Window Basics
     2. SQL Window OVER Clause
     3. SQL Window PARTITION Clause
     4. SQL Window ORDER Clause
     5. SQL Window FRAME Clause
     6. SQL Window Rules
     7. SQL Window with GROUP BY
================================================================================= 
*/

/* ============================================================================== 
   SQL WINDOW FUNCTIONS | BASICS
=============================================================================== */

/* TASK 1: 
   Calculate the Total Sales Across All Orders 
*/
SELECT
    SUM(sales) AS Total_Sales
FROM orders;

/* TASK 2: 
   Calculate the Total Sales for Each Product 
*/
SELECT 
    product_id,
    SUM(sales) AS Total_Sales
FROM orders
GROUP BY product_id;

/* ============================================================================== 
   SQL WINDOW FUNCTIONS | OVER CLAUSE
=============================================================================== */

/* TASK 3: 
   Find the total sales across all orders,
   additionally providing details such as order_id and order_date 
*/
SELECT
    order_id,
    order_date,
    product_id,
    sales,
    SUM(sales) OVER () AS Total_Sales
FROM orders;

/* ============================================================================== 
   SQL WINDOW FUNCTIONS | PARTITION CLAUSE
=============================================================================== */

/* TASK 4: 
   Find the total sales across all orders and for each product,
   additionally providing details such as order_id and order_date 
*/
SELECT
    order_id,
    order_date,
    product_id,
    sales,
    SUM(sales) OVER () AS Total_Sales,
    SUM(sales) OVER (PARTITION BY product_id) AS Sales_By_Product
FROM orders;

/* TASK 5: 
   Find the total sales across all orders, for each product,
   and for each combination of product and order status,
   additionally providing details such as order_id and order_date 
*/
SELECT
    order_id,
    order_date,
    product_id,
    order_status,
    sales,
    SUM(sales) OVER () AS Total_Sales,
    SUM(sales) OVER (PARTITION BY product_id) AS Sales_By_Product,
    SUM(sales) OVER (PARTITION BY product_id, order_status) AS Sales_By_Product_Status
FROM orders;

/* ============================================================================== 
   SQL WINDOW FUNCTIONS | ORDER CLAUSE
=============================================================================== */

/* TASK 6: 
   Rank each order by sales from highest to lowest */
SELECT
    order_id,
    order_date,
    sales,
    RANK() OVER (ORDER BY sales DESC) AS Rank_Sales
FROM orders;

/* ============================================================================== 
   SQL WINDOW FUNCTIONS | FRAME CLAUSE
=============================================================================== */

/* TASK 7: 
   Calculate total sales by order status for current and next two orders 
*/
SELECT
    order_id,
    order_date,
    product_id,
    order_status,
    sales,
    SUM(sales) OVER (
        PARTITION BY order_status 
        ORDER BY order_date 
        ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING
    ) AS Total_Sales
FROM orders;

/* TASK 8: 
   Calculate total sales by order status for current and previous two orders 
*/
SELECT
    order_id,
    order_date,
    product_id,
    order_status,
    sales,
    SUM(sales) OVER (
        PARTITION BY order_status 
        ORDER BY order_date 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS Total_Sales
FROM orders;

/* TASK 9: 
   Calculate total sales by order status from previous two orders only 
*/
SELECT
    order_id,
    order_date,
    product_id,
    order_status,
    sales,
    SUM(sales) OVER (
        PARTITION BY order_status 
        ORDER BY order_date 
        ROWS 2 PRECEDING
    ) AS Total_Sales
FROM orders;

/* TASK 10: 
   Calculate cumulative total sales by order status up to the current order 
*/
SELECT
    order_id,
    order_date,
    product_id,
    order_status,
    sales,
    SUM(sales) OVER (
        PARTITION BY order_status 
        ORDER BY order_date 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS Total_Sales
FROM orders;

/* TASK 11: 
   Calculate cumulative total sales by order status from the start to the current row 
*/
SELECT
    order_id,
    order_date,
    product_id,
    order_status,
    sales,
    SUM(sales) OVER (
        PARTITION BY order_status 
        ORDER BY order_date 
        ROWS UNBOUNDED PRECEDING
    ) AS Total_Sales
FROM orders;

/* ============================================================================== 
   SQL WINDOW FUNCTIONS | RULES
=============================================================================== */

/* RULE 1: 
   Window functions can only be used in SELECT or ORDER BY clauses 
   (cannot use in WHERE directly, use derived tables instead)
*/
-- INVALID: window function in WHERE clause
-- SELECT *
-- FROM orders
-- WHERE SUM(sales) OVER (PARTITION BY order_status) > 100;

-- Correct approach:
SELECT *
FROM (
    SELECT *, SUM(sales) OVER (PARTITION BY order_status) AS Total_Sales
    FROM orders
) AS t
WHERE Total_Sales > 100;

/* RULE 2: 
   Window functions cannot be nested directly 
   (use subqueries if needed)
*/
-- INVALID: nested window functions
-- SELECT SUM(SUM(sales) OVER (PARTITION BY order_status)) OVER (PARTITION BY order_status) AS Total_Sales
-- FROM orders;

-- Correct approach using subquery:
SELECT SUM(Total_Sales) AS Grand_Sales
FROM (
    SELECT SUM(sales) OVER (PARTITION BY order_status) AS Total_Sales
    FROM orders
) AS t;

/* RULE 3: SQL executes window functions after where clause
/* ============================================================================== 
   SQL WINDOW FUNCTIONS | GROUP BY
=============================================================================== */
----->window functions can be used together with GROUP BY in the same query ,only if the same columns are used
/* TASK 12: 
   Rank customers by their total sales 
*/
SELECT
    customer_id,
    SUM(sales) AS Total_Sales,
    RANK() OVER (ORDER BY SUM(sales) DESC) AS Rank_Customers
FROM orders
GROUP BY customer_id;


