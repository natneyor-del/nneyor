/*********************************************************************************************
Script:   EC_IT143_W6.3_missing_index_analysis.sql
Purpose:  Generate slow queries on unindexed character columns, review the execution plan,
          note the estimated subtree cost, then create the recommended index and re-test.
Author:   Nathaniel
Created:  2026-12-4
Database: AdventureWorks2022

HOW TO USE THIS SCRIPT (do each query block one at a time):
  1. Turn on the Actual Execution Plan  (Ctrl+M, or Query > Include Actual Execution Plan).
  2. Run the BEFORE query. On the Execution Plan tab, note the green "Missing Index" message,
     and hover over the SELECT icon to write down the Estimated Subtree Cost.
  3. Right-click the missing index message > Missing Index Details. Compare it with the
     CREATE INDEX statement below and use the columns SSMS recommends.
  4. Run the CREATE INDEX block, then run the AFTER query and write down the new cost.
*********************************************************************************************/

USE AdventureWorks2022;  
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

/*********************************************************************************************
QUERY 1 - Person.Address filtered on City (character column, not the leading index key)
*********************************************************************************************/

-- 1A. BEFORE the index
SELECT  pa.AddressID,
        pa.AddressLine1,
        pa.City,
        pa.PostalCode
FROM    Person.Address AS pa
WHERE   pa.City = 'Bothell';
GO
-- Estimated Subtree Cost BEFORE: 0.180413

-- 1B. Create the index (replace the columns with what SSMS recommends if they differ)
CREATE NONCLUSTERED INDEX IX_Address_City_W63
ON Person.Address (City)
INCLUDE (AddressLine1, PostalCode);
GO

-- 1C. AFTER the index (same query)
SELECT  pa.AddressID,
        pa.AddressLine1,
        pa.City,
        pa.PostalCode
FROM    Person.Address AS pa
WHERE   pa.City = 'Bothell';
GO
-- Estimated Subtree Cost AFTER: 0.0032923 (expect an Index Seek instead of a scan)

/*********************************************************************************************
QUERY 2 - Sales.SalesOrderDetail filtered on CarrierTrackingNumber (a second table)
*********************************************************************************************/

-- 2A. BEFORE the index
SELECT  sod.SalesOrderID,
        sod.SalesOrderDetailID,
        sod.CarrierTrackingNumber,
        sod.OrderQty,
        sod.UnitPrice
FROM    Sales.SalesOrderDetail AS sod
WHERE   sod.CarrierTrackingNumber = '4911-403C-98';
GO
-- Estimated Subtree Cost BEFORE: 1.04932

-- 2B. Create the index (match the SSMS recommendation)
CREATE NONCLUSTERED INDEX IX_SalesOrderDetail_CarrierTrackingNumber_W63
ON Sales.SalesOrderDetail (CarrierTrackingNumber)
INCLUDE (OrderQty, UnitPrice);
GO

-- 2C. AFTER the index (same query)
SELECT  sod.SalesOrderID,
        sod.SalesOrderDetailID,
        sod.CarrierTrackingNumber,
        sod.OrderQty,
        sod.UnitPrice
FROM    Sales.SalesOrderDetail AS sod
WHERE   sod.CarrierTrackingNumber = '4911-403C-98';
GO
-- Estimated Subtree Cost AFTER: 0.0032905

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO

/*********************************************************************************************
OPTIONAL CLEANUP - run only if you want to remove the practice indexes afterward
*********************************************************************************************/
-- DROP INDEX IX_Address_City_W63 ON Person.Address;
-- DROP INDEX IX_SalesOrderDetail_CarrierTrackingNumber_W63 ON Sales.SalesOrderDetail;
-- GO




   

