

SELECT
    c.Name AS CompanyName,
    s.PRODUCTLINE AS ProductLine,
    s.QTR_ID AS FinancialQuarter,
    s.YEAR_ID AS FinancialYear,
    SUM(s.REVENUE) AS QuarterlyRevenue
FROM Salesview s
JOIN Companyview c
    ON s.CompanyID = c.CompanyID
GROUP BY
    c.Name,
    s.PRODUCTLINE,
    s.QTR_ID,
    s.YEAR_ID
ORDER BY QuarterlyRevenue DESC
LIMIT 1
