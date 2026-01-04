USE AdventureWorks2025
/*2: Försäljning per produktkategori
Affärsfråga: Vilka produktkategorier genererar mest intäkter?
Krav på data:
• Använd tabeller: Production.ProductCategory, Production.ProductSubcategory, Production.Product, Sales.SalesOrderDetail
• Sortera från högst till lägst försäljning
Krav på visualisering:
• Typ: Horisontellt stapeldiagram (barh)
• Titel: "Total försäljning per produktkategori"
• Sortera staplar från högst till lägst (högsta överst)
Krav på insikt:
• Förklara vilken kategori som är störst och minst, med exakta siffror.*/

SELECT ProductCategory.Name, SUM(SalesOrderDetail.UnitPrice*SalesOrderDetail.OrderQty) as Omsättning FROM Production.ProductCategory
JOIN Production.ProductSubcategory on ProductCategory.ProductCategoryID = ProductSubcategory.ProductCategoryID
join Production.Product on Product.ProductSubcategoryID = ProductSubcategory.ProductSubcategoryID
join Sales.SalesOrderDetail on Product.ProductID = SalesOrderDetail.ProductID
GROUP BY ProductCategory.Name
ORDER BY Omsättning asc
