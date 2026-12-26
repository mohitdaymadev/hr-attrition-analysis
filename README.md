# HR Employee Attrition Analysis

**Business question:** Which employees are leaving, what is linked to it, and where should HR act first?

**Tools:** SQL (SQLite) · Excel · Power BI

![Overview](images/01_overview.png)

> Dashboard images are design previews generated from the project data.

## Key findings
| Area | Finding |
|---|---|
| Overall | 237 of 1,470 employees left (16.1%) |
| Overtime | 30.5% attrition with overtime against 10.4% without |
| Role | Sales Representatives have the highest rate (39.8%) |
| Tenure | 34.9% attrition at 0-1 years |
| Income | 28.6% attrition under 3K monthly income |
| Priority group | Overtime employees with 5 years or less: 38.5%, and 89 of 237 leavers |

## Recommendations
1. Review overtime and staffing for employees in their first five years.
2. Strengthen onboarding and mentoring in the first year.
3. Review pay and career paths for Sales Representatives and Laboratory Technicians.
4. Pilot each change with one team and compare attrition before wider rollout.

These are associations, not proof of cause.

![Drivers](images/02_drivers.png)
![Action plan](images/03_action_plan.png)

## Data model
![Data model](images/00_data_model.png)

## Repository
- `data/` source CSV
- `sql/` quality checks, data model, analysis (CTE, window function)
- `excel/` summary formulas, charts, retention scenario
- `powerbi/` model tables, DAX, theme, build guide

## Reproduce
1. In DB Browser for SQLite, import `data/hr_raw.csv` as table `hr` (column names in first line).
2. Run the files in `sql/` in order. Write changes after script 02.
3. Follow `powerbi/BUILD_GUIDE.md`.

## Data
[IBM HR attrition sample](https://github.com/IBM/employee-attrition-aif360), a fictional dataset. The currency of income is not stated.
