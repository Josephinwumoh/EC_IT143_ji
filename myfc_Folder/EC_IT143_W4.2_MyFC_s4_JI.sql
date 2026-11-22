DROP VIEW IF EXISTS dbo.v_myfc_position_load;
GO


CREATE VIEW dbo.v_myfc_position_load
AS


SELECT
     p.p_name
    , COUNT(*) AS total_players
FROM dbo.tblPlayerDim AS pd
INNER JOIN dbo.tblPositionDim AS p
     ON pd.p_id = p.p_id
GROUP BY
       p.p_name;

GO