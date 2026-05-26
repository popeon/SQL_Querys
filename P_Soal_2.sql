
SELECT 
    ROW_NUMBER() OVER (ORDER BY SUM(q.SalesAmountQuota) DESC) AS RowNum,
    e.EmployeeKey,
    e.FirstName + ' ' + e.LastName AS FullName,
    d.CalendarYear,
    SUM(q.SalesAmountQuota) AS TotalSalesAmountQuota
FROM FactSalesQuota q
INNER JOIN DimEmployee e ON q.EmployeeKey = e.EmployeeKey
INNER JOIN DimDate d ON q.DateKey = d.DateKey
WHERE e.EmployeeKey IS NOT NULL
GROUP BY e.EmployeeKey, e.FirstName, e.LastName, d.CalendarYear
ORDER BY SUM(q.SalesAmountQuota) DESC;