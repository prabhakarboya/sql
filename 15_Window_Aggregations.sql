/* ============================================================================== 
   SQL Window Aggregate Functions
------------------------------------------------------------------------------- 
   These functions allow you to perform aggregate calculations over a set 
   of rows without the need for complex subqueries. They enable you to compute 
   counts, sums, averages, minimums, and maximums while still retaining access 
   to individual row details.

   Table of Contents:
    1. COUNT
    2. SUM
    3. AVG
    4. MAX / MIN
    5. ROLLING SUM & AVERAGE Use Case===>sum/avg within a specified window
    6.Running Total--->sum/avg from starting row to current row(rows between unbounded preceeding and current row)
=============================================================================== 
*/

/* ============================================================ 
   SQL WINDOW AGGREGATION | COUNT
============================================================ */
/*
  ---count(*)---->count all the rows in the table regardless whether any value is null 
------count(column) --->count only non null values

/*
/* TASK 1:
   Find the Total Number of Orders and the Total Number of Orders for Each Customer
*/
SELECT
    order_id,
    order_date,
    customer_id,
    COUNT(*) OVER() AS TotalOrders,
    COUNT(*) OVER(PARTITION BY customer_id) AS OrdersByCustomers
FROM orders;

/* TASK 2:
   - Find the Total Number of Customers
   - Find the Total Number of Scores for Customers
   - Find the Total Number of Countries
*/
SELECT
    *,
    COUNT(*) OVER () AS TotalCustomersStar,
    COUNT(1) OVER () AS TotalCustomersOne,
    COUNT(score) OVER() AS TotalScores,
    COUNT(country) OVER() AS TotalCountries
FROM customers;

/* TASK 3:
   Check whether the table 'orders_archive' contains any duplicate rows
*/
SELECT 
    * 
FROM (
    SELECT 
        *,
        COUNT(*) OVER(PARTITION BY order_id) AS CheckDuplicates
    FROM orders_archive
) t
WHERE CheckDuplicates > 1;

/* ============================================================ 
   SQL WINDOW AGGREGATION | SUM
============================================================ */

/* TASK 4:
   - Find the Total Sales Across All Orders 
   - Find the Total Sales for Each Product
*/
SELECT
    order_id,
    order_date,
    sales,
    product_id,
    SUM(sales) OVER () AS TotalSales,
    SUM(sales) OVER (PARTITION BY product_id) AS SalesByProduct
FROM orders;

/* TASK 5:
   Find the Percentage Contribution of Each Product's Sales to the Total Sales
*/
SELECT
    order_id,
    product_id,
    sales,
    SUM(sales) OVER () AS TotalSales,
    ROUND(CAST(sales AS DECIMAL(10,2)) / SUM(sales) OVER () * 100, 2) AS PercentageOfTotal
FROM orders;

/* ============================================================ 
   SQL WINDOW AGGREGATION | AVG
============================================================ */

/* TASK 6:
   - Find the Average Sales Across All Orders 
   - Find the Average Sales for Each Product
*/
SELECT
    order_id,
    order_date,
    sales,
    product_id,
    AVG(sales) OVER () AS AvgSales,
    AVG(sales) OVER (PARTITION BY product_id) AS AvgSalesByProduct
FROM orders;

/* TASK 7:
   Find the Average Scores of Customers
*/
SELECT
    customer_id,
    last_name,
    score,
    COALESCE(score, 0) AS CustomerScore,
    AVG(score) OVER () AS AvgScore,
    AVG(COALESCE(score, 0)) OVER () AS AvgScoreWithoutNull
FROM customers;

/* TASK 8:
   Find all orders where Sales exceed the average Sales across all orders
*/
SELECT
    *
FROM (
    SELECT
        order_id,
        product_id,
        sales,
        AVG(sales) OVER () AS Avg_Sales
    FROM orders
) t 
WHERE sales > Avg_Sales;

/* ============================================================ 
   SQL WINDOW AGGREGATION | MAX / MIN
============================================================ */

/* TASK 9:
   Find the Highest and Lowest Sales across all orders
*/
SELECT 
    MIN(sales) AS MinSales, 
    MAX(sales) AS MaxSales 
FROM orders;

/* TASK 10:
   Find the Lowest Sales across all orders and by Product
*/
SELECT 
    order_id,
    product_id,
    order_date,
    sales,
    MIN(sales) OVER () AS LowestSales,
    MIN(sales) OVER (PARTITION BY product_id) AS LowestSalesByProduct
FROM orders;

/* TASK 11:
   Show the employees who have the highest salaries
*/
SELECT *
FROM (
    SELECT *,
           MAX(salary) OVER() AS HighestSalary
    FROM employees
) t
WHERE salary = HighestSalary;

/* TASK 12:
   Find the deviation of each Sale from the minimum and maximum Sales
*/
SELECT
    order_id,
    order_date,
    product_id,
    sales,
    MAX(sales) OVER () AS HighestSales,
    MIN(sales) OVER () AS LowestSales,
    sales - MIN(sales) OVER () AS DeviationFromMin,
    MAX(sales) OVER () - sales AS DeviationFromMax
FROM orders;

/* ============================================================ 
   Use Case | ROLLING SUM & AVERAGE
============================================================ */

/* TASK 13:
   Calculate the moving average of Sales for each Product over time
*/
SELECT
    order_id,
    product_id,
    order_date,
    sales,
    AVG(sales) OVER (PARTITION BY product_id) AS AvgByProduct,
    AVG(sales) OVER (PARTITION BY product_id ORDER BY order_date) AS MovingAvg
FROM orders;

/* TASK 14:
   Calculate the moving average of Sales for each Product over time,
   including only the next order
*/
SELECT
    order_id,
    product_id,
    order_date,
    sales,
    AVG(sales) OVER (PARTITION BY product_id ORDER BY order_date ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) AS RollingAvg
FROM orders;
