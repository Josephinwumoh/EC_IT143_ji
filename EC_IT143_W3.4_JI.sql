/**************
***************
Question 8
Author: Joseph Inwumoh

Can you create a list of tables in AdventureWorks that
contain
foreign key relationships to the Product table using SQL
Server
Information Schema Views?
********************
******/

SELECT
    kcu.table_schema,
    kcu.table_name,
    kcu.column_name
FROM information_schema.REFERENTIAL_CONSTRAINTS RC
INNER JOIN INFORMATION_SCHEMA.KEY_COLUMN_USAGE kcu
    ON RC.CONSTRAINT_NAME = kcu.CONSTRAINT_NAME
WHERE kcu.COLUMN_NAME = 'ProductID'
ORDER BY
    kcu.TABLE_SCHEMA,
    kcu.TABLE_NAME;


/*********
Question 7
Author: Francesco Foresta

Which tables are available in the
HumanResources schema?
*********/

SELECT
    table_schema,
    table_name,
    table_type
FROM information_schema.tables
WHERE table_schema = 'HumanResources'
ORDER BY table_name;

/***************
Question 1
Author: Boluwatife Ajayi

Which products have a red color?
****************/

SELECT
     NAME,
     color
FROM Production.Product
WHERE Color = 'Red';

/**************
Question 2
Author: Emojong Jovan

How many sales territories are available
in the database?
***************/

SELECT
    COUNT(*) AS TotalSalesTerritories
FROM Sales.SalesTerritory;

/**************
Question 3
Author: Boluwatife Ajayi

Which employees are listed in AdventureWorks?
Show each employee's full name, job title,
and hire date.
**************/

SELECT
    p.FirstName,
    p.LastName,
    e.JobTitle,
    e.HireDate
FROM HumanResources.Employee e
INNER JOIN Person.Person p
     ON e.BusinessEntityID = p.BusinessEntityID
ORDER BY p.LastName;

/*************
Question 4
Author: Boluwatife Ajayi

Which products belong to the Clothing category? 
Show the product names, 
list prices, and product subcategories.
*************/

SELECT
    p.Name AS ProductName,
    p.ListPrice,
    ps.Name AS ProductSubcategory,
    pc.Name AS ProductCategory
FROM Production.Product p
INNER JOIN Production.ProductSubcategory ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
INNER JOIN Production.ProductCategory pc
    ON ps.ProductCategoryID = pc.ProductCategoryID
WHERE pc.Name = 'Clothing'
ORDER BY p.Name;

/**************
Question 5
Author: Boluwatife Ajayi

For orders placed during 2013, which territories generated
the highest sales? Show territory name,
numbers of orders,
and total sales amount.
**************/

SELECT
    st.Name AS TerritoryName,
    COUNT(soh.SalesOrderID) AS NumberOfOrders,
    SUM(soh.TotalDue) AS TotalSalesAmount
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesTerritory st
     ON soh.TerritoryID = st.TerritoryID
WHERE YEAR(soh.OrderDate) = 2013
GROUP BY st.Name
ORDER BY TotalSalesAmount DESC;

/**************
Question 6
Author: Boluwatife Ajayi

For orders placed during 2012,
identify which product categories
contributed the most company sales.
***************/

SELECT
    pc.Name AS ProductCategory,
    SUM(sod.OrderQty) AS TotalUnitsSold,
    SUM(sod.LineTotal) AS TotalRevenue
FROM Sales.SalesOrderDetail sod
INNER JOIN Production.Product p
     ON sod.ProductID = p.ProductID
INNER JOIN Production.ProductSubcategory ps
     ON p.ProductSubcategoryID = ps.ProductSubcategoryID
INNER JOIN Production.ProductCategory pc
     ON ps.ProductCategoryID = pc.ProductCategoryID
INNER JOIN Sales.SalesOrderHeader soh
     ON sod.SalesOrderID = soh.SalesOrderID
WHERE YEAR(soh.OrderDate) = 2012
GROUP BY pc.Name
ORDER BY TotalRevenue DESC;
