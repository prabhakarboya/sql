/* =============================================================================
   MySQL DDL COMMANDS & DATA TYPES - QUICK REFERENCE
   =============================================================================
   This file explains commonly used MySQL Data Types and Data Definition
   Language (DDL) commands used to create and modify database structures.

   CONTENTS
   --------
   1. MySQL Data Types
   2. CREATE TABLE
   3. ALTER TABLE
        - ADD COLUMN
        - MODIFY COLUMN
        - DROP COLUMN
        - RENAME COLUMN
   4. TRUNCATE TABLE
   5. RENAME TABLE
   6. DROP TABLE
============================================================================= */


/* =============================================================================
   1. MYSQL DATA TYPES
============================================================================= */

/*
NUMERIC TYPES
-------------
INT            : Whole numbers
TINYINT        : Very small integers
SMALLINT       : Small integers
BIGINT         : Large integers
DECIMAL(p,s)   : Exact decimal numbers (e.g., money)
FLOAT          : Floating point numbers
DOUBLE         : Double precision floating numbers

STRING TYPES
------------
CHAR(n)        : Fixed-length string
VARCHAR(n)     : Variable-length string
TEXT           : Large text data
ENUM           : Predefined list of values

DATE & TIME TYPES
-----------------
DATE           : Stores date (YYYY-MM-DD)
TIME           : Stores time (HH:MM:SS)
DATETIME       : Date and time
TIMESTAMP      : Date and time with auto update
YEAR           : Stores year
*/


/* =============================================================================
   2. CREATE TABLE
   Used to create a new table structure
============================================================================= */

CREATE TABLE persons (
    id INT NOT NULL,
    person_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    phone VARCHAR(15),
    CONSTRAINT pk_persons PRIMARY KEY (id)
);


/* =============================================================================
   3. ALTER TABLE
   Used to modify existing table structure
============================================================================= */


/* ---------------------------------------------------------------------------
   ALTER TABLE - ADD COLUMN
   Adds a new column to a table
--------------------------------------------------------------------------- */

ALTER TABLE persons
ADD COLUMN email VARCHAR(50);


/* ---------------------------------------------------------------------------
   ALTER TABLE - MODIFY COLUMN
   Changes datatype or size of a column
--------------------------------------------------------------------------- */

ALTER TABLE persons
MODIFY COLUMN person_name VARCHAR(100);


/* ---------------------------------------------------------------------------
   ALTER TABLE - DROP COLUMN
   Removes a column from the table
--------------------------------------------------------------------------- */

ALTER TABLE persons
DROP COLUMN phone;


/* ---------------------------------------------------------------------------
   ALTER TABLE - RENAME COLUMN
   Changes the column name
--------------------------------------------------------------------------- */

ALTER TABLE persons
RENAME COLUMN person_name TO full_name;


/* =============================================================================
   4. TRUNCATE TABLE
   Deletes ALL rows from a table but keeps the table structure
============================================================================= */

TRUNCATE TABLE persons;


/* =============================================================================
   5. RENAME TABLE
   Used to change the name of a table
============================================================================= */

RENAME TABLE persons TO customers;

/* Alternative method */

ALTER TABLE customers
RENAME TO persons;


/* =============================================================================
   6. DROP TABLE
   Deletes the table permanently (structure + data)
============================================================================= */

DROP TABLE persons;


/* =============================================================================
   END OF FILE
============================================================================= */
