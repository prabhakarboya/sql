/* ==============================================================================
   SQL Stored Procedures - MySQL 8+
-------------------------------------------------------------------------------
   This script demonstrates:
   1. Basic Stored Procedure
   2. Procedure with Parameters
   3. Multiple Result Sets
   4. Variables
   5. IF Statement
   6. Error Handling
================================================================================ */


/* ==============================================================================
   BASIC STORED PROCEDURE
============================================================================== */

DROP PROCEDURE IF EXISTS GetCustomerSummary;

DELIMITER $$

CREATE PROCEDURE GetCustomerSummary()
BEGIN
    SELECT
        COUNT(*) AS TotalCustomers,
        AVG(Score) AS AvgScore
    FROM Customers
    WHERE Country = 'USA';
END $$

DELIMITER ;

-- Execute
CALL GetCustomerSummary();


/* ==============================================================================
   PARAMETERS IN STORED PROCEDURE
============================================================================== */

DROP PROCEDURE IF EXISTS GetCustomerSummaryParam;

DELIMITER $$

CREATE PROCEDURE GetCustomerSummaryParam(IN CountryName VARCHAR(50))
BEGIN
    SELECT
        COUNT(*) AS TotalCustomers,
        AVG(Score) AS AvgScore
    FROM Customers
    WHERE Country = CountryName;
END $$

DELIMITER ;

-- Execute
CALL GetCustomerSummaryParam('Germany');
CALL GetCustomerSummaryParam('USA');


/* ==============================================================================
   MULTIPLE RESULT SETS
============================================================================== */

DROP PROCEDURE IF EXISTS GetCustomerSummaryMulti;

DELIMITER $$

CREATE PROCEDURE GetCustomerSummaryMulti(IN CountryName VARCHAR(50))
BEGIN

    -- Query 1
    SELECT
        COUNT(*) AS TotalCustomers,
        AVG(Score) AS AvgScore
    FROM Customers
    WHERE Country = CountryName;

    -- Query 2
    SELECT
        COUNT(o.OrderID) AS TotalOrders,
        SUM(o.Sales) AS TotalSales
    FROM Orders o
    JOIN Customers c
        ON c.CustomerID = o.CustomerID
    WHERE c.Country = CountryName;

END $$

DELIMITER ;

-- Execute
CALL GetCustomerSummaryMulti('Germany');
CALL GetCustomerSummaryMulti('USA');


/* ==============================================================================
   VARIABLES AND IF
============================================================================== */

DROP PROCEDURE IF EXISTS GetCustomerSummaryVars;

DELIMITER $$

CREATE PROCEDURE GetCustomerSummaryVars(IN CountryName VARCHAR(50))
BEGIN

    DECLARE TotalCustomers INT DEFAULT 0;
    DECLARE AvgScore DECIMAL(10,2) DEFAULT 0;

    -- Check NULL scores
    IF EXISTS (
        SELECT 1
        FROM Customers
        WHERE Score IS NULL
          AND Country = CountryName
    ) THEN

        UPDATE Customers
        SET Score = 0
        WHERE Score IS NULL
          AND Country = CountryName;

    END IF;

    -- Store values into variables
    SELECT
        COUNT(*),
        AVG(Score)
    INTO
        TotalCustomers,
        AvgScore
    FROM Customers
    WHERE Country = CountryName;

    -- Display variables
    SELECT CONCAT('Total Customers from ', CountryName, ': ', TotalCustomers) AS Message;

    SELECT CONCAT('Average Score from ', CountryName, ': ', AvgScore) AS Message;

    -- Orders Summary
    SELECT
        COUNT(o.OrderID) AS TotalOrders,
        SUM(o.Sales) AS TotalSales
    FROM Orders o
    JOIN Customers c
        ON c.CustomerID = o.CustomerID
    WHERE c.Country = CountryName;

END $$

DELIMITER ;

-- Execute
CALL GetCustomerSummaryVars('Germany');
CALL GetCustomerSummaryVars('USA');


/* ==============================================================================
   ERROR HANDLING
============================================================================== */

DROP PROCEDURE IF EXISTS GetCustomerSummaryError;

DELIMITER $$

CREATE PROCEDURE GetCustomerSummaryError(IN CountryName VARCHAR(50))
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'An error occurred during procedure execution.' AS ErrorMessage;
    END;

    DECLARE TotalCustomers INT DEFAULT 0;
    DECLARE AvgScore DECIMAL(10,2) DEFAULT 0;

    -- Check NULL scores
    IF EXISTS (
        SELECT 1
        FROM Customers
        WHERE Score IS NULL
          AND Country = CountryName
    ) THEN

        UPDATE Customers
        SET Score = 0
        WHERE Score IS NULL
          AND Country = CountryName;

    END IF;

    -- Store values
    SELECT
        COUNT(*),
        AVG(Score)
    INTO
        TotalCustomers,
        AvgScore
    FROM Customers
    WHERE Country = CountryName;

    -- Display
    SELECT CONCAT('Total Customers from ', CountryName, ': ', TotalCustomers) AS Message;

    SELECT CONCAT('Average Score from ', CountryName, ': ', AvgScore) AS Message;

    -- Generate a custom exception
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'This is a custom error generated for demonstration.';

END $$

DELIMITER ;

-- Execute
CALL GetCustomerSummaryError('Germany');
CALL GetCustomerSummaryError('USA');


/* ==============================================================================
   SHOW ALL PROCEDURES
============================================================================== */

SHOW PROCEDURE STATUS
WHERE Db = DATABASE();


/* ==============================================================================
   VIEW PROCEDURE SOURCE
============================================================================== */

SHOW CREATE PROCEDURE GetCustomerSummary;


/* ==============================================================================
   DROP PROCEDURE
============================================================================== */

-- DROP PROCEDURE IF EXISTS GetCustomerSummary;
