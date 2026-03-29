/* ============================================================================== 
   SQL Window Value Functions
------------------------------------------------------------------------------- 
   These functions let you reference and compare values from other rows 
   in a result set without complex joins or subqueries, enabling advanced 
   analysis on ordered data.

   Table of Contents:
     1. LEAD
     2. LAG
     3. FIRST_VALUE
     4. LAST_VALUE
================================================================================= 
*/

/* ============================================================ 
   SQL WINDOW VALUE | LEAD, LAG
============================================================ */

/* TASK 1:
   Analyze the Month-over-Month Performance by Finding the Percentage Change in Sales
   Between the Current and Previous Months
*/
SELECT
    *,
    CurrentMonthSales - PreviousMonthSales AS MoM_Change,
    ROUND(
        (CurrentMonthSales - PreviousMonthSales) / PreviousMonthSales * 100, 1
    ) AS MoM_Perc
FROM (
    SELECT
        MONTH(order_date) AS OrderMonth,
        SUM(sales) AS CurrentMonthSales,
        LAG(SUM(sales)) OVER (ORDER BY MONTH(order_date)) AS PreviousMonthSales
    FROM orders
    GROUP BY MONTH(order_date)
) AS MonthlySales;

/* TASK 2:
   Customer Loyalty Analysis - Rank Customers Based on the Average Days Between Their Orders
*/
SELECT
    customer_id,
    AVG(DaysUntilNextOrder) AS AvgDays,
    RANK() OVER (ORDER BY COALESCE(AVG(DaysUntilNextOrder), 999999)) AS RankAvg
FROM (
    SELECT
        order_id,
        customer_id,
        order_date AS CurrentOrder,
        LEAD(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS NextOrder,
        DATEDIFF(
            LEAD(order_date) OVER (PARTITION BY customer_id ORDER BY order_date),
            order_date
        ) AS DaysUntilNextOrder
    FROM orders
) AS CustomerOrdersWithNext
GROUP BY customer_id;

/* ============================================================ 
   SQL WINDOW VALUE | FIRST & LAST VALUE
============================================================ */
---Default unbounded preceeding and curr row
/* TASK 3:
   Find the Lowest and Highest Sales for Each Product,
   and determine the difference between the current Sales and the lowest Sales for each Product.
*/
SELECT
    order_id,
    product_id,
    sales,
    FIRST_VALUE(sales) OVER (PARTITION BY product_id ORDER BY sales) AS LowestSales,
    LAST_VALUE(sales) OVER (
        PARTITION BY product_id 
        ORDER BY sales 
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
    ) AS HighestSales,
    sales - FIRST_VALUE(sales) OVER (PARTITION BY product_id ORDER BY sales) AS SalesDifference
FROM orders;
