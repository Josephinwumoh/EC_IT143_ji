CREATE PROCEDURE dbo.usp_simpsons_spending_load
AS

BEGIN
     
     TRUNCATE TABLE dbo.t_simpsons_spending;

     INSERT INTO dbo.t_simpsons_spending
     SELECT
           v.Member_Name
        ,  v.total_spent
     FROM dbo.v_simpsons_spending_load AS v;

     SELECT *
     FROM dbo.t_simpsons_spending;

END;
GO