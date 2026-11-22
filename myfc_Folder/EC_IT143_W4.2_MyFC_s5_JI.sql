SELECT
      v.p_name
     , v.total_players
INTO dbo.t_myfc_position
FROM dbo.v_myfc_position_load AS v;