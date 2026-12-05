/*********************************************************************************************
Script:   EC_IT143_6.2_fwf_s5_nn.sql
Purpose:  Step 5 - Create user-defined scalar function ufn_get_first_name
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

USE [EC_IT143_DA database];
GO
CREATE OR ALTER FUNCTION dbo.ufn_get_first_name (@contact_name VARCHAR(200))
RETURNS VARCHAR(100)
AS
BEGIN
    -- Trim spaces so ' Ana Trujillo' still works
    DECLARE @clean VARCHAR(200) = LTRIM(RTRIM(@contact_name));

    -- Everything before the first space; adding ' ' handles names with no space
    RETURN LEFT(@clean, CHARINDEX(' ', @clean + ' ') - 1);
END;
GO


