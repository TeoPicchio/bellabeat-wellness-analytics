-- Bellabeat - Daily Activity Cleaning
-- Purpose: Standardise data types and identify quality flags
-- Source: Raw daily activity exports
-- Destination: Staging dataset

CREATE OR REPLACE TABLE
    `bellabeat-analytics-516011.bellabeat_staging.daily_activity_typed` AS

WITH combined_data AS (
    SELECT 1 AS source_period, *
    FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_1`

    UNION ALL

    SELECT 2 AS source_period, *
    FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_2`
),

typed_data AS (
    SELECT
        source_period,
        Id AS user_id,
        PARSE_DATE('%m/%d/%Y', ActivityDate) AS activity_date,

        CAST(TotalSteps AS INT64) AS total_steps,

        CAST(TotalDistance AS FLOAT64) AS total_distance,
        CAST(TrackerDistance AS FLOAT64) AS tracker_distance,
        CAST(LoggedActivitiesDistance AS FLOAT64) AS logged_activities_distance,
        CAST(VeryActiveDistance AS FLOAT64) AS very_active_distance,
        CAST(ModeratelyActiveDistance AS FLOAT64) AS moderately_active_distance,
        CAST(LightActiveDistance AS FLOAT64) AS light_active_distance,
        CAST(SedentaryActiveDistance AS FLOAT64) AS sedentary_active_distance,

        CAST(VeryActiveMinutes AS INT64) AS very_active_minutes,
        CAST(FairlyActiveMinutes AS INT64) AS fairly_active_minutes,
        CAST(LightlyActiveMinutes AS INT64) AS lightly_active_minutes,
        CAST(SedentaryMinutes AS INT64) AS sedentary_minutes,

        CAST(Calories AS INT64) AS calories

    FROM combined_data
),

activity_metrics AS (
    SELECT
        *,
        very_active_minutes
            + fairly_active_minutes
            + lightly_active_minutes
            + sedentary_minutes AS total_recorded_minutes
    FROM typed_data
)

SELECT
    *,
    total_recorded_minutes < 1440 AS below_1440_minutes,
    total_steps = 0 AND calories = 0 AS zero_steps_and_calories
FROM activity_metrics;


-- Validate the standardised daily activity table

SELECT
    source_period,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT user_id) AS unique_users,
    MIN(activity_date) AS start_date,
    MAX(activity_date) AS end_date,
    COUNTIF(below_1440_minutes) AS days_below_1440_minutes,
    COUNTIF(zero_steps_and_calories) AS flagged_records
FROM `bellabeat-analytics-516011.bellabeat_staging.daily_activity_typed`
GROUP BY source_period
ORDER BY source_period;


-- Resolve overlapping user-date records
-- Priority: Period 2 over Period 1

CREATE OR REPLACE TABLE
    `bellabeat-analytics-516011.bellabeat_staging.daily_activity_clean` AS

SELECT
    *
FROM `bellabeat-analytics-516011.bellabeat_staging.daily_activity_typed`

QUALIFY ROW_NUMBER() OVER (
    PARTITION BY user_id, activity_date
    ORDER BY source_period DESC
) = 1;


-- Validate daily activity after conflict resolution

WITH key_counts AS (
    SELECT
        user_id,
        activity_date,
        COUNT(*) AS occurrences
    FROM `bellabeat-analytics-516011.bellabeat_staging.daily_activity_clean`
    GROUP BY user_id, activity_date
)

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT user_id) AS unique_users,

    MIN(activity_date) AS start_date,
    MAX(activity_date) AS end_date,

    COUNTIF(source_period = 1) AS period_1_rows,
    COUNTIF(source_period = 2) AS period_2_rows,

    COUNTIF(below_1440_minutes) AS days_below_1440_minutes,
    COUNTIF(zero_steps_and_calories) AS flagged_records,

    (
        SELECT COUNTIF(occurrences > 1)
        FROM key_counts
    ) AS duplicated_keys

FROM `bellabeat-analytics-516011.bellabeat_staging.daily_activity_clean`;