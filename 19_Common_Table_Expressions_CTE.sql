/* ============================================================================== 
   SQL Common Table Expressions (CTEs)
------------------------------------------------------------------------------- 
   This script demonstrates the use of Common Table Expressions (CTEs) in MySQL 8+.
   It includes examples of non-recursive CTEs for data aggregation and segmentation,
   as well as recursive CTEs for generating sequences and building hierarchical data.

   Table of Contents:
     1. NON-RECURSIVE CTE
     2. RECURSIVE CTE | GENERATE SEQUENCE
     3. RECURSIVE CTE | BUILD HIERARCHY
=============================================================================== */

/* ============================================================================== 
   NON-RECURSIVE CTE
=============================================================================== */

/* Step1: Find the total Sales Per Customer (Standalone CTE)
   Step2: Find the last order date for each customer (Standalone CTE)
   Step3: Rank Customers based on Total Sales Per Customer (Nested CTE)
   Step4: Segment customers based on their total sales (Nested CTE)
*/
WITH CTE_Total_Sales AS (
    SELECT
        customer_id,
        SUM(sales) AS TotalSales
    FROM orders
    GROUP BY customer_id
),
CTE_Last_Order AS (
    SELECT
        customer_id,
        MAX(order_date) AS Last_Order
    FROM orders
    GROUP BY customer_id
),
CTE_Customer_Rank AS (
    SELECT
        customer_id,
        TotalSales,
        RANK() OVER (ORDER BY TotalSales DESC) AS CustomerRank
    FROM CTE_Total_Sales
),
CTE_Customer_Segments AS (
    SELECT
        customer_id,
        TotalSales,
        CASE 
            WHEN TotalSales > 100 THEN 'High'
            WHEN TotalSales > 80  THEN 'Medium'
            ELSE 'Low'
        END AS CustomerSegments
    FROM CTE_Total_Sales
)
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    cts.TotalSales,
    clo.Last_Order,
    ccr.CustomerRank,
    ccs.CustomerSegments
FROM customers AS c
LEFT JOIN CTE_Total_Sales AS cts
    ON cts.customer_id = c.customer_id
LEFT JOIN CTE_Last_Order AS clo
    ON clo.customer_id = c.customer_id
LEFT JOIN CTE_Customer_Rank AS ccr
    ON ccr.customer_id = c.customer_id
LEFT JOIN CTE_Customer_Segments AS ccs
    ON ccs.customer_id = c.customer_id;

/* ============================================================================== 
   RECURSIVE CTE | GENERATE SEQUENCE
=============================================================================== */

/* TASK 2:
   Generate a sequence of numbers from 1 to 20.
*/
WITH RECURSIVE Series AS (
    SELECT 1 AS MyNumber
    UNION ALL
    SELECT MyNumber + 1
    FROM Series
    WHERE MyNumber < 20
)
SELECT *
FROM Series;

/* TASK 3:
   Generate a sequence of numbers from 1 to 1000.
*/
WITH RECURSIVE Series AS (
    SELECT 1 AS MyNumber
    UNION ALL
    SELECT MyNumber + 1
    FROM Series
    WHERE MyNumber < 1000
)
SELECT *
FROM Series;

/* ============================================================================== 
   RECURSIVE CTE | BUILD HIERARCHY
=============================================================================== */

/* TASK 4:
   Build the employee hierarchy by displaying each employee's level within the organization.
   - Anchor Query: Select employees with no manager.
   - Recursive Query: Select subordinates and increment the level.
*/
WITH RECURSIVE CTE_Emp_Hierarchy AS (
    SELECT
        employee_id,
        first_name,
        manager_id,
        1 AS Level
    FROM employees
    WHERE manager_id IS NULL
    UNION ALL
    SELECT
        e.employee_id,
        e.first_name,
        e.manager_id,
        ceh.Level + 1
    FROM employees AS e
    INNER JOIN CTE_Emp_Hierarchy AS ceh
        ON e.manager_id = ceh.employee_id
)
SELECT *
FROM CTE_Emp_Hierarchy;
