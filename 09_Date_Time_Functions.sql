/* ============================================================================== 
   SQL Date & Time Functions - MySQL Version
------------------------------------------------------------------------------- 
   This script demonstrates various date and time functions in MySQL.
   It covers functions such as NOW(), CURDATE(), DATE_FORMAT, YEAR, MONTH, DAY,
   DATE_ADD, DATE_SUB, TIMESTAMPDIFF, and STR_TO_DATE.
===============================================================================*/

/* ============================================================================== 
   NOW() | CURRENT DATE
===============================================================================*/

-- Display OrderID, CreationTime, a hard-coded date, and the current system date.
SELECT
    OrderID,
    CreationTime,
    '2025-08-20' AS HardCoded,
    NOW() AS Today
FROM Sales.Orders;

/* ============================================================================== 
   DATE PART EXTRACTIONS
===============================================================================*/

-- Extract parts of CreationTime
SELECT
    OrderID,
    CreationTime,
    -- YEAR, MONTH, DAY
    YEAR(CreationTime) AS Year_dt,
    MONTH(CreationTime) AS Month_dt,
    DAY(CreationTime) AS Day_dt,
    HOUR(CreationTime) AS Hour_dt,
    MINUTE(CreationTime) AS Minute_dt,
    QUARTER(CreationTime) AS Quarter_dt,
    WEEK(CreationTime, 1) AS Week_dp,
    DAYNAME(CreationTime) AS Weekday_dn,
    MONTHNAME(CreationTime) AS Month_dn
FROM Sales.Orders;

/* ============================================================================== 
   END OF MONTH - LAST_DAY()
===============================================================================*/

-- Get last day of the month
SELECT
    OrderID,
    CreationTime,
    LAST_DAY(CreationTime) AS EndOfMonth
FROM Sales.Orders;

/* ============================================================================== 
   AGGREGATIONS BY YEAR / MONTH
===============================================================================*/

-- Orders per year
SELECT 
    YEAR(OrderDate) AS OrderYear, 
    COUNT(*) AS TotalOrders
FROM Sales.Orders
GROUP BY YEAR(OrderDate);

-- Orders per month
SELECT 
    MONTH(OrderDate) AS OrderMonth, 
    COUNT(*) AS TotalOrders
FROM Sales.Orders
GROUP BY MONTH(OrderDate);

-- Orders per month using month name
SELECT 
    MONTHNAME(OrderDate) AS OrderMonth, 
    COUNT(*) AS TotalOrders
FROM Sales.Orders
GROUP BY MONTH(OrderDate);

-- Orders in February
SELECT *
FROM Sales.Orders
WHERE MONTH(OrderDate) = 2;

/* ============================================================================== 
   DATE FORMATTING - DATE_FORMAT()
===============================================================================*/

-- Format CreationTime into different string representations
SELECT
    OrderID,
    CreationTime,
    DATE_FORMAT(CreationTime, '%m-%d-%Y') AS USA_Format,
    DATE_FORMAT(CreationTime, '%d-%m-%Y') AS EURO_Format,
    DATE_FORMAT(CreationTime, '%d') AS dd,-----day
    DATE_FORMAT(CreationTime, '%a') AS ddd,---day name(three letters)
    DATE_FORMAT(CreationTime, '%W') AS dddd,---day complete name
    DATE_FORMAT(CreationTime, '%m') AS MM,--month(int int)
    DATE_FORMAT(CreationTime, '%b') AS MMM,--month(first three letters)
    DATE_FORMAT(CreationTime, '%M') AS MMMM---month(maonth complete name)
FROM Sales.Orders;

/* Custom Format Example */----show the creation time like: Day Wed Jan Q1 2026 12:34:56 PM
SELECT
    OrderID,
    CreationTime,
    CONCAT(
        'Day ', DATE_FORMAT(CreationTime, '%a %b'),
        ' Q', QUARTER(CreationTime), ' ',
        DATE_FORMAT(CreationTime, '%Y %h:%i:%s %p')
    ) AS CustomFormat
FROM Sales.Orders;

/* Month-Year Format Example */
SELECT
    DATE_FORMAT(CreationTime, '%b %y') AS OrderDate,
    COUNT(*) AS TotalOrders
FROM Sales.Orders
GROUP BY DATE_FORMAT(CreationTime, '%b %y');

/* ============================================================================== 
   CAST / CONVERT
===============================================================================*/

-- Convert string to date/int
SELECT
    CAST('123' AS UNSIGNED) AS StringToInt,
    CAST('2025-08-20' AS DATE) AS StringToDate,
    CreationTime,
    CAST(CreationTime AS DATE) AS DatetimeToDate;

-- STR_TO_DATE Example
SELECT
    STR_TO_DATE('2025-08-20', '%Y-%m-%d') AS StrToDate;

/* ============================================================================== 
   DATE ADD / DATE SUB / TIMESTAMPDIFF
===============================================================================*/

-- Add/Subtract dates
SELECT
    OrderID,
    OrderDate,
    DATE_SUB(OrderDate, INTERVAL 10 DAY) AS TenDaysBefore,
    DATE_ADD(OrderDate, INTERVAL 3 MONTH) AS ThreeMonthsLater,
    DATE_ADD(OrderDate, INTERVAL 2 YEAR) AS TwoYearsLater
FROM Sales.Orders;

-- Calculate age of employees
SELECT
    EmployeeID,
    BirthDate,
    TIMESTAMPDIFF(YEAR, BirthDate, CURDATE()) AS Age
FROM Sales.Employees;

-- Average shipping duration in days per month
SELECT
    MONTH(OrderDate) AS OrderMonth,
    AVG(TIMESTAMPDIFF(DAY, OrderDate, ShipDate)) AS AvgShip
FROM Sales.Orders
GROUP BY MONTH(OrderDate);

-- Days between each order and previous order
SELECT
    OrderID,
    OrderDate AS CurrentOrderDate,
    LAG(OrderDate) OVER (ORDER BY OrderDate) AS PreviousOrderDate,
    TIMESTAMPDIFF(DAY, LAG(OrderDate) OVER (ORDER BY OrderDate), OrderDate) AS NrOfDays
FROM Sales.Orders;

/* ============================================================================== 
   VALIDATE DATES
===============================================================================*/

-- Validate and convert string to date
SELECT
    OrderDate,
    CASE 
        WHEN STR_TO_DATE(OrderDate, '%Y-%m-%d') IS NOT NULL 
        THEN STR_TO_DATE(OrderDate, '%Y-%m-%d')
        ELSE '9999-01-01'
    END AS NewOrderDate
FROM (
    SELECT '2025-08-20' AS OrderDate UNION
    SELECT '2025-08-21' UNION
    SELECT '2025-08-23' UNION
    SELECT '2025-08'
) AS t;
