

SELECT
    e.EmpID,
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    e.Salary,
    c.Name AS CompanyName
FROM Empview e
JOIN Companyview c
    ON e.CompanyID = c.CompanyID
WHERE c.Name = 'Blackwell Inc'
ORDER BY e.Salary DESC