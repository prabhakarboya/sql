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

---------------------------------------------------------PRACTICE PROBLEMS------------------------------------------------

/* ============================================================
   Question 1:
   Show each order along with the total number of orders
   in the entire table.
============================================================ */

SELECT
    order_id,
    COUNT(*) OVER () AS total_orders
FROM orders;



/* ============================================================
   Question 2:
   Show order_id and customer_id along with the
   total number of orders placed by each customer.
============================================================ */

SELECT
    order_id,
    customer_id,
    COUNT(*) OVER (
        PARTITION BY customer_id
    ) AS orders_per_customer
FROM orders;



/* ============================================================
   Question 3:
   Show each customer along with the number of
   customers from the same country.
============================================================ */

SELECT
    customer_id,
    country,
    COUNT(*) OVER (
        PARTITION BY country
    ) AS customers_per_country
FROM customers;



/* ============================================================
   Question 4:
   Detect duplicate customer_id rows
   using a window function.
============================================================ */

SELECT *
FROM (
    SELECT
        customer_id,
        COUNT(*) OVER (
            PARTITION BY customer_id
        ) AS duplicate_count
    FROM customers
) t
WHERE duplicate_count > 1;



/* ============================================================
   Question 5:
   Show customer_id and score along with
   total number of non-null scores.
============================================================ */

SELECT
    customer_id,
    score,
    COUNT(score) OVER () AS non_null_scores
FROM customers;



/* ============================================================
   Question 6:
   Show each order along with
   the total sales across all orders.
============================================================ */

SELECT
    order_id,
    sales,
    SUM(sales) OVER () AS total_sales
FROM orders;



/* ============================================================
   Question 7:
   Show customer sales along with
   total sales made by each customer.
============================================================ */

SELECT
    customer_id,
    sales,
    SUM(sales) OVER (
        PARTITION BY customer_id
    ) AS customer_total_sales
FROM orders;



/* ============================================================
   Question 8:
   Show product sales along with
   total sales and percentage contribution
   of each sale.
============================================================ */

SELECT
    product_id,
    sales,
    SUM(sales) OVER () AS total_sales,
    sales /
    SUM(sales) OVER () AS percentage_contribution
FROM orders;



/* ============================================================
   Question 9:
   Calculate cumulative total sales
   ordered by order_date.
============================================================ */

