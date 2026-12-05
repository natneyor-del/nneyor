/*********************************************************************************************
Script:   EC_IT143_6.2_fwf_s5_xx.sql
Purpose:  Step 5 - Create user-defined scalar function ufn_get_last_name
Author:   Nathaniel
Created:  2026-11-28
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

USE EC_IT143_DA;
GO
CREATE OR ALTER FUNCTION dbo.ufn_get_last_name (@contact_name VARCHAR(200))
RETURNS VARCHAR(100)
AS
BEGIN
    DECLARE @clean VARCHAR(200) = LTRIM(RTRIM(@contact_name));

    -- No space means there is no last name
    IF CHARINDEX(' ', @clean) = 0
        RETURN NULL;

    -- Characters after the last space (found by looking at the reversed text)
    RETURN RIGHT(@clean, CHARINDEX(' ', REVERSE(@clean)) - 1);
END;
GO
