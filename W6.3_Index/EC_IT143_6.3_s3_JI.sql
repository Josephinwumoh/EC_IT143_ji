SELECT
     pr.Name,
     pr.Color
FROM Production.Product pr
WHERE pr.Color = 'Black';

CREATE NONCLUSTERED INDEX IX_Product_Color
ON Production.Product(Color);