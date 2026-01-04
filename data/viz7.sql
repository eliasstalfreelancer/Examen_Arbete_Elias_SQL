USE AdventureWorks2025

/*
    7: Genomsnittligt ordervärde per region ocustomerh kundtyp
    Affärsfråga: Vilka regioner har högst/lägst genomsnittligt ordervärde, ocustomerh skiljer det sig mellan individuella kunder ocustomerh företagskunder?
    Krav på data:
    • Använd tabeller: Sales.SalesTerritory, Sales.SalesOrderHeader, Sales.Customer, Sales.Store
    • Beräkna: Total försäljning / Antal ordrar per region
    • Dela upp på kundtyp: Store (företag) vs Individual (privatperson)
    • Sortera från högst till lägst genomsnitt
    Krav på visualisering:
    • Typ: Grupperat stapeldiagram (grouped bar)
    • Titel: "Genomsnittligt ordervärde per region ocustomerh kundtyp"
    • Två staplar per region: en för Store, en för Individual
    • Sortera regioner från högst genomsnitt (totalt)
    Krav på insikt:
    • Jämför Store vs Individual - vilken grupp har högre ordervärde? Skiljer det sig mellan regioner? Vad kan förklara skillnaderna? Vilken region + kundtyp-kombination har högst ordervärde?

*/

SELECT
    salesterritory.Name AS Country,

    -- Privatpersoner (Individual)
    SUM(CASE WHEN customer.PersonID IS NOT NULL THEN salesorderheader.SubTotal END)
    / COUNT(CASE WHEN customer.PersonID IS NOT NULL THEN salesorderheader.SalesOrderID END)
    AS Avg_Order_Individual,

    -- Företag (Store)
    SUM(CASE WHEN customer.StoreID IS NOT NULL THEN salesorderheader.SubTotal END)
    / COUNT(CASE WHEN customer.StoreID IS NOT NULL THEN salesorderheader.SalesOrderID END)
    AS Avg_Order_Store,

    -- Totalt genomsnitt (för sortering)
    (
        (
            SUM(CASE WHEN customer.PersonID IS NOT NULL THEN salesorderheader.SubTotal END)
            / COUNT(CASE WHEN customer.PersonID IS NOT NULL THEN salesorderheader.SalesOrderID END)
        )
        +
        (
            SUM(CASE WHEN customer.StoreID IS NOT NULL THEN salesorderheader.SubTotal END)
            / COUNT(CASE WHEN customer.StoreID IS NOT NULL THEN salesorderheader.SalesOrderID END)
        )
    ) AS Avg_Order_Total

FROM Sales.SalesTerritory 
JOIN Sales.SalesOrderHeader 
    ON salesorderheader.TerritoryID = salesterritory.TerritoryID
JOIN Sales.Customer 
    ON salesorderheader.CustomerID = customer.CustomerID

GROUP BY salesterritory.Name
ORDER BY Avg_Order_Total DESC;

