-- Step 1-2: make columns consistent and merge Divvy 2019 Q1 and 2020 Q1
-- Replace your-project-id with your BigQuery project ID.

CREATE OR REPLACE TABLE `your-project-id.cyclistic.all_trips` AS
SELECT
  2019 AS data_year,
  CAST(trip_id AS STRING) AS ride_id,
  CAST(NULL AS STRING) AS rideable_type,          -- 2019 has no bike type
  SAFE_CAST(start_time AS TIMESTAMP) AS started_at,
  SAFE_CAST(end_time AS TIMESTAMP) AS ended_at,
  from_station_name AS start_station_name,
  CAST(from_station_id AS STRING) AS start_station_id,
  to_station_name AS end_station_name,
  CAST(to_station_id AS STRING) AS end_station_id,
  CASE LOWER(usertype)                              -- recode old labels
    WHEN 'subscriber' THEN 'member'
    WHEN 'customer'   THEN 'casual'
  END AS member_casual
FROM `your-project-id.cyclistic.divvy_trips_2019_q1`

UNION ALL

SELECT
  2020 AS data_year,
  CAST(ride_id AS STRING),
  rideable_type,
  SAFE_CAST(started_at AS TIMESTAMP),
  SAFE_CAST(ended_at AS TIMESTAMP),
  start_station_name,
  CAST(start_station_id AS STRING),
  end_station_name,
  CAST(end_station_id AS STRING),
  LOWER(member_casual)
FROM `your-project-id.cyclistic.divvy_trips_2020_q1`;

-- Checks: row counts per year, bad dates, rider-type labels
SELECT data_year, COUNT(*) AS total_rows,
       COUNTIF(started_at IS NULL OR ended_at IS NULL) AS bad_dates
FROM `your-project-id.cyclistic.all_trips`
GROUP BY data_year;

SELECT member_casual, COUNT(*) AS rides
FROM `your-project-id.cyclistic.all_trips`
GROUP BY member_casual;
