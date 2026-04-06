/* ============================================================================== 
   SQL NULL Functions
------------------------------------------------------------------------------- 
   This script highlights essential SQL functions for managing NULL values.
   It demonstrates how to handle NULLs in data aggregation, mathematical operations,
   sorting, and comparisons. These techniques help maintain data integrity 
   and ensure accurate query results.

   Table of Contents:
     1. Handle NULL - Data Aggregation
     2. Handle NULL - Mathematical Operators
     3. Handle NULL - Sorting Data
     4. NULLIF - Division by Zero
     5. IS NULL - IS NOT NULL
     6. LEFT ANTI JOIN
     7. NULLs vs Empty String vs Blank Spaces
=============================================================================== 
*/

/* ============================================================================== 
   HANDLE NULL - DATA AGGREGATION
=============================================================================== */

/* TASK 1: 
   Find the average scores of the customers.
   Uses COALESCE to replace NULL Score with 0.
*/
SELECT
    CustomerID,
    Score,
    COALESCE(Score, 0) AS Score2,
    AVG(Score) OVER () AS AvgScores,
    AVG(COALESCE(Score, 0)) OVER () AS AvgScores2
FROM Sales.Customers;

/* ============================================================================== 
   HANDLE NULL - MATHEMATICAL OPERATORS
=============================================================================== */

/* TASK 2: 
   Display the full name of customers in a single field by merging their
   first and last names, and add 10 bonus points to each customer's score.
*/
SELECT
    CustomerID,
    FirstName,
    LastName,
    CONCAT(FirstName, ' ', COALESCE(LastName, '')) AS FullName,
    Score,
    COALESCE(Score, 0) + 10 AS ScoreWithBonus
FROM Sales.Customers;

/* ============================================================================== 
   HANDLE NULL - SORTING DATA
=============================================================================== */

/* TASK 3: 
   Sort the customers from lowest to highest scores,
   with NULL values appearing last.
*/
SELECT
    CustomerID,
    Score
FROM Sales.Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score;

/* ============================================================================== 
   NULLIF - DIVISION BY ZERO
=============================================================================== */

/* TASK 4: 
   Find the sales price for each order by dividing sales by quantity.
   Uses NULLIF to avoid division by zero.
*/
SELECT
    OrderID,
    Sales,
    Quantity,
    Sales / NULLIF(Quantity, 0) AS Price
FROM Sales.Orders;

/* ============================================================================== 
   IS NULL - IS NOT NULL
=============================================================================== */

/* TASK 5: 
   Identify the customers who have no scores 
*/
SELECT *
FROM Sales.Customers
WHERE Score IS NULL;

/* TASK 6: 
   Identify the customers who have scores 
*/
SELECT *
FROM Sales.Customers
WHERE Score IS NOT NULL;

/* ============================================================================== 
   LEFT ANTI JOIN
=============================================================================== */

/* TASK 7: 
   List all details for customers who have not placed any orders 
*/
SELECT
    c.*,
    o.OrderID
FROM Sales.Customers AS c
LEFT JOIN Sales.Orders AS o
    ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;

/* ============================================================================== 
   NULLs vs EMPTY STRING vs BLANK SPACES
=============================================================================== */

/* TASK 8: 
   Demonstrate differences between NULL, empty strings, and blank spaces 
*/
WITH Orders AS (
    SELECT 1 AS Id, 'A' AS Category UNION ALL
    SELECT 2, NULL UNION ALL
    SELECT 3, '' UNION ALL
    SELECT 4, '  '
)
SELECT 
    *,
    CHAR_LENGTH(Category) AS LenCategory,
    TRIM(Category) AS Policy1,
    NULLIF(TRIM(Category), '') AS Policy2,
    COALESCE(NULLIF(TRIM(Category), ''), 'unknown') AS Policy3
FROM Orders;



=================================================================
          IF NULL
============================================================

`IFNULL()` is a **very commonly used MySQL function** to handle NULL values. It's simpler than `COALESCE()` and is frequently used in **real-world queries and interviews**.

---

# 🧠 What is `IFNULL()`?

**Definition:**
`IFNULL()` returns a **replacement value** if the given expression is NULL.

If the value is **NOT NULL**, it returns the original value.

---

# 🔹 Syntax

