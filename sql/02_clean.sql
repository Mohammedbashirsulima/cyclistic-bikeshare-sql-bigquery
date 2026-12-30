-- Step 3: clean the data and add columns for analysis

-- 3a. Count the problems first (copy the results into docs/cleaning_log.md)
SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT ride_id) AS distinct_ride_ids,
  COUNTIF(start_station_name = 'HQ QR') AS hq_qr_rows,
  COUNTIF(ended_at < started_at) AS negative_length,
  COUNTIF(ended_at = started_at) AS zero_length,
  COUNTIF(TIMESTAMP_DIFF(ended_at, started_at, SECOND) BETWEEN 1 AND 59) AS under_1_min,
  COUNTIF(TIMESTAMP_DIFF(ended_at, started_at, SECOND) > 86400) AS over_24_hours,
  COUNTIF(start_station_name IS NULL) AS missing_start_station
FROM `your-project-id.cyclistic.all_trips`;

-- 3b. Build the clean table
CREATE OR REPLACE TABLE `your-project-id.cyclistic.all_trips_clean` AS
SELECT
  *,
  TIMESTAMP_DIFF(ended_at, started_at, SECOND)                AS ride_length_sec,
  ROUND(TIMESTAMP_DIFF(ended_at, started_at, SECOND) / 60, 1) AS ride_length_min,
  DATE(started_at)                                            AS ride_date,
  EXTRACT(YEAR FROM started_at)                               AS ride_year,
  EXTRACT(MONTH FROM started_at)                              AS month_num,
  FORMAT_TIMESTAMP('%B', started_at)                          AS month_name,
  FORMAT_TIMESTAMP('%A', started_at)                          AS day_of_week,
  EXTRACT(DAYOFWEEK FROM started_at)                          AS day_num,   -- 1 = Sunday
  EXTRACT(HOUR FROM started_at)                               AS start_hour,
  (TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 60
   OR TIMESTAMP_DIFF(ended_at, started_at, SECOND) > 86400)   AS is_outlier
FROM `your-project-id.cyclistic.all_trips`
WHERE started_at IS NOT NULL
  AND ended_at IS NOT NULL
  AND ended_at > started_at                          -- removes negative and zero-length rides
  AND IFNULL(start_station_name, '') != 'HQ QR';     -- removes quality-control rows

-- 3c. Check the result
SELECT data_year, member_casual, COUNT(*) AS rides,
       COUNTIF(is_outlier) AS outliers,
       ROUND(MIN(ride_length_min), 1) AS min_min,
       ROUND(MAX(ride_length_min), 1) AS max_min
FROM `your-project-id.cyclistic.all_trips_clean`
GROUP BY data_year, member_casual
ORDER BY data_year, member_casual;
