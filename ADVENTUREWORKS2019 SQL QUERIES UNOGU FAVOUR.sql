USE AdventureWorks2019;
SELECT TOP 5 * FROM Person.Person;
SELECT TOP 5 * FROM Production.Product;
SELECT TOP 5 * FROM Sales.SalesOrderHeader;
SELECT TOP 5 * FROM HumanResources.Employee;
--1. VIEW ALL THE PEOPLE IN THE PESON TABLE
SELECT TOP 10 *
FROM Person.Person;

--2. GET ALL EMPLOYEES AND THEIR JOB TITTLES 
SELECT TOP 10 BusinessEntityID, JobTitle,HireDate
FROM HumanResources.Employee;

--3. SHOW ALL PRODUCT AND THEIR PRICES
SELECT TOP 10 ProductID,Name,ListPrice,StandardCost
FROM Production.Product;

--4. VIEW ALL CUSTOMERS AND THEIR STORE LINK
SELECT TOP 10 CustomerID,PersonID,StoreID,TerritoryID
FROM Sales.Customer;

--5. LIST ALL COUNTRIES IN THE DATABASE
SELECT CountryRegionCode,Name
FROM Person.CountryRegion;

--6. COUNT ALL EMPLOYEES BY DEPARTMENT
SELECT D.Name AS Depatment, COUNT(EDH.BusinessEntityID) AS EmployeeCount
FROM HumanResources.EmployeeDepartmentHistory EDH
JOIN HumanResources.Department D
   ON EDH.DepartmentID = D.DepartmentID
  GROUP BY D.Name
  ORDER BY EmployeeCount DESC;

--7. FIND THE AVERAGE LIST PRICE OF PRODUCTS PER CATEGORY
  SELECT PC.Name AS Category, AVG(P.ListPrice) AS AveragePrice
  FROM Production.Product P
  JOIN Production.ProductSubcategory PS
     ON P.ProductSubcategoryID = PS.ProductSubcategoryID
  JOIN Production.ProductCategory PC
     ON PS.ProductCategoryID = PC.ProductCategoryID
  GROUP BY PC.Name;

--8. GET TOP 5 MOST EXPENSIVE PRODUCT
  SELECT TOP 5 Name, ListPrice
  FROM Production.Product
  ORDER BY ListPrice DESC;

--9. LIST ALL CUSTOMERS WITH THEIR EMAILS
  SELECT P.FirstName, P.LastName, E. EmailAddress
  FROM Person.Person P
  JOIN Person.EmailAddress E
    ON P.BusinessEntityID = E.BusinessEntityID;

--10. FIND PRODUCT DISCONTINUED BEFORE 2013
    SELECT PRODUCTID,Name,DiscontinuedDate
    FROM Production.Product
    WHERE DiscontinuedDate < '2013-01-01';

--11. LIST CUSTOMERS AND THEIR SALES ORDER ID
    SELECT C.CustomerID, P.FirstName, P.LastName,SOH.SalesOrderID,SOH.OrderDate
    FROM Sales.Customer C
    JOIN Person.Person P ON C.PersonID = P.BusinessEntityID
    JOIN Sales.SalesOrderHeader SOH ON C.CustomerID = SOH.CustomerID;

 --12.SHOW EMPLOYEE NAMES, THEIR DEPARTMENTS AND SHIFTS
    SELECT P.FirstName,P.LastName,D.Name AS Department, S.Name AS Shift
    FROM HumanResources.Employee E
    JOIN Person.Person P ON E.BusinessEntityID = P.BusinessEntityID
    JOIN HumanResources.EmployeeDepartmentHistory EDH
          ON E.BusinessEntityID = EDH.BusinessEntityID
    JOIN HumanResources.Department D ON EDH.DepartmentID = D.DepartmentID
    JOIN HumanResources.Shift S ON EDH.ShiftID = S.ShiftID;

 --13.LIST ALL SALES PERSONS AND THEIR TERRIORIES
  SELECT P.FirstName,P.LastName, ST.Name AS Territory
  FROM Sales.SalesPerson SP
  JOIN Person.Person P ON SP.BusinessEntityID = P.BusinessEntityID
  JOIN Sales.SalesTerritory ST ON SP.TerritoryID = ST.TerritoryID;


--14. FIND EACH PRODUCT'S TOTAL QUANTITY SOLD
    SELECT P.Name,SUM(SOD.OrderQty) AS TotalSold
    FROM Sales.SalesOrderDetail SOD
    JOIN Production.Product P ON SOD.ProductID = P.ProductID
    GROUP BY P.Name
    ORDER BY TotalSold DESC;

--15. IDENTITFY CUSTOMERS WITH MORE THAN 5 ORDERS
    SELECT C.CustomerID,COUNT(SOH.SalesOrderID) AS TotalOrders
    FROM Sales.Customer C
    JOIN Sales.SalesOrderHeader SOH ON C.CustomerID = SOH.CustomerID
    GROUP BY C.CustomerID
    HAVING COUNT(SOH.SalesOrderID) > 5;

--16. FIND THE PRODUCT WITH THE HIGHEST PRICE
    SELECT Name,ListPrice
    FROM Production.Product
    WHERE ListPrice = (SELECT MAX(ListPrice) FROM Production.Product);

--17. CACULATE TOTAL SALES AMOUNT PE YEAR
    SELECT YEAR(OrderDate) AS YEAR, SUM(TotalDue) AS TotalSales
    FROM Sales.SalesOrderHeader
    GROUP BY YEAR(OrderDate)
    ORDER BY YEAR;

--18. TOP 3 TERRITORIES BY TOTAL SALES(USING A CTE)
    WITH TerritorySales AS (
    SELECT ST.Name As Territory, SUM(SOH. TotalDue) AS TotalSales
    FROM Sales.SalesOrderHeader SOH
    JOIN Sales.SalesTerritory ST ON SOH.TerritoryID = ST.TerritoryID
    GROUP BY ST.Name
    )
    SELECT TOP 3 *
    FROM TerritorySales
    ORDER BY TotalSales DESC;

--19. RANK EMPLOYEES BY HIRE DATE
SELECT E.BusinessEntityID,P.FirstName, P.LastName,E.HireDate,
      RANK() OVER (ORDER BY e.HireDate ASC) AS HireRank
FROM HumanResources.Employee E
JOIN Person.Person P ON E.BusinessEntityID = P.BusinessEntityID;

--20. GET CUMULATIVE TOTAL SALES BY DATE
    SELECT OrderDate,
    SUM(TotalDue) OVER (ORDER BY OrderDate) AS RunningTotal
    FROM Sales.SalesOrderHeader;

--21. COUNT TOTAL NUMBER OF ORDERS
SELECT COUNT(*) AS TotalOders
FROM Sales.SalesOrderHeader;

--22. FIND ALL SALES MADE IN 2013 
    SELECT SalesOrderID, OrderDate,TotalDue
    FROM Sales.SalesOrderHeader
    WHERE YEAR(OrderDate) =  2013;

--23. LIST CUSTOMER NAMES AND THEIR SALES ORDER IDs
     SELECT C.CustomerID, P. FirstName, P.LastName, SOH.SalesOrderID
     FROM Sales.Customer C
     JOIN Person.Person P ON C.PersonID = P. BusinessEntityID
     JOIN Sales.SalesOrderHeader SOH ON C.CustomerID = SOH.CustomerID;