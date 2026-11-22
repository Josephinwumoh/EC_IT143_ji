DROP TABLE IF EXISTS dbo.t_myfc_position;
GO

CREATE TABLE dbo.t_myfc_position
(
     p_name VARCHAR(50) NOT NULL
  ,  total_players INT NOT NULL

  CONSTRAINT pk_t_myfc_position
      PRIMARY KEY CLUSTERED (p_name ASC)

);
GO