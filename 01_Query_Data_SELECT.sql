/* ============================================================================== 
   SQL SELECT Query - MySQL Version
------------------------------------------------------------------------------- 
   This guide covers various SELECT query techniques used for retrieving, 
   filtering, sorting, and aggregating data efficiently.

   Table of Contents:
     1. SELECT ALL COLUMNS
     2. SELECT SPECIFIC COLUMNS
     3. WHERE CLAUSE
     4. ORDER BY
     5. GROUP BY
     6. HAVING
     7. DISTINCT
     8. LIMIT
     9. Combining Queries
     10. COOL STUFF - Additional SQL Features
=================================================================================
*/

/* ============================================================================== 
   COMMENTS
=============================================================================== */

-- This is a single-line comment.

# This is another single-line comment (MySQL supports # for comments too)

/* This
   is
   a multiple-line
   comment
*/

/* ============================================================================== 
   SELECT ALL COLUMNS
=============================================================================== */

-- Retrieve All Customer Data
SELECT *
FROM customers;

-- Retrieve All Order Data
SELECT *
FROM orders;

/* ============================================================================== 
   SELECT FEW COLUMNS
=============================================================================== */

-- Retrieve each customer's name, country, and score.
SELECT 
    first_name,
    country, 
    score
FROM customers;

/* ============================================================================== 
   WHERE
=============================================================================== */

-- Retrieve customers with a score not equal to 0
SELECT *
FROM customers
WHERE score != 0;

-- Retrieve customers from Germany
SELECT *
FROM customers
WHERE country = 'Germany';

-- Retrieve the name and country of customers from Germany
SELECT
    first_name,
    country
FROM customers
WHERE country = 'Germany';

/* ============================================================================== 
   ORDER BY
=============================================================================== */

-- Retrieve all customers and sort the results by the highest score first
SELECT *
FROM customers
ORDER BY score DESC;

-- Retrieve all customers and sort the results by the lowest score first
SELECT *
FROM customers
ORDER BY score ASC;

-- Retrieve all customers and sort the results by the country
SELECT *
FROM customers
ORDER BY country ASC;

-- Retrieve all customers and sort by country and then by highest score
SELECT *
FROM customers
ORDER BY country ASC, score DESC;

-- Retrieve the name, country, and score of customers whose score is not equal to 0
-- and sort the results by the highest score first
SELECT
    first_name,
    country,
    score
FROM customers
WHERE score != 0
ORDER BY score DESC;

/* ============================================================================== 
   GROUP BY
=============================================================================== */

-- Find the total score for each country
SELECT 
    country,
    SUM(score) AS total_score
FROM customers
GROUP BY country;

-- This will not work because 'first_name' is neither part of the GROUP BY 
-- nor wrapped in an aggregate function. SQL doesn't know how to handle this column.
SELECT 
    country,
    first_name,
    SUM(score) AS total_score
FROM customers
GROUP BY country;

-- Find the total score and total number of customers for each country
SELECT 
    country,
    SUM(score) AS total_score,
    COUNT(id) AS total_customers
FROM customers
GROUP BY country;

/* ============================================================================== 
   HAVING
=============================================================================== */

-- Find the average score for each country
-- and return only those countries with an average score greater than 430
SELECT
    country,
    AVG(score) AS avg_score
FROM customers
GROUP BY country
HAVING AVG(score) > 430;

-- Find the average score for each country considering only customers with score != 0
-- and return only those countries with an average score greater than 430
SELECT
    country,
    AVG(score) AS avg_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430;

/* ============================================================================== 
   DISTINCT
=============================================================================== */

-- Return unique list of all countries
SELECT DISTINCT country
FROM customers;

/* ============================================================================== 
   LIMIT (instead of TOP in MySQL)
=============================================================================== */

-- Retrieve only 3 Customers
SELECT *
FROM customers
LIMIT 3;

-- Retrieve the Top 3 Customers with the Highest Scores
SELECT *
FROM customers
ORDER BY score DESC
LIMIT 3;

-- Retrieve the Lowest 2 Customers based on the score
SELECT *
FROM customers
ORDER BY score ASC
LIMIT 2;

-- Get the Two Most Recent Orders
SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 2;

/* ============================================================================== 
   All Together
=============================================================================== */

-- Calculate the average score for each country considering only customers with score != 0
-- and return only those countries with an average score greater than 430
-- and sort the results by the highest average score first
SELECT
    country,
    AVG(score) AS avg_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430
ORDER BY AVG(score) DESC;

/* ============================================================================== 
   COOL STUFF - Additional SQL Features
=============================================================================== */

-- Execute multiple queries at once (supported in MySQL clients)
SELECT * FROM customers;
SELECT * FROM orders;

-- Selecting Static Data
-- Select a static or constant value without accessing any table
SELECT 123 AS static_number;

SELECT 'Hello' AS static_string;

-- Assign a constant value to a column in a query
SELECT
    id,
    first_name,
    'New Customer' AS customer_type
FROM customers;


-----------------------------------------------------------PRACTICE------------------------------------------------------------------

# 🟢 Level 1 — Basic SELECT

### 1. Retrieve all columns from the customers table

