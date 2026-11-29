/***********
Name: Joseph Inwumoh
Assignment: W5.2
Dataset: Simpsons
*/


-----------------
-- Question: 1
-- Author: Joseph Inwumoh
-- Which family member spent the most money?
-----------------

SELECT
     Member_Name,
     SUM(Debit) AS total_spent
FROM dbo.FBS_Viza_Costmo
GROUP BY Member_Name
ORDER BY total_spent DESC;

---------------
-- Question: 2
-- Author: Josph Inwumoh
-- What is the total debit and credit activity for each member?
---------------

SELECT
    Member_Name,
    SUM(Debit) AS total_debit,
    SUM(Credit) AS total_credit
FROM dbo.FBS_Viza_Costmo
GROUP BY Member_Name
ORDER BY Member_Name;

---------------
-- Question: 3
-- Author: Joseph Inwumoh
-- Which family members have the greatest number of transactions?
---------------

SELECT
     Member_Name,
     COUNT(*) AS transaction_count
FROM dbo.FBS_Viza_Costmo
GROUP BY Member_Name
ORDER BY transaction_count DESC;

---------------
-- Question: 4
-- Author: Andre Paul Rangi
-- Which spending category has the highest total amount?
---------------

SELECT
     Category,
     SUM(Amount) AS total_amount
FROM dbo.Planet_Express
GROUP BY Category
ORDER BY total_amount DESC;
