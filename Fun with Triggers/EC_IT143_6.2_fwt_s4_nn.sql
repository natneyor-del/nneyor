/*********************************************************************************************
Script:   EC_IT143_6.2_fwt_s4_nn.sql
Purpose:  Step 4 - Create after-update trigger trg_customers_last_modified_date
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

USE [EC_IT143_DA database];
GO
CREATE OR ALTER TRIGGER dbo.trg_customers_last_modified_date
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- 'inserted' holds the new version of every row that was just updated
    UPDATE c
    SET    c.last_modified = GETDATE()
    FROM   dbo.t_w3_schools_customers AS c
           INNER JOIN inserted AS i
                   ON i.CustomerID = c.CustomerID;
END;
GO

CREATE OR ALTER TRIGGER dbo.trg_customers_last_modified_date
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;   -- stop the two triggers from firing each other

    UPDATE c
    SET    c.last_modified = GETDATE()
    FROM   dbo.t_w3_schools_customers AS c
           INNER JOIN inserted AS i
                   ON i.CustomerID = c.CustomerID;
END;
GO