/* ==============================================================================
   SQL Data Manipulation Language (DML) - MySQL Version
------------------------------------------------------------------------------- 
   This guide covers the essential DML commands used for inserting, updating, 
   and deleting data in database tables.

   Table of Contents:
     1. INSERT - Adding Data to Tables
     2. UPDATE - Modifying Existing Data
     3. DELETE - Removing Data from Tables
=================================================================================
*/


/* ==============================================================================
   INSERT
=============================================================================== */

/* #1 Method: Manual INSERT using VALUES */
-- Insert new records into the customers table
INSERT INTO customers (id, first_name, country, score)
VALUES 
    (6, 'Anna', 'USA', NULL),
    (7, 'Sam', NULL, 100);

-- Insert another record
INSERT INTO customers (id, first_name, country, score)
VALUES 
    (8, 'Max', 'USA', NULL);

-- Incorrect data type example (will cause error)
-- INSERT INTO customers (id, first_name, country, score)
-- VALUES ('Max', 9, 'Max', NULL);

-- Insert a new record with full column values
INSERT INTO customers (id, first_name, country, score)
VALUES (8, 'Max', 'USA', 368);

-- Insert a new record without specifying column names (not recommended)
INSERT INTO customers 
VALUES 
    (9, 'Andreas', 'Germany', NULL);

-- Insert a record with only id and first_name
INSERT INTO customers (id, first_name)
VALUES 
    (10, 'Sahra');


/* #2 Method: INSERT DATA USING SELECT - Moving Data From One Table to Another */
-- Copy data from the 'customers' table into 'persons'
INSERT INTO persons (id, person_name, birth_date, phone)
SELECT
    id,
    first_name,
    NULL,
    'Unknown'
FROM customers;


/* ==============================================================================
   UPDATE
=============================================================================== */

-- Change the score of customer with ID 6 to 0
UPDATE customers
SET score = 0
WHERE id = 6;

-- Change the score of customer with ID 10 to 0 and update the country to 'UK'
UPDATE customers
SET score = 0,
    country = 'UK'
WHERE id = 10;

-- Update all customers with a NULL score by setting their score to 0
UPDATE customers
SET score = 0
WHERE score IS NULL;

-- Verify the update
SELECT *
FROM customers
WHERE score IS NULL;


/* ==============================================================================
   DELETE
=============================================================================== */

-- Select customers with an ID greater than 5 before deleting
SELECT *
FROM customers
WHERE id > 5;

-- Delete all customers with an ID greater than 5
DELETE FROM customers
WHERE id > 5;

-- Delete all data from the persons table
DELETE FROM persons;

-- Faster method to delete all rows, especially useful for large tables
TRUNCATE TABLE persons;



/* ==============================================================================
   DIFFERENCES BETWEEN IMPORTANT SQL COMMANDS
=============================================================================== */

/*
DELETE
------
• Removes rows from a table
• Can use WHERE condition
• Table structure remains
• Slower for large tables
• Can be rolled back before COMMIT

Example:
DELETE FROM customers WHERE id = 5;



TRUNCATE
--------
• Removes ALL rows from a table
• Cannot use WHERE condition
• Much faster than DELETE
• Resets AUTO_INCREMENT counter
• Table structure remains
• Usually cannot be rolled back

Example:
TRUNCATE TABLE customers;



DROP
----
• Completely removes the table
• Deletes both structure and data
• Table no longer exists
• Cannot be rolled back

Example:
DROP TABLE customers;



UPDATE
------
• Used to modify existing rows
• Can update one or more columns
• Requires WHERE clause to avoid updating all rows

Example:
UPDATE customers
SET score = 500
WHERE id = 3;



ALTER
-----
• Used to change table structure
• Can add, modify, or remove columns
• Part of DDL (Data Definition Language)

Example:
ALTER TABLE customers
ADD email VARCHAR(50);
*/
