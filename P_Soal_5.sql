SELECT
    c.FirstName + ' ' + c.LastName       AS FullName,
    DATEDIFF(YEAR, c.BirthDate, GETDATE()) AS Age,
    g.EnglishCountryRegionName            AS Country,
    AVG(f.TaxAmt)                         AS AvgTax
FROM DimCustomer c
JOIN FactInternetSales f
    ON c.CustomerKey = f.CustomerKey
JOIN DimGeography g
    ON c.GeographyKey = g.GeographyKey
WHERE
    c.Gender = 'F'
    AND g.EnglishCountryRegionName NOT IN ('United States', 'Australia')
GROUP BY
    c.CustomerKey,
    c.FirstName,
    c.LastName,
    c.BirthDate,
    g.EnglishCountryRegionName
HAVING
    AVG(f.TaxAmt) > 50
ORDER BY
    Age DESC;