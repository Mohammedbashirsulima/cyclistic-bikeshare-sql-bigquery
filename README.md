# Cyclistic Case Study: How do members and casual riders use bikes differently?

A Google Data Analytics capstone, analysed with SQL in Google BigQuery.

## Business task
Find out how annual members and casual riders use Cyclistic bikes differently, so the marketing team can design a campaign that converts casual riders into annual members.

Stakeholders: the director of marketing, the marketing analytics team and the executive team.

## Data
Divvy trip data for Q1 2019 and Q1 2020 (788,189 rides after cleaning), as named in the case study brief. The data is not included in this repository. Download it from the Divvy data page and read its license first.

Source: https://divvybikes.com/system-data

## Tools
Google BigQuery (sandbox), SQL

## Process
1. **Prepare:** loaded both quarterly files into BigQuery.
2. **Merge:** renamed columns, recoded rider labels and stacked the two tables (`sql/01_merge.sql`).
3. **Clean:** removed quality-control rows and negative-length rides, then added ride length, date, month, weekday and hour columns (`sql/02_clean.sql`). The full list is in `docs/cleaning_log.md`.
4. **Analyze:** compared members and casual riders on ride length, weekday, month, time of day and start station (`sql/03_analysis.sql`).

## Key findings
788,189 rides after cleaning: 720,312 by members (91.4%) and 67,877 by casual riders (8.6%).

| | Casual | Member |
|---|---|---|
| Rides | 67,877 | 720,312 |
| Median ride length | 23.2 min | 8.5 min |
| Average ride length* | 89.5 min | 13.3 min |
| Rides on Monday to Friday** | 52.6% | 83.4% |
| Rides on Saturday and Sunday** | 47.4% | 16.6% |

\* Includes a few extreme rides (the longest casual ride lasts about 123 days), so the median is the better measure.
\*\* Excludes rides under 1 minute and over 24 hours.

- **Members ride like commuters.** 83% of their rides are on weekdays, with short, steady trips (about 11 to 13 minutes on average).
- **Casual riders ride for leisure.** 47% of their rides are on Saturday and Sunday. There are about 16,000 casual rides per weekend day against about 7,100 per weekday. Casual riders are 24% of Sunday rides but only 5% of Monday rides.
- **Casual rides are much longer.** The median casual ride is 2.7 times a member ride (23.2 vs 8.5 minutes), and the average stays between 34 and 41 minutes on every weekday.
- **Casual riding grows fast from winter into spring.** The casual share of monthly rides rose from 4.4% (January 2019) to 9.6% (March 2019), and from 5.4% (January 2020) to 17.6% (March 2020). Casual rides were up 92% in Q1 2020 against Q1 2019 (44,298 vs 23,095), while member rides were up 10% (374,624 vs 341,782).
- **March 2020 is unusual.** Member rides fell 24% against March 2019 (114,356 vs 149,659), which coincides with the start of COVID-19.

- **Time of day confirms the pattern.** Members have two commuting peaks: 7 to 9am (the busiest morning hour is 8am, 78,343 rides) and 4 to 6pm (the busiest hour of the day is 5pm, 95,359 rides). Casual riders have one broad afternoon peak, with 63% of their rides starting between 12pm and 5:59pm and the busiest hour at 3pm (7,771 rides). At 8am only 2% of rides are casual, while at 3pm it is 15%.

TODO: add the top start stations for casual riders (query 5 in `sql/03_analysis.sql`).

## Recommendations
1. **Offer a weekend or leisure membership.** Almost half of casual rides happen on Saturday and Sunday, and most start in the afternoon, so a plan built around weekend and afternoon riding fits how casual riders already use the bikes.
2. **Time the campaign for the start of spring.** Casual riding grows fastest from January to March, so launch the conversion campaign as the season turns, and test it again with summer data.
3. **Make the message about long rides.** Casual riders take rides about 2.7 times longer than members, so the pitch should show what members save on longer trips. A price comparison needs Cyclistic's fare data, which is not in this dataset.

## Limitations
- The data covers January to March only (winter), so it does not show summer riding.
- 2020 ends in March, when COVID-19 began to change travel.
- `rideable_type` exists only in 2020, so bike types are not compared across years.
- Averages are distorted by a few extreme rides, so the report uses medians as well.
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
