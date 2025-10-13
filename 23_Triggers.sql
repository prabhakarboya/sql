/* ============================================================================== 
   SQL Triggers - MySQL Version
=============================================================================== */

/* Step 1: Create Log Table */
CREATE TABLE Sales.EmployeeLogs
(
    LogID      INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT,
    LogMessage VARCHAR(255),
    LogDate    DATETIME
);

/* Step 2: Create Trigger on Employees Table */
DELIMITER //

CREATE TRIGGER trg_AfterInsertEmployee
AFTER INSERT ON Sales.Employees
FOR EACH ROW
BEGIN
    INSERT INTO Sales.EmployeeLogs (EmployeeID, LogMessage, LogDate)
    VALUES (
        NEW.EmployeeID,
        CONCAT('New Employee Added = ', NEW.EmployeeID),
        NOW()
    );
END;
//

DELIMITER ;

/* Step 3: Insert New Data Into Employees */
INSERT INTO Sales.Employees
(EmployeeID, FirstName, LastName, Department, BirthDate, Gender, Salary, ManagerID)
VALUES (6, 'Maria', 'Doe', 'HR', '1988-01-12', 'F', 80000, 3);

/* Step 4: Check the Logs */
SELECT * FROM Sales.EmployeeLogs;
