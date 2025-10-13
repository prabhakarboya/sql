/* ==============================================================================
   SQL Indexing - MySQL Version
-------------------------------------------------------------------------------
   This script demonstrates index types and maintenance in MySQL.
   It includes examples for:
     - Primary Key (clustered in InnoDB)
     - Non-Unique Indexes
     - Composite Indexes
     - Unique Indexes
     - Functional/Partial Indexes
     - Index monitoring and optimization
=================================================================================
*/

/* ==============================================================================
   Clustered / Primary Key and Non-Clustered Indexes
============================================================================== */

-- Create a table as a copy of Sales.Customers
CREATE TABLE Sales.DBCustomers AS
SELECT * FROM Sales.Customers;

-- Test Query: Select Data
SELECT * FROM Sales.DBCustomers WHERE CustomerID = 1;

-- Add Primary Key (clustered in InnoDB)
ALTER TABLE Sales.DBCustomers
ADD PRIMARY KEY (CustomerID);

-- Non-clustered Index on LastName
CREATE INDEX idx_DBCustomers_LastName
ON Sales.DBCustomers (LastName);

-- Non-clustered Index on FirstName
CREATE INDEX idx_DBCustomers_FirstName
ON Sales.DBCustomers (FirstName);

-- Composite Index on Country and Score
CREATE INDEX idx_DBCustomers_CountryScore
ON Sales.DBCustomers (Country, Score);

-- Queries using Composite Index
SELECT * FROM Sales.DBCustomers WHERE Country='USA' AND Score>500;
SELECT * FROM Sales.DBCustomers WHERE Score>500 AND Country='USA';

/* ==============================================================================
   Leftmost Prefix Rule Explanation
-------------------------------------------------------------------------------
   Composite index on (A,B,C,D) is used efficiently for queries filtering on:
     - A
     - A,B
     - A,B,C
   Queries filtering only on B, or A & C, or A,B,D will not fully utilize index.
============================================================================== */

/* ==============================================================================
   Unique Indexes
============================================================================== */

-- Unique Index on Product
CREATE UNIQUE INDEX idx_Products_Product
ON Sales.Products (Product);

-- Attempt to insert duplicate (should fail)
INSERT INTO Sales.Products (ProductID, Product)
VALUES (106, 'Caps');

/* ==============================================================================
   Filtered / Functional Indexes (MySQL 8+)
============================================================================== */

-- Example: Index only rows where Country='USA' using functional/partial index
CREATE INDEX idx_Customers_Country_USA
ON Sales.Customers ((CASE WHEN Country='USA' THEN Country ELSE NULL END));

-- Test Query
SELECT * FROM Sales.Customers WHERE Country='USA';

/* ==============================================================================
   Index Monitoring
============================================================================== */

-- Show indexes on a table
SHOW INDEX FROM Sales.DBCustomers;

-- View detailed information from information_schema
SELECT 
    table_name, 
    index_name, 
    seq_in_index, 
    column_name, 
    non_unique
FROM information_schema.statistics
WHERE table_schema = 'Sales'
  AND table_name = 'DBCustomers';

/* ==============================================================================
   Update Statistics / Optimize Table
============================================================================== */

-- Analyze table (update statistics)
ANALYZE TABLE Sales.DBCustomers;
ANALYZE TABLE Sales.Products;

-- Optimize table (rebuilds table and indexes)
OPTIMIZE TABLE Sales.DBCustomers;
OPTIMIZE TABLE Sales.Products;

/* ==============================================================================
   Notes:
   - Clustered indexes are only primary keys in MySQL InnoDB.
   - Columnstore indexes are not natively supported in MySQL InnoDB.
   - Filtered indexes use functional indexes with CASE WHEN.
   - Index fragmentation and usage statistics require engine-specific monitoring.
=================================================================================
*/
