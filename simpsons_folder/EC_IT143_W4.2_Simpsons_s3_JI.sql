SELECT
     Member_Name
   , SUM(Debit) AS total_spent
FROM dbo.FBS_Viza_Costmo
GROUP BY
      Member_Name;