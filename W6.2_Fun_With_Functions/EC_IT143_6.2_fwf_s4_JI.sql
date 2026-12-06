-- Q: How to extract first name from Contact Name?

-- A: Well, here is your problem...
-- CustomerName = Alejandra Camino -> Alejandra

-- Google Search "How to extract first name from combined name t sql stack overflow"
-- https://stactoverflow.com/questions/5145791/extracting-first-name-and-last-name

SELECT
     t.ContactName
     ,LEFT(t.ContactName,
          CHARINDEX(' ', t.ContactName + ' ') - 1) AS
first_name
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;