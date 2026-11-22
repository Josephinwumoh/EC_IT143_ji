SELECT
     v.Member_Name
   , v.total_spent
INTO dbo.t_simpsons_spending
FROM dbo.v_simpsons_spending_load AS v;