/**********************************************************************************
NAME:    EC_IT143_W5.2_MyFC_nn.sql
PURPOSE: Answer four questions about the MyFC data set (tblPlayerFact, tblPlayerDim,
         tblTeamDim, tblPositionDim) using SQL.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------
1.0     11/26/2026   NATHANIEL     1. Built this script for EC IT143 W5.2

RUNTIME:
0m 0s   (update with the actual run time shown in SSMS)

NOTES:
This script answers four questions about the MyFC data set. Q1, Q2, and Q3 were
written by me; Q4 is a student-authored question (Blessing Effiong). Each question is
followed by a short answer plan and the query that answers it. Tables used:
  dbo.tblPlayerFact   (as_of_date, pl_id, mtd_salary)
  dbo.tblPlayerDim    (pl_id, l_name, f_name, pl_name, t_id, p_id, pl_num)
  dbo.tblTeamDim      (t_id, t_code)
  dbo.tblPositionDim  (p_id, p_code, p_name, p_target)
DateDim was not needed: as_of_date in tblPlayerFact already holds each month's date.

**********************************************************************************/

USE MyFC;
GO


-- Q1: What is the total salary paid for each team in each month?
--     Question author: Nathaniel
-- A1: Join the salary facts to the player dimension (to find each player's team)
--     and then to the team dimension (for the team code). Group by team and
--     month, and add up mtd_salary. as_of_date holds one date per month.

SELECT   t.t_code                    AS team_code,
         YEAR(f.as_of_date)          AS salary_year,
         MONTH(f.as_of_date)         AS salary_month,
         SUM(f.mtd_salary)           AS total_salary
FROM     dbo.tblPlayerFact f
JOIN     dbo.tblPlayerDim  pl ON pl.pl_id = f.pl_id
JOIN     dbo.tblTeamDim    t  ON t.t_id   = pl.t_id
GROUP BY t.t_code, YEAR(f.as_of_date), MONTH(f.as_of_date)
ORDER BY t.t_code, salary_year, salary_month;
GO


-- Q2: How many players does each team have at each position compared with the
--     position target?
--     Question author: Nathaniel
-- A2: Start with every team and position combination (CROSS JOIN) so a position
--     with zero players still shows up. LEFT JOIN the players to count them, then
--     compare with p_target. A negative difference means the team is under target;
--     a positive one means it is over. The target is applied to each team.

SELECT   t.t_code                              AS team_code,
         p.p_name                              AS position_name,
         COUNT(pl.pl_id)                       AS player_count,
         p.p_target                            AS position_target,
         COUNT(pl.pl_id) - p.p_target          AS difference_from_target
FROM     dbo.tblTeamDim t
CROSS JOIN dbo.tblPositionDim p
LEFT JOIN  dbo.tblPlayerDim pl
       ON  pl.t_id = t.t_id
      AND  pl.p_id = p.p_id
GROUP BY t.t_code, p.p_name, p.p_target
ORDER BY t.t_code, p.p_name;
GO


-- Q3: Which five players earned the highest salary in the most recent month?
--     Question author: Nathaniel
-- A3: Find the latest as_of_date in tblPlayerFact, keep only that month's rows,
--     join to the player and team dimensions for names, and show the five highest
--     mtd_salary values. Add WITH TIES after TOP 5 to include anyone tied for fifth.

SELECT TOP 5
         pl.pl_name                  AS player_name,
         t.t_code                    AS team_code,
         f.as_of_date                AS salary_month,
         f.mtd_salary                AS salary
FROM     dbo.tblPlayerFact f
JOIN     dbo.tblPlayerDim  pl ON pl.pl_id = f.pl_id
JOIN     dbo.tblTeamDim    t  ON t.t_id   = pl.t_id
WHERE    f.as_of_date = (SELECT MAX(as_of_date) FROM dbo.tblPlayerFact)
ORDER BY f.mtd_salary DESC;
GO


-- Q4: For each player position (p_name), how many distinct players are currently on
--     the roster, and what is their total and average monthly salary (mtd_salary)?
--     Question author: <Blessing Effiong>
-- A4: "Currently" is treated as the most recent as_of_date in tblPlayerFact. Join the
--     salary facts to the player dimension and then to the position dimension, keep
--     only the latest month, and group by position. COUNT(DISTINCT pl_id) counts each
--     player once, SUM gives the total salary, and AVG (on a decimal cast so it is not
--     rounded down) gives the average salary per player.

SELECT   p.p_name                                         AS position_name,
         COUNT(DISTINCT pl.pl_id)                         AS player_count,
         SUM(f.mtd_salary)                                AS total_monthly_salary,
         AVG(CAST(f.mtd_salary AS DECIMAL(12,2)))         AS average_monthly_salary
FROM     dbo.tblPlayerFact f
JOIN     dbo.tblPlayerDim  pl ON pl.pl_id = f.pl_id
JOIN     dbo.tblPositionDim p ON p.p_id   = pl.p_id
WHERE    f.as_of_date = (SELECT MAX(as_of_date) FROM dbo.tblPlayerFact)
GROUP BY p.p_name
ORDER BY p.p_name;
GO