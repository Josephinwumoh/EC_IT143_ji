DROP VIEW IF EXISTS dbo.v_simpsons_spending_load;
GO

CREATE VIEW dbo.v_simpsons_simpsons_spending_load
AS

SELECT
      Member_Name
    , SUM(Debit) AS total_spent
FROM dbo.FBS_Viza_Costmo
GROUP BY
      MEmber_Name;

GO
