-- name: kpi
SELECT COUNT(*) AS employees, SUM(left_flag) AS leavers,
  ROUND(100.0*AVG(left_flag),1) AS attrition_pct,
  ROUND(AVG(monthly_income),0) AS avg_income,
  ROUND(AVG(years_at_company),1) AS avg_tenure
FROM fact_employee;

-- name: department
SELECT Department, COUNT(*) AS employees, SUM(left_flag) AS leavers,
  ROUND(100.0*AVG(left_flag),1) AS attrition_pct
FROM fact_employee JOIN dim_job USING (job_key) GROUP BY Department ORDER BY Department;

-- name: role
SELECT JobRole, COUNT(*) AS employees, SUM(left_flag) AS leavers,
  ROUND(100.0*AVG(left_flag),1) AS attrition_pct
FROM fact_employee JOIN dim_job USING (job_key) GROUP BY JobRole ORDER BY JobRole;

-- name: overtime
SELECT overtime, COUNT(*) AS employees, SUM(left_flag) AS leavers,
  ROUND(100.0*AVG(left_flag),1) AS attrition_pct
FROM fact_employee GROUP BY overtime ORDER BY overtime;

-- name: tenure
SELECT tenure_band, COUNT(*) AS employees, SUM(left_flag) AS leavers,
  ROUND(100.0*AVG(left_flag),1) AS attrition_pct
FROM fact_employee GROUP BY tenure_band ORDER BY MIN(tenure_order);

-- name: income
SELECT income_band, COUNT(*) AS employees, SUM(left_flag) AS leavers,
  ROUND(100.0*AVG(left_flag),1) AS attrition_pct
FROM fact_employee GROUP BY income_band ORDER BY income_band;

-- name: travel
SELECT travel, COUNT(*) AS employees, SUM(left_flag) AS leavers,
  ROUND(100.0*AVG(left_flag),1) AS attrition_pct
FROM fact_employee GROUP BY travel ORDER BY travel;

-- name: satisfaction
SELECT job_satisfaction, COUNT(*) AS employees, SUM(left_flag) AS leavers,
  ROUND(100.0*AVG(left_flag),1) AS attrition_pct
FROM fact_employee GROUP BY job_satisfaction ORDER BY job_satisfaction;

-- name: stock
SELECT stock_level, COUNT(*) AS employees, SUM(left_flag) AS leavers,
  ROUND(100.0*AVG(left_flag),1) AS attrition_pct
FROM fact_employee GROUP BY stock_level ORDER BY stock_level;

-- name: role_ranking
WITH r AS (SELECT Department, JobRole, COUNT(*) AS employees, AVG(left_flag) AS rate
  FROM fact_employee JOIN dim_job USING (job_key) GROUP BY Department, JobRole)
SELECT Department, JobRole, employees, ROUND(100*rate,1) AS attrition_pct,
  RANK() OVER (PARTITION BY Department ORDER BY rate DESC) AS rank_in_department
FROM r ORDER BY Department, rank_in_department;

-- name: risk_group
SELECT CASE WHEN overtime = 'Yes' AND years_at_company <= 5 THEN 'Overtime and 5 years or less'
            ELSE 'Everyone else' END AS risk_group,
  COUNT(*) AS employees, SUM(left_flag) AS leavers,
  ROUND(100.0*AVG(left_flag),1) AS attrition_pct
FROM fact_employee GROUP BY 1 ORDER BY attrition_pct DESC;
