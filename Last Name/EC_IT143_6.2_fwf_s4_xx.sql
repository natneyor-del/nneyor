/*********************************************************************************************
Script:   EC_IT143_6.2_fwf_s4_xx.sql
Purpose:  Step 4 - Research and test a solution
Author:   Nathaniel
Created:  2026-11-28
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

-- Research (replace with the pages you actually used):
--   https://learn.microsoft.com/en-us/sql/t-sql/functions/reverse-transact-sql
--   https://learn.microsoft.com/en-us/sql/t-sql/functions/right-transact-sql
SELECT  v.name_text,
        CASE WHEN CHARINDEX(' ', LTRIM(RTRIM(v.name_text))) = 0 THEN NULL
             ELSE RIGHT(LTRIM(RTRIM(v.name_text)),
                        CHARINDEX(' ', REVERSE(LTRIM(RTRIM(v.name_text)))) - 1)
        END AS last_name_test
FROM (VALUES ('Maria Anders'), ('  Ana Trujillo'), ('Madonna'), ('Jean Claude Van Damme')) AS v(name_text);
GO
