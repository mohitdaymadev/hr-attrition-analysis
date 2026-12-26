-- Duplicate employee check
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT EmployeeNumber) AS unique_employees FROM hr;
-- Columns with a single value add no information
SELECT COUNT(DISTINCT EmployeeCount) AS employee_count_values,
       COUNT(DISTINCT Over18) AS over18_values,
       COUNT(DISTINCT StandardHours) AS standard_hours_values FROM hr;
-- Attrition values
SELECT Attrition, COUNT(*) AS employees FROM hr GROUP BY Attrition;
