USE AdventureWorks2025

/*
6: Försäljning och antal kunder per region
Affärsfråga: Hur skiljer sig försäljningen mellan olika regioner, och hur många unika kunder har varje region?
Krav på data:
• Använd tabeller: Sales.SalesTerritory, Sales.SalesOrderHeader, Sales.Customer
• Visa total försäljning OCH antal unika kunder per region
Sortera från högst till lägst försäljning
Krav på visualisering:
• Typ: Grupperat stapeldiagram (grouped bar) med två staplar per region
•Titel: "Försäljning och antal kunder per region"
• En stapel för försäljning, en stapel för antal kunder
• Sortera regioner från högst försäljning
Krav på insikt:
• Vilken region är starkast/svagast? Jämför: Har regionen med högst försäljning också flest kunder, eller har de färre kunder med högre ordervärde? Vad betyder det?
*/


SELECT  SalesTerritory.name as country, SalesTerritory.CountryRegionCode , COUNT(DISTINCT Customer.CustomerID) as uniqe_customers, sum(SalesOrderHeader.subtotal) as country_sales from sales.SalesTerritory
join sales.SalesOrderHeader on SalesOrderHeader.TerritoryID = SalesTerritory.TerritoryID
join sales.Customer on SalesOrderHeader.CustomerID = Customer.CustomerID 
where PersonID > 0
GROUP BY SalesTerritory.name,  SalesTerritory.CountryRegionCode
order by country_sales desc
