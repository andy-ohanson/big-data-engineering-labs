

SELECT 
    c.Name AS CompanyName,
    s.PRODUCTLINE,
    ROUND(SUM(s.SALES), 2) AS TotalSales
FROM Salesview s
JOIN Companyview c
    ON s.CompanyID = c.CompanyID
GROUP BY
    c.Name,
    s.PRODUCTLINE
ORDER BY
    c.Name,
    s.PRODUCTLINE
