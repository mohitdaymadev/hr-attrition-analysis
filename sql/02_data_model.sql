DROP TABLE IF EXISTS dim_job;
CREATE TABLE dim_job AS
SELECT ROW_NUMBER() OVER (ORDER BY Department, JobRole) AS job_key, Department, JobRole
FROM (SELECT DISTINCT Department, JobRole FROM hr);

DROP TABLE IF EXISTS fact_employee;
CREATE TABLE fact_employee AS
SELECT CAST(h.EmployeeNumber AS INTEGER) AS employee_id, j.job_key,
  h.Gender AS gender, CAST(h.Age AS INTEGER) AS age, h.OverTime AS overtime,
  h.BusinessTravel AS travel, CAST(h.JobSatisfaction AS INTEGER) AS job_satisfaction,
  CAST(h.StockOptionLevel AS INTEGER) AS stock_level,
  CAST(h.MonthlyIncome AS INTEGER) AS monthly_income,
  CAST(h.YearsAtCompany AS INTEGER) AS years_at_company,
  CASE WHEN CAST(h.YearsAtCompany AS INTEGER) <= 1 THEN '0-1 years'
       WHEN CAST(h.YearsAtCompany AS INTEGER) <= 5 THEN '2-5 years'
       WHEN CAST(h.YearsAtCompany AS INTEGER) <= 10 THEN '6-10 years'
       ELSE '11+ years' END AS tenure_band,
  CASE WHEN CAST(h.YearsAtCompany AS INTEGER) <= 1 THEN 1
       WHEN CAST(h.YearsAtCompany AS INTEGER) <= 5 THEN 2
       WHEN CAST(h.YearsAtCompany AS INTEGER) <= 10 THEN 3
       ELSE 4 END AS tenure_order,
  CASE WHEN CAST(h.MonthlyIncome AS INTEGER) < 3000 THEN '1. Under 3K'
       WHEN CAST(h.MonthlyIncome AS INTEGER) < 6000 THEN '2. 3K-6K'
       WHEN CAST(h.MonthlyIncome AS INTEGER) < 10000 THEN '3. 6K-10K'
       ELSE '4. 10K+' END AS income_band,
  CASE h.Attrition WHEN 'Yes' THEN 1 ELSE 0 END AS left_flag
FROM hr h JOIN dim_job j ON j.Department = h.Department AND j.JobRole = h.JobRole;
