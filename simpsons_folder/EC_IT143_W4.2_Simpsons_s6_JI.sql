DROP TABLE IF EXISTS dbo.t_simpsons_spending;
GO

CREATE TABLE dbo.t_simpsons_spending
(
      Member_Name VARCHAR(100) NOT NULL
   ,  total_spent MONEY NOT NULL

   CONSTRAINT PK_t_simpsons_spending
       PRIMARY KEY CLUSTERED (Member_Name ASC)

);
GO