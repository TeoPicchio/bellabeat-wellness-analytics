-- Bellabeat - Hourly Activity Cleaning
-- Purpose: Standardise and integrate hourly activity metrics
-- Source: Raw hourly activity tables
-- Destination: Staging dataset

-- 1. Standardise and integrate hourly datasets

CREATE OR REPLACE TABLE
    `bellabeat-analytics-516011.bellabeat_staging.hourly_activity_typed` AS

WITH steps AS (

    SELECT
        CAST(_TABLE_SUFFIX AS INT64) AS source_period,
        TRIM(Id) AS user_id,

        PARSE_DATETIME(
            '%m/%d/%Y %I:%M:%S %p',
            TRIM(ActivityHour)
        ) AS activity_hour,

        CAST(StepTotal AS INT64) AS total_steps

    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_steps_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')
),

calories AS (

    SELECT
        CAST(_TABLE_SUFFIX AS INT64) AS source_period,
        TRIM(Id) AS user_id,

        PARSE_DATETIME(
            '%m/%d/%Y %I:%M:%S %p',
            TRIM(ActivityHour)
        ) AS activity_hour,

        CAST(Calories AS INT64) AS calories

    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_calories_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')
),

intensities AS (

    SELECT
        CAST(_TABLE_SUFFIX AS INT64) AS source_period,
        TRIM(Id) AS user_id,

        PARSE_DATETIME(
            '%m/%d/%Y %I:%M:%S %p',
            TRIM(ActivityHour)
        ) AS activity_hour,

        CAST(TotalIntensity AS INT64) AS total_intensity,
        CAST(AverageIntensity AS FLOAT64) AS average_intensity

    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_intensities_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')
)

SELECT
    s.source_period,
    s.user_id,
    s.activity_hour,
    s.total_steps,
    c.calories,
    i.total_intensity,
    i.average_intensity

FROM steps AS s

INNER JOIN calories AS c
    ON s.source_period = c.source_period
    AND s.user_id = c.user_id
    AND s.activity_hour = c.activity_hour

INNER JOIN intensities AS i
    ON s.source_period = i.source_period
    AND s.user_id = i.user_id
    AND s.activity_hour = i.activity_hour;


-- 2. Remove overlapping hourly records
-- Priority: Period 2 over Period 1

CREATE OR REPLACE TABLE
    `bellabeat-analytics-516011.bellabeat_staging.hourly_activity_clean` AS

SELECT
    *
FROM `bellabeat-analytics-516011.bellabeat_staging.hourly_activity_typed`

QUALIFY ROW_NUMBER() OVER (
    PARTITION BY user_id, activity_hour
    ORDER BY source_period DESC
) = 1;


-- 3. Validate the cleaned hourly activity table

WITH key_counts AS (

    SELECT
        user_id,
        activity_hour,
        COUNT(*) AS occurrences

    FROM `bellabeat-analytics-516011.bellabeat_staging.hourly_activity_clean`

    GROUP BY user_id, activity_hour
)

SELECT

    (
        SELECT COUNT(*)
        FROM `bellabeat-analytics-516011.bellabeat_staging.hourly_activity_typed`
    ) AS rows_before_deduplication,

    COUNT(*) AS total_rows,
    COUNT(DISTINCT user_id) AS unique_users,

    MIN(activity_hour) AS start_datetime,
    MAX(activity_hour) AS end_datetime,

    COUNTIF(source_period = 1) AS period_1_rows,
    COUNTIF(source_period = 2) AS period_2_rows,

    COUNTIF(
        user_id IS NULL
        OR activity_hour IS NULL
        OR total_steps IS NULL
        OR calories IS NULL
        OR total_intensity IS NULL
        OR average_intensity IS NULL
    ) AS rows_with_missing_values,

    (
        SELECT COUNTIF(occurrences > 1)
        FROM key_counts
    ) AS duplicated_keys

FROM `bellabeat-analytics-516011.bellabeat_staging.hourly_activity_clean`;