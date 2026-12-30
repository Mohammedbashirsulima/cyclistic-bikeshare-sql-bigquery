-- Step 4: descriptive analysis, members vs casual riders

-- 1. Ride length (run once as is, once with: WHERE NOT is_outlier)
SELECT member_casual, COUNT(*) AS rides,
  ROUND(AVG(ride_length_min), 1) AS avg_min,
  ROUND(APPROX_QUANTILES(ride_length_min, 100)[OFFSET(50)], 1) AS median_min,
  ROUND(MIN(ride_length_min), 1) AS min_min,
  ROUND(MAX(ride_length_min), 1) AS max_min
FROM `your-project-id.cyclistic.all_trips_clean`
GROUP BY member_casual;

-- 2. Rides and average length by weekday
SELECT member_casual, day_of_week, day_num, COUNT(*) AS rides,
  ROUND(AVG(ride_length_min), 1) AS avg_min
FROM `your-project-id.cyclistic.all_trips_clean`
WHERE NOT is_outlier
GROUP BY member_casual, day_of_week, day_num
ORDER BY member_casual, day_num;

-- 3. Rides by month and year
SELECT ride_year, month_num, month_name, member_casual, COUNT(*) AS rides,
  ROUND(AVG(ride_length_min), 1) AS avg_min
FROM `your-project-id.cyclistic.all_trips_clean`
WHERE NOT is_outlier
GROUP BY ride_year, month_num, month_name, member_casual
ORDER BY ride_year, month_num, member_casual;

-- 4. Time of day
SELECT member_casual, start_hour, COUNT(*) AS rides
FROM `your-project-id.cyclistic.all_trips_clean`
WHERE NOT is_outlier
GROUP BY member_casual, start_hour
ORDER BY member_casual, start_hour;

-- 5. Top 10 start stations for casual riders
SELECT start_station_name, COUNT(*) AS rides
FROM `your-project-id.cyclistic.all_trips_clean`
WHERE member_casual = 'casual' AND start_station_name IS NOT NULL AND NOT is_outlier
GROUP BY start_station_name
ORDER BY rides DESC
LIMIT 10;
