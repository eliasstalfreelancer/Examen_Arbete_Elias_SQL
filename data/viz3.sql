USE AdventureWorks2025
/*3: Försäljningstrend över tid
Affärsfråga: Hur har försäljningen utvecklats över tid?
Krav på data:
• Använd tabeller: Sales.SalesOrderHeader
• Aggregera per månad (minst 12 månader data)
• Sortera kronologiskt (äldst först)
Krav på visualisering:
• Typ: Linjediagram (line plot)
• Titel: "Försäljningstrend per månad"
• Visa tydlig tidslinje på X-axeln
Krav på insikt:
• Beskriv trenden - ökar den, minskar den, är den säsongsberoende? Nämn högsta och lägsta månaden.*/


 
SELECT year(SalesOrderHeader.OrderDate) as years,MONTH(SalesOrderHeader.OrderDate)as monthdate,COUNT(MONTH(SalesOrderHeader.OrderDate)) as monthlysales_nr from sales.SalesOrderHeader
GROUP BY year(SalesOrderHeader.OrderDate),MONTH(SalesOrderHeader.OrderDate)
ORDER BY years,monthdate asc
