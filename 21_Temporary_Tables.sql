/* ============================================================================== 
   SQL Temporary Tables
------------------------------------------------------------------------------- 
   This script provides a generic example of data migration using a temporary
   table in MySQL 8+.
================================================================================= */

/* ============================================================================== 
   Step 1: Create Temporary Table (OrdersTemp)
============================================================================== */

DROP TEMPORARY TABLE IF EXISTS OrdersTemp;

CREATE TEMPORARY TABLE OrdersTemp AS
SELECT *
FROM Orders;

/* ============================================================================== 
   Step 2: Clean Data in Temporary Table
============================================================================== */

DELETE FROM OrdersTemp
WHERE OrderStatus = 'Delivered';

/* ============================================================================== 
   Step 3: Load Cleaned Data into Permanent Table (OrdersTest)
============================================================================== */

DROP TABLE IF EXISTS OrdersTest;

CREATE TABLE OrdersTest AS
SELECT *
FROM OrdersTemp;
