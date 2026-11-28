-- Bellabeat - Wellness Data Integration
-- Purpose: Create analysis-ready daily and hourly datasets

-- 1. Create the integrated daily wellness table

CREATE OR REPLACE TABLE
    `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness` AS

SELECT
    d.*,

    FORMAT_DATE('%A', d.activity_date) AS day_of_week,

    EXTRACT(DAYOFWEEK FROM d.activity_date)
        IN (1, 7) AS is_weekend,

    d.very_active_minutes
        + d.fairly_active_minutes
        + d.lightly_active_minutes AS total_active_minutes,

    SAFE_DIVIDE(
        d.sedentary_minutes,
        d.total_recorded_minutes
    ) * 100 AS sedentary_share_pct,

    s.total_sleep_records,
    s.total_minutes_asleep,
    s.total_time_in_bed,
    s.sleep_efficiency_pct,

    s.user_id IS NOT NULL AS has_sleep_data

FROM `bellabeat-analytics-516011.bellabeat_staging.daily_activity_clean` AS d

LEFT JOIN `bellabeat-analytics-516011.bellabeat_staging.daily_sleep_clean` AS s

    ON d.user_id = s.user_id
    AND d.activity_date = s.sleep_date;



-- 2. Create the hourly wellness analytical view

CREATE OR REPLACE VIEW
    `bellabeat-analytics-516011.bellabeat_analytics.hourly_wellness` AS

SELECT
    *,

    DATE(activity_hour) AS activity_date,

    EXTRACT(HOUR FROM activity_hour) AS hour_of_day,

    FORMAT_DATE(
        '%A',
        DATE(activity_hour)
    ) AS day_of_week,

    EXTRACT(DAYOFWEEK FROM DATE(activity_hour))
        IN (1, 7) AS is_weekend,

    total_steps = 0 AS zero_steps_hour

FROM `bellabeat-analytics-516011.bellabeat_staging.hourly_activity_clean`;



-- 3. Validate the final analytical datasets

SELECT
    COUNT(*) AS daily_rows,

    COUNT(DISTINCT user_id) AS activity_users,

    COUNT(*) - COUNT(
        DISTINCT TO_JSON_STRING(
            STRUCT(user_id, activity_date)
        )
    ) AS excess_duplicate_keys,

    COUNTIF(has_sleep_data) AS matched_sleep_records,

    COUNTIF(NOT has_sleep_data) AS days_without_sleep_data,

    COUNT(DISTINCT IF(
        has_sleep_data, user_id, NULL
    )) AS users_with_sleep_data,

    (
        SELECT COUNT(*)
        FROM `bellabeat-analytics-516011.bellabeat_staging.daily_sleep_clean`
    ) - COUNTIF(has_sleep_data) AS unmatched_sleep_records,

    COUNTIF(zero_steps_and_calories)
        AS flagged_activity_records,

    (
        SELECT COUNT(*)
        FROM `bellabeat-analytics-516011.bellabeat_analytics.hourly_wellness`
    ) AS hourly_rows

FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`;