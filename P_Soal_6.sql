-- دیتابیس Pubs
SELECT TOP 5
    emp_id                              AS EmployeeID,
    fname + ' ' + lname                AS FullName,
    hire_date                           AS HireDate
FROM employee
WHERE
    YEAR(hire_date) > 1990
ORDER BY
    hire_date DESC;