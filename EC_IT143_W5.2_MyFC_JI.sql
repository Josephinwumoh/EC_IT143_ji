/*************
Name: Joseph Inwumoh
Assignment: W5.2
Dataset: MyFC
*/

---------------------
-- Question 1
-- Author: Joseph Inwumoh
-- Which soccer position has the highest number of players?
---------------------

SELECT
    p.p_name,
    COUNT(*) AS total_players
FROM dbo.tblPlayerDim pd
INNER JOIN dbo.tblPositionDim p
    ON pd.p_id = p.p_id
GROUP BY p.p_name
ORDER BY total_players DESC;

SELECT
    t.t_code,
    SUM(f.mtd_salary) AS total_salary
FROM dbo.tblPlayerFact f
INNER JOIN dbo.tblPlayerDim p
    ON f.pl_id = p.pl_id
INNER JOIN dbo.tblTeamDim t
    ON p.t_id =t.t_id
GROUP BY t.t_code
ORDER BY total_salary DESC;


-----------------------
-- Question: 2
-- Author: Joseph Inwumoh
-- Which team has the highest total monthly salary expense?
-----------------------

SELECT
     t.t_code,
     SUM(f.mtd_salary) AS total_salary
FROM dbo.tblPlayerFact f
INNER JOIN dbo.tblPlayerDim p
    ON f.pl_id = p.pl_id
INNER JOIN dbo.tblTeamDim t
    ON p.t_id = t.t_id
GROUP BY t.t_code
ORDER BY total_salary DESC;


-----------------------
-- Question: 3
-- Author: Joseph Inwumoh
-- How many players are assigned to each team?
-----------------------


SELECT
     t.t_code,
     COUNT(*) AS player_count
FROM dbo.tblPlayerDim p
INNER JOIN dbo.tblTeamDim t
     ON p.t_id = t.t_id
GROUP BY t.t_code
ORDER BY player_count DESC;


-------------------------
-- Question: 4
-- Author: Bandha Elijah
-- How many players play each position on each team?


SELECT
     t.t_code,
     pos.p_name,
     COUNT(*) AS total_players
FROM dbo.tblPlayerDim p
INNER JOIN dbo.tblTeamDim t
     ON p.t_id = t.t_id
INNER JOIN dbo.tblPositionDim pos
     ON p.p_id = pos.p_id
GROUP BY
    t.t_code,
    pos.p_name
ORDER BY
    t.t_code,
    pos.p_name;
