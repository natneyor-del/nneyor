/*********************************************************************************************
Script:   EC_IT143_6.2_fwt_by_s5_nn.sql
Purpose:  Step 5 - Test that the trigger worked
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

USE [EC_IT143_DA database];
GO
SELECT CustomerID, ContactName, last_modified, last_modified_by FROM dbo.t_w3_schools_customers WHERE CustomerID = 3;

UPDATE dbo.t_w3_schools_customers
SET    City = City
WHERE  CustomerID = 3;

-- Both columns should now be filled: date from trigger 1, user from trigger 2
SELECT CustomerID, ContactName, last_modified, last_modified_by FROM dbo.t_w3_schools_customers WHERE CustomerID = 3;
GO

CREATE OR ALTER TRIGGER dbo.trg_customers_last_modified_by
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;   -- stop the two triggers from firing each other

    UPDATE c
    SET    c.last_modified_by = SUSER_NAME()
    FROM   dbo.t_w3_schools_customers AS c
           INNER JOIN inserted AS i
                   ON i.CustomerID = c.CustomerID;
END;
GO