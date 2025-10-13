/* ============================================================================== 
   SQL Views
------------------------------------------------------------------------------- 
   This script demonstrates various view use cases in MySQL 8+.
   It includes examples for creating, dropping, and modifying views, hiding
   query complexity, and implementing data security by controlling data access.

   Table of Contents:
     1. Create, Drop, Modify View
     2. USE CASE - HIDE COMPLEXITY
     3. USE CASE - DATA SECURITY
=============================================================================== */

/* ============================================================================== 
   CREATE, DROP, MODIFY VIEW
=============================================================================== */

/* TASK:
   Create a view that summarizes monthly sales by aggregating:
     - OrderMonth (truncated to month)
     - TotalSales, TotalOrders, and TotalQuantities.
*/

-- Drop view if it exists
DROP VIEW IF EXISTS V_Monthly_Summary;

-- Create View
CREATE VIEW V_Monthly_Summary AS
SELECT 
    DATE_FORMAT(OrderDate, '%Y-%m-01') AS OrderMonth,  -- Truncate to month
    SUM(Sales) AS TotalSales,
    COUNT(OrderID) AS TotalOrders,
    SUM(Quantity) AS TotalQuantities
FROM Orders
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m-01');

-- Query the View
SELECT * FROM V_Monthly_Summary;

-- Re-create the view with modified logic
DROP VIEW IF EXISTS V_Monthly_Summary;

CREATE VIEW V_Monthly_Summary AS
SELECT 
    DATE_FORMAT(OrderDate, '%Y-%m-01') AS OrderMonth,
    SUM(Sales) AS TotalSales,
    COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m-01');

/* ============================================================================== 
   VIEW USE CASE | HIDE COMPLEXITY
=============================================================================== */

/* TASK:
   Create a view that combines details from Orders, Products, Customers, and Employees.
   This view abstracts the complexity of multiple table joins.
*/

DROP VIEW IF EXISTS V_Order_Details;

CREATE VIEW V_Order_Details AS
SELECT 
    o.OrderID,
    o.OrderDate,
    p.Product,
    p.Category,
    CONCAT(COALESCE(c.FirstName, ''), ' ', COALESCE(c.LastName, '')) AS CustomerName,
    c.Country AS CustomerCountry,
    CONCAT(COALESCE(e.FirstName, ''), ' ', COALESCE(e.LastName, '')) AS SalesName,
    e.Department,
    o.Sales,
    o.Quantity
FROM Orders AS o
LEFT JOIN Products AS p ON p.ProductID = o.ProductID
LEFT JOIN Customers AS c ON c.CustomerID = o.CustomerID
LEFT JOIN Employees AS e ON e.EmployeeID = o.SalesPersonID;

/* ============================================================================== 
   VIEW USE CASE | DATA SECURITY
=============================================================================== */

/* TASK:
   Create a view for the EU Sales Team that combines details from all tables,
   but excludes data related to the USA.
*/

DROP VIEW IF EXISTS V_Order_Details_EU;

CREATE VIEW V_Order_Details_EU AS
SELECT 
    o.OrderID,
    o.OrderDate,
    p.Product,
    p.Category,
    CONCAT(COALESCE(c.FirstName, ''), ' ', COALESCE(c.LastName, '')) AS CustomerName,
    c.Country AS CustomerCountry,
    CONCAT(COALESCE(e.FirstName, ''), ' ', COALESCE(e.LastName, '')) AS SalesName,
    e.Department,
    o.Sales,
    o.Quantity
FROM Orders AS o
LEFT JOIN Products AS p ON p.ProductID = o.ProductID
LEFT JOIN Customers AS c ON c.CustomerID = o.CustomerID
LEFT JOIN Employees AS e ON e.EmployeeID = o.SalesPersonID
WHERE c.Country != 'USA';
