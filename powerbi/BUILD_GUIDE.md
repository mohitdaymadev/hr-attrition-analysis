# Build the Power BI report
1. Get data > Text/CSV: load both files in `data/`.
2. View > Themes > Browse: choose `theme.json`.
3. Relationship: `dim_job[job_key]` to `fact_employee[job_key]`, one to many.
4. Select `tenure_band`, then Sort by column > `tenure_order`.
5. Create each measure in `measures.dax`. Format % measures as percentages.

| Page | Cards | Visuals |
|---|---|---|
| Overview | Employees, Leavers, Attrition %, Avg Tenure | Bar: Attrition % by Department, tenure_band, JobRole |
| Drivers | Attrition %, Avg Monthly Income | Bar: Attrition % by overtime, income_band, travel, job_satisfaction |
| Action Plan | Priority Group Attrition %, Leavers | Matrix: Department by overtime. Bar: Attrition % by stock_level |

Add slicers for Department and gender. Save as `hr_attrition.pbix`.
