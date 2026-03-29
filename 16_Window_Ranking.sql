/* ============================================================================== 
   SQL Window Ranking Functions
------------------------------------------------------------------------------- 
   These functions allow you to rank and order rows within a result set 
   without the need for complex joins or subqueries. They enable you to assign 
   unique or non-unique rankings, group rows into buckets, and analyze data 
   distributions on ordered data.

   Table of Contents:
     1. ROW_NUMBER---Assign a unique value to each row ,doesnt handle ties
     2. RANK---------Assign a rank to each row by handling ties,leaves gaps in ranking
     3. DENSE_RANK--Assign a rank to each row by handling ties,doesnt leaves gaps in ranking
     4. NTILE
     5. CUME_DIST
================================================================================= 
*/

/* ============================================================ 
   SQL WINDOW RANKING | ROW_NUMBER, RANK, DENSE_RANK
============================================================ */

/* TASK 1:
   Rank Orders Based on Sales from Highest to Lowest
*/
SELECT
    order_id,
    product_id,
    sales,
    ROW_NUMBER() OVER (ORDER BY sales DESC) AS SalesRank_Row,
    RANK() OVER (ORDER BY sales DESC) AS SalesRank_Rank,
    DENSE_RANK() OVER (ORDER BY sales DESC) AS SalesRank_Dense
FROM orders;

/* TASK 2:
   Use Case | Top-N Analysis: Find the Highest Sale for Each Product
*/
SELECT *
FROM (
    SELECT
        order_id,
        product_id,
        sales,
        ROW_NUMBER() OVER (PARTITION BY product_id ORDER BY sales DESC) AS RankByProduct
    FROM orders
) AS TopProductSales
WHERE RankByProduct = 1;

/* TASK 3:
   Use Case | Bottom-N Analysis: Find the Lowest 2 Customers Based on Their Total Sales
*/
SELECT *
FROM (
    SELECT
        customer_id,
        SUM(sales) AS TotalSales,
        ROW_NUMBER() OVER (ORDER BY SUM(sales)) AS RankCustomers
    FROM orders
    GROUP BY customer_id
) AS BottomCustomerSales
WHERE RankCustomers <= 2;

/* TASK 4:
   Use Case | Assign Unique IDs to the Rows of the 'orders_archive'
*/
SELECT
    ROW_NUMBER() OVER (ORDER BY order_id, order_date) AS UniqueID,
    *
FROM orders_archive;

/* TASK 5:
   Use Case | Identify Duplicates:
   Identify Duplicate Rows in 'orders_archive' and return a clean result without any duplicates
*/
SELECT *
FROM (
    SELECT
        ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY creation_time DESC) AS rn,
        *
    FROM orders_archive
) AS UniqueOrdersArchive
WHERE rn = 1;

/* ============================================================ 
   SQL WINDOW RANKING | NTILE
============================================================ */

/* TASK 6:
   Divide Orders into Groups Based on Sales
*/
SELECT 
    order_id,
    sales,
    NTILE(1) OVER (ORDER BY sales) AS OneBucket,
    NTILE(2) OVER (ORDER BY sales) AS TwoBuckets,
    NTILE(3) OVER (ORDER BY sales) AS ThreeBuckets,
    NTILE(4) OVER (ORDER BY sales) AS FourBuckets,
    NTILE(2) OVER (PARTITION BY product_id ORDER BY sales) AS TwoBucketByProducts
FROM orders;

/* TASK 7:
   Segment all Orders into 3 Categories: High, Medium, and Low Sales.
*/
SELECT
    order_id,
    sales,
    Buckets,
    CASE 
        WHEN Buckets = 1 THEN 'High'
        WHEN Buckets = 2 THEN 'Medium'
        WHEN Buckets = 3 THEN 'Low'
    END AS SalesSegmentations
FROM (
    SELECT
        order_id,
        sales,
        NTILE(3) OVER (ORDER BY sales DESC) AS Buckets
    FROM orders
) AS SalesBuckets;

/* TASK 8:
   Divide Orders into Groups for Processing
*/
SELECT 
    NTILE(5) OVER (ORDER BY order_id) AS Buckets,
    *
FROM orders;

/* ============================================================ 
   SQL WINDOW RANKING | CUME_DIST
============================================================ */

/* TASK 9:
   Find Products that Fall Within the Highest 40% of the Prices
*/
SELECT 
    product,
    price,
    DistRank,
    CONCAT(DistRank * 100, '%') AS DistRankPerc
FROM (
    SELECT
        product,
        price,
        CUME_DIST() OVER (ORDER BY price DESC) AS DistRank
    FROM products
) AS PriceDistribution
WHERE DistRank <= 0.4;
