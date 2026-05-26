--CREATE VIEW View_PerfomanceEmployee AS
WITH EmployeeSales AS (
    SELECT 
        e.EmployeeKey,
        e.FirstName + ' ' + e.LastName AS FullName,
        d.CalendarYear,
        SUM(f.SalesAmount) AS TotalSalesAmount
    FROM FactResellerSales f
    INNER JOIN DimEmployee e ON f.EmployeeKey = e.EmployeeKey
    INNER JOIN DimDate d ON f.OrderDateKey = d.DateKey
    WHERE e.EmployeeKey IS NOT NULL
    GROUP BY e.EmployeeKey, e.FirstName, e.LastName, d.CalendarYear
),
RankedSales AS (
    SELECT 
        *,
        ROW_NUMBER() OVER (PARTITION BY EmployeeKey ORDER BY TotalSalesAmount DESC) AS RN
    FROM EmployeeSales
)
SELECT 
    EmployeeKey,
    FullName,
    CalendarYear,
    TotalSalesAmount
FROM RankedSales
WHERE RN = 1;