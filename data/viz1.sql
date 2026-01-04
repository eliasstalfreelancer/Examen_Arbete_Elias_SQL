USE AdventureWorks2025

/* 1: Antal produkter per kategori
Affärsfråga: Hur många produkter finns i varje kategori?
Krav på data:
• Använd tabeller: Production.ProductCategory, Production.ProductSubcategory, Production.Product
• Räkna unika produkter per kategori
Krav på visualisering:
• Typ: Vertikalt stapeldiagram (bar)
• Titel: "Antal produkter per kategori"
Krav på insikt:
• Förklara vilken kategori som har flest/minst produkter.


*/ 


SELECT DISTINCT ProductCategory.Name, COUNT(distinct Product.ProductID) as product_count FROM Production.Product
join Production.ProductSubcategory on Product.ProductSubcategoryID = ProductSubcategory.ProductSubcategoryID
join Production.ProductCategory on ProductCategory.ProductCategoryID = ProductSubcategory.ProductCategoryID
GROUP BY ProductCategory.Name
order by product_count desc
