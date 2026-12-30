# Cyclistic Case Study: How do members and casual riders use bikes differently?

A Google Data Analytics capstone, analysed with SQL in Google BigQuery.

## Business task
Find out how annual members and casual riders use Cyclistic bikes differently, so the marketing team can design a campaign that converts casual riders into annual members.

Stakeholders: the director of marketing, the marketing analytics team and the executive team.

## Data
Divvy trip data for Q1 2019 and Q1 2020 (about [TODO] rides in total), as named in the case study brief. The data is not included in this repository. Download it from the Divvy data page and read its license first.

Source: https://divvybikes.com/system-data

## Tools
Google BigQuery (sandbox), SQL

## Process
1. **Prepare:** loaded both quarterly files into BigQuery.
2. **Merge:** renamed columns, recoded rider labels and stacked the two tables (`sql/01_merge.sql`).
3. **Clean:** removed quality-control rows and negative-length rides, then added ride length, date, month, weekday and hour columns (`sql/02_clean.sql`). The full list is in `docs/cleaning_log.md`.
4. **Analyze:** compared members and casual riders on ride length, weekday, month, time of day and start station (`sql/03_analysis.sql`).

## Key findings
TODO: add after running `sql/03_analysis.sql`. Use the real numbers, for example the median ride length and the share of rides per weekday for each rider type.

## Recommendations
TODO: three recommendations that follow from the findings.

## Limitations
- The data covers January to March only (winter), so it does not show summer riding.
- 2020 ends in March, when COVID-19 began to change travel.
- `rideable_type` exists only in 2020, so bike types are not compared across years.
- Divvy data has no rider IDs, so I cannot tell whether one casual rider took several trips.

## Repository contents
```
├── README.md
├── sql/
│   ├── 01_merge.sql
│   ├── 02_clean.sql
│   └── 03_analysis.sql
└── docs/
    └── cleaning_log.md
```

## How to reproduce
1. Create a BigQuery project and a dataset named `cyclistic`.
2. Load the two quarterly CSVs as `divvy_trips_2019_q1` and `divvy_trips_2020_q1`.
3. Replace `your-project-id` in the SQL files with your project ID, then run them in order.

## Author
**Mohamed Bashier**, entry-level Data Analyst
LinkedIn: https://www.linkedin.com/in/mohamedbashirh-dabi
