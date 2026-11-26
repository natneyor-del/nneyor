/**********************************************************************************
NAME:    EC_IT143_W5.2_Simpsons_nn.sql
PURPOSE: Answer four questions about the Simpsons data set (Family_Data,
         FBS_Viza_Costmo, Planet_Express) using SQL.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------
1.0     11/24/2026   NATHANIEL     1. Built this script for EC IT143 W5.2

RUNTIME:
0m 0s   (update with the actual run time shown in SSMS)

NOTES:
This script answers four questions about the Simpsons data set. Q1 was written
by Andre Paul Rangi ; Q2, Q3, and Q4 were written by me. Each question is followed by
a short answer plan and the query that answers it. Tables used:
  dbo.Family_Data      (Member_ID, Name, First_Name, ..., Department, ...)
  dbo.FBS_Viza_Costmo  (Status, Date, Description, Debit, Credit, Member_Name)
  dbo.Planet_Express   (Date, Description, Card_Member, Account, Amount, Category)

**********************************************************************************/

USE Simpsons;
GO


-- Q1: Which employee department has the most employees in the Family_Data table?
--     Question author: <Andre Paul Rangi>
-- A1: Group Family_Data by Department and count the rows. WITH TIES keeps every
--     department that shares the highest count so a tie is not hidden. Family_Data
--     has only 2 rows (Sector 7-G and Simpsons Family, 1 employee each), so the
--     answer is a tie.

SELECT TOP 1 WITH TIES
       Department,
       COUNT(*) AS employee_count
FROM   dbo.Family_Data
GROUP BY Department
ORDER BY COUNT(*) DESC;
GO


-- Q2: How much has each family member spent in total on the FBS_Viza_Costmo card?
--     Question author: Nathaniel
-- A2: Group FBS_Viza_Costmo by Member_Name and add up the Debit column. Debit is
--     treated as money spent, and Credit (payments or refunds) is ignored. SUM
--     skips NULL values, and CAST tidies the decimals for display.

SELECT   Member_Name,
         CAST(SUM(Debit) AS DECIMAL(12,2)) AS total_spent
FROM     dbo.FBS_Viza_Costmo
GROUP BY Member_Name
ORDER BY total_spent DESC;
GO


-- Q3: Which spending categories have the highest total on the Planet_Express card?
--     Question author: Nathaniel
-- A3: Group Planet_Express by Category and add up the Amount column, sorted from
--     highest to lowest total so the top categories appear first. Add TOP 5 after
--     SELECT if a shorter list is wanted.

SELECT   Category,
         CAST(SUM(Amount) AS DECIMAL(12,2)) AS category_total
FROM     dbo.Planet_Express
GROUP BY Category
ORDER BY category_total DESC;
GO


-- Q4: In which months did each family member make the most card transactions
--     across both cards?
--     Question author: Nathaniel
-- A4: Stack both card tables with UNION ALL so every transaction is kept (names are
--     upper-cased so both cards match). Count transactions per member per year and
--     month, then use RANK() to keep each member's busiest month(s). Ties show all
--     tied months, and every row counts as a transaction (debits and credits).

WITH all_transactions AS (
    SELECT UPPER(Member_Name) AS member_name,
           [Date]             AS txn_date
    FROM   dbo.FBS_Viza_Costmo

    UNION ALL

    SELECT UPPER(Card_Member),
           [Date]
    FROM   dbo.Planet_Express
),
monthly_counts AS (
    SELECT   member_name,
             YEAR(txn_date)  AS txn_year,
             MONTH(txn_date) AS txn_month,
             COUNT(*)        AS txn_count
    FROM     all_transactions
    GROUP BY member_name, YEAR(txn_date), MONTH(txn_date)
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY member_name
                        ORDER BY txn_count DESC) AS rnk
    FROM   monthly_counts
)
SELECT member_name,
       txn_year,
       txn_month,
       txn_count
FROM   ranked
WHERE  rnk = 1
ORDER BY member_name, txn_year, txn_month;
GO