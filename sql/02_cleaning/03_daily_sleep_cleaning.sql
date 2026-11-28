-- Bellabeat - Daily Sleep Cleaning
-- Purpose: Standardise sleep data, remove duplicates
-- and calculate estimated sleep efficiency

CREATE OR REPLACE TABLE
    `bellabeat-analytics-516011.bellabeat_staging.daily_sleep_clean` AS

WITH typed_data AS (

    SELECT
        2 AS source_period,
        TRIM(Id) AS user_id,

        DATE(
            PARSE_DATETIME(
                '%m/%d/%Y %I:%M:%S %p',
                TRIM(SleepDay)
            )
        ) AS sleep_date,

        CAST(TotalSleepRecords AS INT64) AS total_sleep_records,
        CAST(TotalMinutesAsleep AS INT64) AS total_minutes_asleep,
        CAST(TotalTimeInBed AS INT64) AS total_time_in_bed

    FROM `bellabeat-analytics-516011.bellabeat_raw.sleep_day_period_2`
),

deduplicated_data AS (

    SELECT DISTINCT *
    FROM typed_data
)

SELECT
    *,
    SAFE_DIVIDE(total_minutes_asleep, total_time_in_bed)
        * 100 AS sleep_efficiency_pct

FROM deduplicated_data;


-- Validate the cleaned daily sleep table

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT user_id) AS unique_users,

    MIN(sleep_date) AS start_date,
    MAX(sleep_date) AS end_date,

    COUNT(*) - COUNT(
        DISTINCT STRUCT(user_id, sleep_date)
    ) AS excess_duplicate_rows,

    COUNTIF(
        sleep_efficiency_pct IS NULL
        OR sleep_efficiency_pct < 0
        OR sleep_efficiency_pct > 100
    ) AS invalid_efficiency_values,

    ROUND(MIN(sleep_efficiency_pct), 2)
        AS min_sleep_efficiency_pct,

    ROUND(MAX(sleep_efficiency_pct), 2)
        AS max_sleep_efficiency_pct,

    ROUND(AVG(sleep_efficiency_pct), 2)
        AS avg_sleep_efficiency_pct

FROM `bellabeat-analytics-516011.bellabeat_staging.daily_sleep_clean`;