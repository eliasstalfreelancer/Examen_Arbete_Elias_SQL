USE AdventureWorks2025

/*
 5: Top 10 produkter
Affärsfråga: Vilka 10 produkter genererar mest försäljning?
Krav på data:
• Använd tabeller: Production.Product, Sales.SalesOrderDetail
• Visa endast TOP 10 produkter
• Sortera från högst till lägst försäljning
Krav på visualisering:
• Typ: Horisontellt stapeldiagram (barh)
• Titel: "Top 10 produkter efter försäljning"
• Sortera staplar från högst till lägst (högsta överst)
Krav på insikt:
• Nämn #1 produkten med exakt försäljningsvärde. Vilken kategori dominerar topp 10?*/
select top 10 PRODUCT.Name as productname, sum(SalesOrderDetail.UnitPrice*SalesOrderDetail.OrderQty) as totalsales from Production.Product
join Sales.SalesOrderDetail ON Product.ProductID = SalesOrderDetail.ProductID
GROUP BY PRODUCT.Name
ORDER BY totalsales asc