```sql
IFNULL(expression, replacement_value)
```

* `expression` → value to check
* `replacement_value` → value to use if NULL

---

# 📌 Example 1 — Basic IFNULL()

```sql
SELECT IFNULL(NULL, 100);
```

## ✅ Output

```text
100
```

Because:

* First value = NULL
* So replacement value (100) is returned.

---

# 📌 Example 2 — Replace NULL Values in Table

Suppose table:

```text
Customers
-------------------------
CustomerID | Score
-------------------------
1           | 80
2           | NULL
3           | 60
```

Query:

```sql
SELECT 
    CustomerID,
    Score,
    IFNULL(Score, 0) AS NewScore
FROM Customers;
```

## ✅ Output

```text
CustomerID | Score | NewScore
1           | 80    | 80
2           | NULL  | 0
3           | 60    | 60
```

✔ Very common real-world use.

---

# 📌 Example 3 — IFNULL with Strings

```sql
SELECT 
    FirstName,
    LastName,
    CONCAT(FirstName, ' ', IFNULL(LastName, '')) AS FullName
FROM Customers;
```

## Why use this?

Without `IFNULL()`:

```text
FullName becomes NULL if LastName is NULL
```

With `IFNULL()`:

```text
LastName becomes empty string → FullName works correctly
```

---

# 📌 Example 4 — IFNULL in Calculations

```sql
SELECT 
    Score,
    IFNULL(Score, 0) + 10 AS BonusScore
FROM Customers;
```

✔ Prevents NULL math errors.

---

# 📌 Example 5 — IFNULL with Aggregates

```sql
SELECT 
    AVG(IFNULL(Score, 0)) AS AvgScore
FROM Customers;
```

Used when you want:

```text
NULL values treated as 0
```

---

# 📌 Example 6 — IFNULL with Price Calculation

```sql
SELECT 
    ProductName,
    Price,
    IFNULL(Discount, 0) AS DiscountValue,
    Price - IFNULL(Discount, 0) AS FinalPrice
FROM Products;
```

Very useful in **e-commerce systems**.

---

# 🆚 IFNULL vs COALESCE (Very Important)

This is a **common interview question**.

| Feature      | IFNULL                | COALESCE        |
| ------------ | --------------------- | --------------- |
| Arguments    | Only 2                | Multiple        |
| SQL Standard | ❌ No (MySQL-specific) | ✅ Yes           |
| Flexibility  | Low                   | High            |
| Performance  | Slightly faster       | Slightly slower |

---

## Example — Difference

### IFNULL

```sql
SELECT IFNULL(NULL, 10);
```

✔ Works

But:

```sql
SELECT IFNULL(NULL, NULL, 10);
```

❌ Error (only 2 arguments allowed)

---

### COALESCE

```sql
SELECT COALESCE(NULL, NULL, 10);
```

✔ Works
Returns:

```text
10
```

---

# 📌 When to Use IFNULL()

Use `IFNULL()` when:

✔ You only need **one replacement value**
✔ You're working only in **MySQL**
✔ You want simple NULL handling

Example:

```sql
IFNULL(score, 0)
```

---

# 📌 When to Use COALESCE()

Use `COALESCE()` when:

✔ Multiple fallback values exist
✔ Writing **standard SQL**
✔ Working across multiple databases

Example:

```sql
COALESCE(phone1, phone2, phone3)
```

---

# ⚠ Common Mistakes

## ❌ Mistake 1 — Forgetting second argument

```sql
SELECT IFNULL(score);
```

❌ Invalid

✔ Correct:

```sql
SELECT IFNULL(score, 0);
```

---

## ❌ Mistake 2 — Using IFNULL in WHERE incorrectly

Wrong:

```sql
WHERE Score = IFNULL(NULL, 0)
```

Better:

```sql
WHERE Score IS NULL
```

---

# 🔥 Real Interview Use Cases

These are very commonly asked:

### Replace NULL scores

```sql
SELECT IFNULL(score, 0)
FROM Students;
```

---

### Replace NULL names

```sql
SELECT IFNULL(name, 'Unknown')
FROM Users;
```

---

### Prevent NULL in math

```sql
SELECT price - IFNULL(discount, 0)
FROM Products;
```

---
