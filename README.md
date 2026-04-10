# Examen arbete Elias SQL 
## Fråge sättning för Försäljningsanalys (Fick Betyg G)

INLÄMNINGSUPPGIFT: 
AdventureWorks - Försäljningsanalys


UPPGIFTSBESKRIVNING:
Du ska analysera AdventureWorks-databasen genom att:

• Hämta data från SQL Server med Python, du har full frihet att välja var bearbetningen sker.
• Skapa visualiseringar som besvarar affärsfrågor
• Presentera resultat i ett Jupyter Notebook

Leverans: GitHub-repo med Jupyter Notebook (.ipynb)


Obligatoriska visualiseringar för G:
Du ska skapa 7 visualiseringar som besvarar affärsfrågor och visar olika aspekter av data:


1: Antal produkter per kategori
Affärsfråga: Hur många produkter finns i varje kategori?
Krav på data:
• Använd tabeller: Production.ProductCategory, Production.ProductSubcategory, Production.Product
• Räkna unika produkter per kategori
Krav på visualisering:
• Typ: Vertikalt stapeldiagram (bar)
• Titel: "Antal produkter per kategori"
Krav på insikt:
• Förklara vilken kategori som har flest/minst produkter.


2: Försäljning per produktkategori
Affärsfråga: Vilka produktkategorier genererar mest intäkter?
Krav på data:
• Använd tabeller: Production.ProductCategory, Production.ProductSubcategory, Production.Product, Sales.SalesOrderDetail
• Sortera från högst till lägst försäljning
Krav på visualisering:
• Typ: Horisontellt stapeldiagram (barh)
• Titel: "Total försäljning per produktkategori"
• Sortera staplar från högst till lägst (högsta överst)
Krav på insikt:
• Förklara vilken kategori som är störst och minst, med exakta siffror.


3: Försäljningstrend över tid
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
• Beskriv trenden - ökar den, minskar den, är den säsongsberoende? Nämn högsta och lägsta månaden.


4: Försäljning och antal ordrar per år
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
• Jämför åren - vilket år hade högst försäljning? Ökar både försäljning OCH antal ordrar, eller bara det ena?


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
• Nämn #1 produkten med exakt försäljningsvärde. Vilken kategori dominerar topp 10?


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


7: Genomsnittligt ordervärde per region och kundtyp
Affärsfråga: Vilka regioner har högst/lägst genomsnittligt ordervärde, och skiljer det sig mellan individuella kunder och företagskunder?
Krav på data:
• Använd tabeller: Sales.SalesTerritory, Sales.SalesOrderHeader, Sales.Customer, Sales.Store
• Beräkna: Total försäljning / Antal ordrar per region
• Dela upp på kundtyp: Store (företag) vs Individual (privatperson)
• Sortera från högst till lägst genomsnitt
Krav på visualisering:
• Typ: Grupperat stapeldiagram (grouped bar)
• Titel: "Genomsnittligt ordervärde per region och kundtyp"
• Två staplar per region: en för Store, en för Individual
• Sortera regioner från högst genomsnitt (totalt)
Krav på insikt:
• Jämför Store vs Individual - vilken grupp har högre ordervärde? Skiljer det sig mellan regioner? Vad kan förklara skillnaderna? Vilken region + kundtyp-kombination har högst ordervärde?

