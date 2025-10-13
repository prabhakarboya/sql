/* ============================================================================== 
   SQL Stored Procedures - MySQL 8+
------------------------------------------------------------------------------- 
   This script shows how to work with stored procedures in MySQL 8+, 
   including parameters, variables, multiple queries, IF/ELSE, and error handling.
================================================================================= */

/* ============================================================================== 
   Basic Stored Procedure
============================================================================== */

DELIMITER $$

CREATE PROCEDURE GetCustomerSummary()
BEGIN
    SELECT 
        COUNT(*) AS TotalCustomers,
        AVG(Score) AS AvgScore
    FROM Customers
    WHERE Country = 'USA';
END$$

DELIMITER ;

-- Execute
CALL GetCustomerSummary();


/* ============================================================================== 
   Parameters in Stored Procedure
============================================================================== */

DELIMITER $$

CREATE PROCEDURE GetCustomerSummaryParam(IN CountryName VARCHAR(50))
BEGIN
    SELECT 
        COUNT(*) AS TotalCustomers,
        AVG(Score) AS AvgScore
    FROM Customers
    WHERE Country = CountryName;
END$$

DELIMITER ;

-- Execute
CALL GetCustomerSummaryParam('Germany');
CALL GetCustomerSummaryParam('USA');


/* ============================================================================== 
   Multiple Queries in Stored Procedure
============================================================================== */

DELIMITER $$

CREATE PROCEDURE GetCustomerSummaryMulti(IN CountryName VARCHAR(50))
BEGIN
    -- Query 1: Total Customers and Avg Score
    SELECT 
        COUNT(*) AS TotalCustomers,
        AVG(Score) AS AvgScore
    FROM Customers
    WHERE Country = CountryName;

    -- Query 2: Total Orders and Total Sales
    SELECT 
        COUNT(o.OrderID) AS TotalOrders,
        SUM(o.Sales) AS TotalSales
    FROM Orders o
    JOIN Customers c ON c.CustomerID = o.CustomerID
    WHERE c.Country = CountryName;
END$$

DELIMITER ;

-- Execute
CALL GetCustomerSummaryMulti('Germany');
CALL GetCustomerSummaryMulti('USA');


/* ============================================================================== 
   Variables and IF/ELSE in Stored Procedure
============================================================================== */

DELIMITER $$

CREATE PROCEDURE GetCustomerSummaryVars(IN CountryName VARCHAR(50))
BEGIN
    DECLARE TotalCustomers INT DEFAULT 0;
    DECLARE AvgScore FLOAT DEFAULT 0;

    -- Check for NULL scores and update
    IF EXISTS (SELECT 1 FROM Customers WHERE Score IS NULL AND Country = CountryName) THEN
        UPDATE Customers
        SET Score = 0
        WHERE Score IS NULL AND Country = CountryName;
    END IF;

    -- Assign variables
    SELECT COUNT(*) INTO TotalCustomers,
           AVG(Score) INTO AvgScore
    FROM Customers
    WHERE Country = CountryName;

    -- Display variables
    SELECT CONCAT('Total Customers from ', CountryName, ': ', TotalCustomers) AS Message;
    SELECT CONCAT('Average Score from ', CountryName, ': ', AvgScore) AS Message;

    -- Query Orders
    SELECT 
        COUNT(o.OrderID) AS TotalOrders,
        SUM(o.Sales) AS TotalSales
    FROM Orders o
    JOIN Customers c ON c.CustomerID = o.CustomerID
    WHERE c.Country = CountryName;
END$$

DELIMITER ;

-- Execute
CALL GetCustomerSummaryVars('Germany');
CALL GetCustomerSummaryVars('USA');


/* ============================================================================== 
   Error Handling in Stored Procedure
============================================================================== */

DELIMITER $$

CREATE PROCEDURE GetCustomerSummaryError(IN CountryName VARCHAR(50))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'An error occurred during procedure execution' AS ErrorMsg;
    END;

    DECLARE TotalCustomers INT DEFAULT 0;
    DECLARE AvgScore FLOAT DEFAULT 0;

    -- Check for NULL scores
    IF EXISTS (SELECT 1 FROM Customers WHERE Score IS NULL AND Country = CountryName) THEN
        UPDATE Customers
        SET Score = 0
        WHERE Score IS NULL AND Country = CountryName;
    END IF;

    -- Assign variables
    SELECT COUNT(*) INTO TotalCustomers,
           AVG(Score) INTO AvgScore
    FROM Customers
    WHERE Country = CountryName;

    -- Display variables
    SELECT CONCAT('Total Customers from ', CountryName, ': ', TotalCustomers) AS Message;
    SELECT CONCAT('Average Score from ', CountryName, ': ', AvgScore) AS Message;

    -- Intentional error for demonstration (division by zero)
    SELECT COUNT(o.OrderID) AS TotalOrders,
           SUM(o.Sales) AS TotalSales,
           1/0 AS FaultyCalculation
    FROM Orders o
    JOIN Customers c ON c.CustomerID = o.CustomerID
    WHERE c.Country = CountryName;
END$$

DELIMITER ;

-- Execute
CALL GetCustomerSummaryError('Germany');
CALL GetCustomerSummaryError('USA');
CALL GetCustomerSummary();