SELECT
    order_date,
    sales,
    SUM(sales) OVER (
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_sales
FROM orders;



/* ============================================================
   Question 10:
   Show employee salary along with
   total salary within each department.
============================================================ */

SELECT
    emp_id,
    department,
    salary,
    SUM(salary) OVER (
        PARTITION BY department
    ) AS department_total_salary
FROM employees;



/* ============================================================
   Question 11:
   Show product sales along with
   average sales per product.
============================================================ */

SELECT
    product_id,
    sales,
    AVG(sales) OVER (
        PARTITION BY product_id
    ) AS product_avg
FROM orders;



/* ============================================================
   Question 12:
   Find orders where sales are greater
   than average sales.
============================================================ */

SELECT *
FROM (
    SELECT
        order_id,
        sales,
        AVG(sales) OVER () AS avg_sales
    FROM orders
) t
WHERE sales > avg_sales;



/* ============================================================
   Question 13:
   Show employee salary along with
   department average salary.
============================================================ */

SELECT
    emp_id,
    salary,
    AVG(salary) OVER (
        PARTITION BY department
    ) AS dept_avg_salary
FROM employees;



/* ============================================================
   Question 14:
   Replace NULL scores with 0 and
   calculate average score.
============================================================ */

SELECT
    score,
    AVG(
        COALESCE(score,0)
    ) OVER () AS avg_score
FROM customers;



/* ============================================================
   Question 15:
   Find employees with the highest salary.
============================================================ */

SELECT *
FROM (
    SELECT
        emp_id,
        department,
        salary,
        MAX(salary) OVER () AS max_salary
    FROM employees
) t
WHERE salary = max_salary;



/* ============================================================
   Question 16:
   Show product sales along with
   minimum sales per product.
============================================================ */

SELECT
    product_id,
    sales,
    MIN(sales) OVER (
        PARTITION BY product_id
    ) AS min_sales
FROM orders;



/* ============================================================
   Question 17:
   Show difference between employee salary
   and highest salary.
============================================================ */

SELECT
    emp_id,
    salary,
    MAX(salary) OVER () - salary
        AS diff_from_max
FROM employees;



/* ============================================================
   Question 18:
   Find employees with lowest salary
   in each department.
============================================================ */

SELECT *
FROM (
    SELECT
        emp_id,
        department,
        salary,
        MIN(salary) OVER (
            PARTITION BY department
        ) AS dept_min
    FROM employees
) t
WHERE salary = dept_min;



/* ============================================================
   Question 19:
   Calculate running total of sales
   ordered by date.
============================================================ */

SELECT
    order_date,
    sales,
    SUM(sales) OVER (
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM orders;



/* ============================================================
   Question 20:
   Calculate running sales per product.
============================================================ */

SELECT
    product_id,
    order_date,
    sales,
    SUM(sales) OVER (
        PARTITION BY product_id
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_product_sales
FROM orders;



/* ============================================================
   Question 21:
   Calculate running spending per customer.
============================================================ */

SELECT
    customer_id,
    order_date,
    sales,
    SUM(sales) OVER (
        PARTITION BY customer_id
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_spending
FROM orders;



/* ============================================================
   Question 22:
   Calculate moving average of last 3 orders.
============================================================ */

SELECT
    order_id,
    sales,
    AVG(sales) OVER (
        ORDER BY order_id
        ROWS BETWEEN 2 PRECEDING
        AND CURRENT ROW
    ) AS moving_avg_3
FROM orders;



/* ============================================================
   Question 23:
   Calculate 7-day moving average of sales.
============================================================ */

SELECT
    order_date,
    sales,
    AVG(sales) OVER (
        ORDER BY order_date
        ROWS BETWEEN 6 PRECEDING
        AND CURRENT ROW
    ) AS moving_avg_7
FROM orders;



/* ============================================================
   Question 24:
   Calculate rolling sales including
   next 2 orders.
============================================================ */

SELECT
    order_id,
    sales,
    SUM(sales) OVER (
        ORDER BY order_id
        ROWS BETWEEN CURRENT ROW
        AND 2 FOLLOWING
    ) AS next_2_sales
FROM orders;



/* ============================================================
   Question 25:
   Calculate rolling sales including
   previous 2 orders.
============================================================ */

SELECT
    order_id,
    sales,
    SUM(sales) OVER (
        ORDER BY order_id
        ROWS BETWEEN 2 PRECEDING
        AND CURRENT ROW
    ) AS prev_2_sales
FROM orders;



/* ============================================================
   Question 26:
   Rank products based on total sales.
============================================================ */

SELECT
    product_id,
    SUM(sales) AS total_sales,
    RANK() OVER (
        ORDER BY SUM(sales) DESC
    ) AS product_rank
FROM orders
GROUP BY product_id;



/* ============================================================
   Question 27:
   Calculate percentage contribution
   of each customer's sales.
============================================================ */

SELECT
    customer_id,
    SUM(sales) AS customer_sales,
    SUM(sales) /
    SUM(SUM(sales)) OVER ()
        AS percentage
FROM orders
GROUP BY customer_id;



/* ============================================================
   Question 28:
   Find first purchase of each customer.
============================================================ */

SELECT *
FROM (
    SELECT
        customer_id,
        order_id,
        order_date,
        MIN(order_date) OVER (
            PARTITION BY customer_id
        ) AS first_order
    FROM orders
) t
WHERE order_date = first_order;



/* ============================================================
   Question 29:
   Find customers spending above
   average spending.
============================================================ */

SELECT *
FROM (
    SELECT
        customer_id,
        SUM(sales) AS total_sales,
        AVG(SUM(sales)) OVER () AS avg_sales
    FROM orders
    GROUP BY customer_id
) t
WHERE total_sales > avg_sales;



/* ============================================================
   Question 30:
   Find orders where sales are above
   running average.
============================================================ */

SELECT *
FROM (
    SELECT
        order_date,
        sales,
        AVG(sales) OVER (
            ORDER BY order_date
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS running_avg
    FROM orders
) t
WHERE sales > running_avg;



/* ============================================================
   Question 31:
   Find day with highest total sales.
============================================================ */

SELECT *
FROM (
    SELECT
        order_date,
        SUM(sales) AS daily_sales,
        MAX(SUM(sales)) OVER () AS max_sales
    FROM orders
    GROUP BY order_date
) t
WHERE daily_sales = max_sales;



/* ============================================================
   Question 32:
   Detect days where sales decreased
   compared to previous day.
============================================================ */

SELECT
    order_date,
    sales,
    LAG(sales) OVER (
        ORDER BY order_date
    ) AS prev_sales
FROM orders
WHERE sales <
      LAG(sales) OVER (
          ORDER BY order_date
      );



/* ============================================================
   Question 33:
   Find orders where customer spending
   increased compared to previous order.
============================================================ */

SELECT *
FROM (
    SELECT
        customer_id,
        order_date,
        sales,
        LAG(sales) OVER (
            PARTITION BY customer_id
            ORDER BY order_date
        ) AS prev_sales
    FROM orders
) t
WHERE sales > prev_sales;



/* ============================================================
   Question 34:
   Find top 10 percent highest sales orders.
============================================================ */

SELECT *
FROM (
    SELECT
        order_id,
        sales,
        NTILE(10) OVER (
            ORDER BY sales DESC
        ) AS bucket
    FROM orders
) t
WHERE bucket = 1;



/* ============================================================
   Question 35:
   Calculate growth between consecutive sales.
============================================================ */

SELECT
    order_date,
    sales,
    sales -
    LAG(sales) OVER (
        ORDER BY order_date
    ) AS growth
FROM orders;
