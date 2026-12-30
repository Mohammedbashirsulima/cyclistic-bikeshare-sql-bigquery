# Cleaning log

Fill in the counts from the first query in `sql/02_clean.sql` (step 3a).

| # | Issue | Rule applied | Rows affected |
|---|---|---|---|
| 1 | Column names differ between 2019 Q1 and 2020 Q1 (`trip_id`/`ride_id`, `start_time`/`started_at`, `usertype`/`member_casual`, and so on) | Renamed to the 2020 names | n/a |
| 2 | Different rider labels (Subscriber, Customer vs member, casual) | Recoded Subscriber to member and Customer to casual | TODO |
| 3 | Different column sets (2019 has gender, birth year, bike ID; 2020 has bike type and coordinates) | Kept only the columns both files share, plus `rideable_type` (NULL for 2019) | n/a |
| 4 | Station IDs stored as numbers in one file and text in the other | Cast to text | n/a |
| 5 | Quality-control rows (start station `HQ QR`) | Removed | TODO |
| 6 | Rides with a negative length | Removed | TODO |
| 7 | Rides with zero length | Removed | TODO |
| 8 | Rides under 1 minute | Kept, flagged in `is_outlier` | TODO |
| 9 | Rides longer than 24 hours | Kept, flagged in `is_outlier` | TODO |
| 10 | Missing station names | Kept; excluded only from station analysis | TODO |
| 11 | Duplicate `ride_id` | Checked | TODO (expect 0) |

Rows before cleaning: TODO. Rows after cleaning: TODO.
