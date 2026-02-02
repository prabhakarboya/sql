/* ============================================================================== 
   SQL SET Operations - MySQL Version
------------------------------------------------------------------------------- 
   SQL set operations enable you to combine results from multiple queries
   into a single result set. This script demonstrates the rules and usage of
   set operations, including UNION, UNION ALL, EXCEPT (simulated), and INTERSECT (simulated).
   
   Table of Contents:
     1. SQL Operation Rules
     2. UNION
     3. UNION ALL
     4. EXCEPT (Simulated)
     5. INTERSECT (Simulated)
=================================================================================
*/

/* ============================================================================== 
   RULES OF SET OPERATIONS
===============================================================================*/

-- RULE: Data Types
-- The data types of columns in each query should match.
SELECT
    FirstName,
    LastName,
    Country
FROM Customers
UNION
SELECT
    FirstName,
    LastName,
    NULL AS Country
FROM Employees;

-- RULE: Data Types (Example)
SELECT
    CustomerID,
    LastName
FROM Customers
UNION
SELECT
    EmployeeID,
    LastName
FROM Employees;

-- RULE: Column Order
SELECT
    LastName,
    CustomerID
FROM Customers
UNION
SELECT
    LastName,
    EmployeeID
FROM Employees;

-- RULE: Column Aliases
SELECT
    CustomerID AS ID,
    LastName AS Last_Name
FROM Customers
UNION
SELECT
    EmployeeID,
    LastName
FROM Employees;

-- RULE: Correct Columns
SELECT
    FirstName,
    LastName
FROM Customers
UNION
SELECT
    LastName AS FirstName,
    FirstName AS LastName
FROM Employees;

/* ============================================================================== 
   SETS: UNION, UNION ALL, EXCEPT, INTERSECT
===============================================================================*/

-- TASK 1: Combine Employees and Customers into one table using UNION
SELECT
    FirstName,
    LastName
FROM Customers
UNION
SELECT
    FirstName,
    LastName
FROM Employees;

-- TASK 2: Combine Employees and Customers into one table including duplicates using UNION ALL
SELECT
    FirstName,
    LastName
FROM Customers
UNION ALL
SELECT
    FirstName,
    LastName
FROM Employees;

-- TASK 3: Find employees who are NOT customers using EXCEPT (Simulated in MySQL)--returns unique rows in 1st table that are not in 2nd table
SELECT
    FirstName,
    LastName
FROM Employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM Customers c
    WHERE c.FirstName = e.FirstName
      AND c.LastName = e.LastName
);

-- TASK 4: Find employees who are also customers using INTERSECT (Simulated in MySQL)--Returns common rows between two SELECT queries.
SELECT
    FirstName,
    LastName
FROM Employees e
WHERE EXISTS (
    SELECT 1
    FROM Customers c
    WHERE c.FirstName = e.FirstName
      AND c.LastName = e.LastName
);

-- TASK 5: Combine order data from Orders and OrdersArchive into one report without duplicates
SELECT
    'Orders' AS SourceTable,
    OrderID,
    ProductID,
    CustomerID,
    SalesPersonID,
    OrderDate,
    ShipDate,
    OrderStatus,
    ShipAddress,
    BillAddress,
    Quantity,
    Sales,
    CreationTime
FROM Orders
UNION
SELECT
    'OrdersArchive' AS SourceTable,
    OrderID,
    ProductID,
    CustomerID,
    SalesPersonID,
    OrderDate,
    ShipDate,
    OrderStatus,
    ShipAddress,
    BillAddress,
    Quantity,
    Sales,
    CreationTime
FROM OrdersArchive
ORDER BY OrderID;
