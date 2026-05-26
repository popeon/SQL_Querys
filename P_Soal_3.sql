WITH SalesCTE AS
(
    SELECT
        rs.EmployeeKey,
        d.CalendarYear AS [Year],
        SUM(rs.SalesAmount) AS TotalSales
    FROM FactResellerSales rs
    JOIN DimDate d
        ON rs.OrderDateKey = d.DateKey
    GROUP BY
        rs.EmployeeKey,
        d.CalendarYear
),

QuotaCTE AS
(
    SELECT
        sq.EmployeeKey,
        d.CalendarYear AS [Year],
        SUM(sq.SalesAmountQuota) AS TotalSalesQuota
    FROM FactSalesQuota sq
    JOIN DimDate d
        ON sq.DateKey = d.DateKey
    GROUP BY
        sq.EmployeeKey,
        d.CalendarYear
)

SELECT
    e.EmployeeKey,
    CONCAT(e.FirstName, ' ', e.LastName) AS FullName,
    s.Year,
    s.TotalSales,
    q.TotalSalesQuota,
    s.TotalSales - q.TotalSalesQuota AS Difference
FROM SalesCTE s
JOIN QuotaCTE q
    ON s.EmployeeKey = q.EmployeeKey
   AND s.Year = q.Year
JOIN DimEmployee e
    ON s.EmployeeKey = e.EmployeeKey
ORDER BY
    e.EmployeeKey,
    s.Year;