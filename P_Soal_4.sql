SELECT TOP 5
    c.FirstName + ' ' + c.LastName     AS FullName,
    c.Gender,
    SUM(f.OrderQuantity)               AS TotalOrders
FROM DimCustomer c
JOIN FactInternetSales f
    ON c.CustomerKey = f.CustomerKey
WHERE
    c.EnglishEducation IN ('Bachelors', 'Masters')
    AND (c.FirstName LIKE 'A%' OR c.FirstName LIKE 'M%')
    AND c.YearlyIncome BETWEEN 50000 AND 70000
GROUP BY
    c.CustomerKey,
    c.FirstName,
    c.LastName,
    c.Gender
ORDER BY
    TotalOrders DESC;