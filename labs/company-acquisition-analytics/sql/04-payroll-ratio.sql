
SELECT
    c.Name AS CompanyName,
    ROUND(e.TotalSalary, 2) AS TotalSalary,
    ROUND(s.TotalRevenue, 2) AS TotalRevenue,
    ROUND(
        (e.TotalSalary / s.TotalRevenue) *100,
        4
    ) AS SalaryRevenuePct
FROM Companyview c
JOIN (
    SELECT
        CompanyID,
        SUM(Salary) AS TotalSalary
        FROM Empview
        GROUP BY CompanyID
) e
    ON c.CompanyID = e.CompanyID
JOIN (
    SELECT 
        CompanyID,
        SUM(REVENUE) AS TotalRevenue
    FROM Salesview
    GROUP BY CompanyID
) s
    ON c.CompanyID = s.CompanyID
WHERE s.TotalRevenue > 0
ORDER BY SalaryRevenuePct ASC
