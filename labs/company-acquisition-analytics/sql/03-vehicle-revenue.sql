

SELECT
    c.Name AS CompanyName,
    ROUND(SUM(s.REVENUE), 2) AS CarRevenue
FROM Salesview s
JOIN Companyview c
    ON s.CompanyID = c.CompanyID
WHERE s.PRODUCTLINE IN (
    'Classic Cars',
    'Vintage Cars'
)
GROUP BY c.Name
ORDER BY CarRevenue DESC

