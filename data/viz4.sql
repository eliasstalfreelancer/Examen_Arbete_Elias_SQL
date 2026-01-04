
USE AdventureWorks2025
/*4: Försäljning och antal ordrar per år
Affärsfråga: Hur ser total försäljning och antal ordrar ut per år?
Krav på data:
• Använd tabeller: Sales.SalesOrderHeader
• Visa både total försäljning OCH antal ordrar
• Gruppera per år
• Sortera kronologiskt
Krav på visualisering:
• Typ: Grupperat stapeldiagram (grouped bar chart) ELLER två separata staplar per år
• Titel: "Försäljning och antal ordrar per år"
Krav på insikt:
• Jämför åren - vilket år hade högst försäljning? Ökar både försäljning OCH antal ordrar, eller bara det ena?*/


SELECT YEAR(SalesOrderHeader.OrderDate) as Years,sum(salesOrderHeader.SubTotal) as sales_per_year, COUNT(YEAR(SalesOrderHeader.OrderDate)) as OrdersPerYear from sales.SalesOrderHeader
GROUP BY YEAR(SalesOrderHeader.OrderDate)
ORDER BY Years asc