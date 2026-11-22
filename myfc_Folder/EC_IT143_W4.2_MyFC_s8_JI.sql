CREATE PROCEDURE dbo.sup_myfc_position_load
AS

BEGIN
  
    TRUNCATE TABLE dbo.t_myfc_position;

    INSERT INTO dbo.t_myfc_position
    SELECT
          v.p_name
        , v.total_players
    FROM dbo.v_myfc_position_load AS v;

    SELECT *
    FROM dbo.t_myfc_position;

END;
GO