```sql
SELECT *
FROM customers;
```

---

### 2. Retrieve first_name and country

```sql
SELECT first_name, country
FROM customers;
```

---

### 3. Retrieve first_name and score

```sql
SELECT first_name, score
FROM customers;
```

---

### 4. Retrieve all columns from orders

```sql
SELECT *
FROM orders;
```

---

### 5. Retrieve order_id and amount

```sql
SELECT order_id, amount
FROM orders;
```

---

# 🟡 Level 2 — WHERE

### 6. Retrieve customers whose score is greater than 500

```sql
SELECT *
FROM customers
WHERE score > 500;
```

---

### 7. Retrieve customers whose score is not equal to 0

```sql
SELECT *
FROM customers
WHERE score != 0;
```

---

### 8. Retrieve customers from Germany

```sql
SELECT *
FROM customers
WHERE country = 'Germany';
```

---

### 9. Retrieve first_name and country of customers from USA

```sql
SELECT first_name, country
FROM customers
WHERE country = 'USA';
```

---

### 10. Retrieve customers whose score is less than 300

```sql
SELECT *
FROM customers
WHERE score < 300;
```

---

# 🟠 Level 3 — ORDER BY

### 11. Retrieve all customers sorted by score descending

```sql
SELECT *
FROM customers
ORDER BY score DESC;
```

---

### 12. Retrieve all customers sorted by score ascending

```sql
SELECT *
FROM customers
ORDER BY score ASC;
```

---

### 13. Retrieve customers sorted by country alphabetically

```sql
SELECT *
FROM customers
ORDER BY country ASC;
```

---

### 14. Retrieve customers sorted by country then score descending

```sql
SELECT *
FROM customers
ORDER BY country ASC, score DESC;
```

---

### 15. Retrieve customers with score > 0 sorted by highest score

```sql
SELECT *
FROM customers
WHERE score > 0
ORDER BY score DESC;
```

---

# 🔵 Level 4 — DISTINCT

### 16. Retrieve unique countries

```sql
SELECT DISTINCT country
FROM customers;
```

---

### 17. Retrieve unique scores

```sql
SELECT DISTINCT score
FROM customers;
```

---

### 18. Retrieve unique country and score combinations

```sql
SELECT DISTINCT country, score
FROM customers;
```

---

# 🟣 Level 5 — LIMIT

### 19. Retrieve first 5 customers

```sql
SELECT *
FROM customers
LIMIT 5;
```

---

### 20. Retrieve top 3 customers with highest score

```sql
SELECT *
FROM customers
ORDER BY score DESC
LIMIT 3;
```

---

### 21. Retrieve 2 customers with lowest score

```sql
SELECT *
FROM customers
ORDER BY score ASC
LIMIT 2;
```

---

### 22. Retrieve latest 3 orders based on order_date

```sql
SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 3;
```

---

# 🔴 Level 6 — GROUP BY

### 23. Find total score for each country

```sql
SELECT country, SUM(score) AS total_score
FROM customers
GROUP BY country;
```

---

### 24. Find number of customers in each country

```sql
SELECT country, COUNT(*) AS customers_count
FROM customers
GROUP BY country;
```

---

### 25. Find average score for each country

```sql
SELECT country, AVG(score) AS avg_score
FROM customers
GROUP BY country;
```

---

### 26. Find highest score in each country

```sql
SELECT country, MAX(score) AS max_score
FROM customers
GROUP BY country;
```

---

### 27. Find lowest score in each country

```sql
SELECT country, MIN(score) AS min_score
FROM customers
GROUP BY country;
```

---

# 🔴 Level 7 — HAVING

### 28. Find countries where average score > 400

```sql
SELECT country, AVG(score) AS avg_score
FROM customers
GROUP BY country
HAVING AVG(score) > 400;
```

---

### 29. Find countries where total score > 2000

```sql
SELECT country, SUM(score) AS total_score
FROM customers
GROUP BY country
HAVING SUM(score) > 2000;
```

---

### 30. Find countries with at least 2 customers

```sql
SELECT country, COUNT(*) AS customers_count
FROM customers
GROUP BY country
HAVING COUNT(*) >= 2;
```

---

### 31. Find countries where average score > 500 considering only customers with score ≠ 0

```sql
SELECT country, AVG(score) AS avg_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 500;
```

---

# ⭐ Final Combined Problems

### 32. Countries with average score > 400 considering score > 0 and sorted by highest average score

```sql
SELECT country, AVG(score) AS avg_score
FROM customers
WHERE score > 0
GROUP BY country
HAVING AVG(score) > 400
ORDER BY avg_score DESC;
```

---

### 33. Top 5 customers with highest score

```sql
SELECT first_name, country, score
FROM customers
ORDER BY score DESC
LIMIT 5;
```

---

### 34. Countries with at least 2 customers and show total customers

```sql
SELECT country, COUNT(*) AS customers_count
FROM customers
GROUP BY country
HAVING COUNT(*) >= 2;
```

---

### 35. Top 2 customers with highest score from Germany

```sql
SELECT *
FROM customers
WHERE country = 'Germany'
ORDER BY score DESC
LIMIT 2;
```

---

