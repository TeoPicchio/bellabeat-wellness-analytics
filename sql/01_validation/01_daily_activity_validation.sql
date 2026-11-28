-- Bellabeat - Daily Activity Validation
-- Purpose: Validate row counts and distinct user IDs
-- Source: Raw daily activity tables

SELECT
    'Period 1' AS dataset,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT Id) AS unique_users
FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_1`

UNION ALL

SELECT
    'Period 2' AS dataset,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT Id) AS unique_users
FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_2`

ORDER BY dataset;


-- Check the number of columns and raw data types

SELECT
    table_name,
    COUNT(*) AS total_columns,
    COUNTIF(data_type = 'STRING') AS string_columns,
    COUNTIF(data_type != 'STRING') AS other_columns
FROM `bellabeat-analytics-516011.bellabeat_raw.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name IN (
    'daily_activity_period_1',
    'daily_activity_period_2'
)
GROUP BY table_name
ORDER BY table_name;


-- Validate date formats and temporal coverage

WITH combined_data AS (
    SELECT
        'Period 1' AS dataset,
        ActivityDate
    FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_1`

    UNION ALL

    SELECT
        'Period 2' AS dataset,
        ActivityDate
    FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_2`
),

parsed_dates AS (
    SELECT
        dataset,
        ActivityDate,
        SAFE.PARSE_DATE('%m/%d/%Y', ActivityDate) AS activity_date
    FROM combined_data
)

SELECT
    dataset,
    MIN(activity_date) AS start_date,
    MAX(activity_date) AS end_date,
    COUNTIF(ActivityDate IS NULL OR TRIM(ActivityDate) = '') AS missing_dates,
    COUNTIF(
        ActivityDate IS NOT NULL
        AND TRIM(ActivityDate) != ''
        AND activity_date IS NULL
    ) AS invalid_dates
FROM parsed_dates
GROUP BY dataset
ORDER BY dataset;


-- Check missing values and numeric conversion errors

WITH combined_data AS (
    SELECT 'Period 1' AS dataset, *
    FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_1`

    UNION ALL

    SELECT 'Period 2' AS dataset, *
    FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_2`
),

column_values AS (
    SELECT
        dataset,
        field.*
    FROM combined_data
    CROSS JOIN UNNEST([
        STRUCT('Id' AS column_name, Id AS raw_value, 'STRING' AS expected_type),
        STRUCT('ActivityDate', ActivityDate, 'DATE'),
        STRUCT('TotalSteps', TotalSteps, 'INT64'),
        STRUCT('TotalDistance', TotalDistance, 'FLOAT64'),
        STRUCT('TrackerDistance', TrackerDistance, 'FLOAT64'),
        STRUCT('LoggedActivitiesDistance', LoggedActivitiesDistance, 'FLOAT64'),
        STRUCT('VeryActiveDistance', VeryActiveDistance, 'FLOAT64'),
        STRUCT('ModeratelyActiveDistance', ModeratelyActiveDistance, 'FLOAT64'),
        STRUCT('LightActiveDistance', LightActiveDistance, 'FLOAT64'),
        STRUCT('SedentaryActiveDistance', SedentaryActiveDistance, 'FLOAT64'),
        STRUCT('VeryActiveMinutes', VeryActiveMinutes, 'INT64'),
        STRUCT('FairlyActiveMinutes', FairlyActiveMinutes, 'INT64'),
        STRUCT('LightlyActiveMinutes', LightlyActiveMinutes, 'INT64'),
        STRUCT('SedentaryMinutes', SedentaryMinutes, 'INT64'),
        STRUCT('Calories', Calories, 'INT64')
    ]) AS field
)

SELECT
    dataset,
    COUNT(*) AS total_cells,
    COUNTIF(raw_value IS NULL OR TRIM(raw_value) = '') AS missing_values,
    COUNTIF(
        raw_value IS NOT NULL
        AND TRIM(raw_value) != ''
        AND expected_type = 'INT64'
        AND SAFE_CAST(raw_value AS INT64) IS NULL
    ) AS invalid_integer_values,
    COUNTIF(
        raw_value IS NOT NULL
        AND TRIM(raw_value) != ''
        AND expected_type = 'FLOAT64'
        AND SAFE_CAST(raw_value AS FLOAT64) IS NULL
    ) AS invalid_decimal_values
FROM column_values
GROUP BY dataset
ORDER BY dataset;


-- Check duplicate user-date keys within each export

WITH combined_data AS (
    SELECT
        'Period 1' AS dataset,
        Id,
        SAFE.PARSE_DATE('%m/%d/%Y', ActivityDate) AS activity_date
    FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_1`

    UNION ALL

    SELECT
        'Period 2' AS dataset,
        Id,
        SAFE.PARSE_DATE('%m/%d/%Y', ActivityDate) AS activity_date
    FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_2`
),

key_counts AS (
    SELECT
        dataset,
        Id,
        activity_date,
        COUNT(*) AS occurrences
    FROM combined_data
    GROUP BY dataset, Id, activity_date
)

SELECT
    dataset,
    COUNT(*) AS distinct_keys,
    COUNTIF(occurrences > 1) AS duplicated_keys,
    SUM(IF(occurrences > 1, occurrences, 0)) AS rows_with_duplicate_keys,
    SUM(occurrences - 1) AS excess_duplicate_rows
FROM key_counts
GROUP BY dataset
ORDER BY dataset;


-- Identify overlapping and conflicting daily activity records

WITH overlapping_records AS (
    SELECT
        p1.Id,
        SAFE.PARSE_DATE('%m/%d/%Y', p1.ActivityDate) AS activity_date,

        EXISTS (
            SELECT 1
            FROM UNNEST([
                STRUCT(p1.TotalSteps AS v1, p2.TotalSteps AS v2),
                STRUCT(p1.TotalDistance, p2.TotalDistance),
                STRUCT(p1.TrackerDistance, p2.TrackerDistance),
                STRUCT(p1.LoggedActivitiesDistance, p2.LoggedActivitiesDistance),
                STRUCT(p1.VeryActiveDistance, p2.VeryActiveDistance),
                STRUCT(p1.ModeratelyActiveDistance, p2.ModeratelyActiveDistance),
                STRUCT(p1.LightActiveDistance, p2.LightActiveDistance),
                STRUCT(p1.SedentaryActiveDistance, p2.SedentaryActiveDistance),
                STRUCT(p1.VeryActiveMinutes, p2.VeryActiveMinutes),
                STRUCT(p1.FairlyActiveMinutes, p2.FairlyActiveMinutes),
                STRUCT(p1.LightlyActiveMinutes, p2.LightlyActiveMinutes),
                STRUCT(p1.SedentaryMinutes, p2.SedentaryMinutes),
                STRUCT(p1.Calories, p2.Calories)
            ]) AS comparison
            WHERE SAFE_CAST(comparison.v1 AS FLOAT64)
                IS DISTINCT FROM
                  SAFE_CAST(comparison.v2 AS FLOAT64)
        ) AS is_conflicting

    FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_1` AS p1

    INNER JOIN `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_2` AS p2
        ON p1.Id = p2.Id
        AND SAFE.PARSE_DATE('%m/%d/%Y', p1.ActivityDate)
          = SAFE.PARSE_DATE('%m/%d/%Y', p2.ActivityDate)
)

SELECT
    COUNT(*) AS overlapping_records,
    COUNT(DISTINCT activity_date) AS overlapping_days,
    COUNTIF(NOT is_conflicting) AS identical_records,
    COUNTIF(is_conflicting) AS conflicting_records
FROM overlapping_records;


-- Investigate conflicting records across the two exports

SELECT
    p1.Id,
    SAFE.PARSE_DATE('%m/%d/%Y', p1.ActivityDate) AS activity_date,

    CAST(p1.TotalSteps AS INT64) AS steps_period_1,
    CAST(p2.TotalSteps AS INT64) AS steps_period_2,

    CAST(p2.TotalSteps AS INT64)
        - CAST(p1.TotalSteps AS INT64) AS steps_difference,

    CAST(p1.Calories AS INT64) AS calories_period_1,
    CAST(p2.Calories AS INT64) AS calories_period_2,

    CAST(p2.Calories AS INT64)
        - CAST(p1.Calories AS INT64) AS calories_difference,

    CAST(p1.VeryActiveMinutes AS INT64)
        + CAST(p1.FairlyActiveMinutes AS INT64)
        + CAST(p1.LightlyActiveMinutes AS INT64)
        + CAST(p1.SedentaryMinutes AS INT64)
        AS total_minutes_period_1,

    CAST(p2.VeryActiveMinutes AS INT64)
        + CAST(p2.FairlyActiveMinutes AS INT64)
        + CAST(p2.LightlyActiveMinutes AS INT64)
        + CAST(p2.SedentaryMinutes AS INT64)
        AS total_minutes_period_2

FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_1` AS p1

INNER JOIN `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_2` AS p2
    ON p1.Id = p2.Id
    AND SAFE.PARSE_DATE('%m/%d/%Y', p1.ActivityDate)
      = SAFE.PARSE_DATE('%m/%d/%Y', p2.ActivityDate)

ORDER BY p1.Id;


-- Check numerical anomalies and daily activity consistency

WITH combined_data AS (
    SELECT 'Period 1' AS dataset, *
    FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_1`

    UNION ALL

    SELECT 'Period 2' AS dataset, *
    FROM `bellabeat-analytics-516011.bellabeat_raw.daily_activity_period_2`
),

typed_data AS (
    SELECT
        dataset,
        Id,
        SAFE.PARSE_DATE('%m/%d/%Y', ActivityDate) AS activity_date,

        CAST(TotalSteps AS INT64) AS total_steps,
        CAST(Calories AS INT64) AS calories,

        CAST(TotalDistance AS FLOAT64) AS total_distance,
        CAST(TrackerDistance AS FLOAT64) AS tracker_distance,
        CAST(LoggedActivitiesDistance AS FLOAT64) AS logged_distance,
        CAST(VeryActiveDistance AS FLOAT64) AS very_active_distance,
        CAST(ModeratelyActiveDistance AS FLOAT64) AS moderately_active_distance,
        CAST(LightActiveDistance AS FLOAT64) AS light_active_distance,
        CAST(SedentaryActiveDistance AS FLOAT64) AS sedentary_distance,

        CAST(VeryActiveMinutes AS INT64) AS very_active_minutes,
        CAST(FairlyActiveMinutes AS INT64) AS fairly_active_minutes,
        CAST(LightlyActiveMinutes AS INT64) AS lightly_active_minutes,
        CAST(SedentaryMinutes AS INT64) AS sedentary_minutes

    FROM combined_data
),

activity_checks AS (
    SELECT
        *,
        very_active_minutes
            + fairly_active_minutes
            + lightly_active_minutes
            + sedentary_minutes AS total_minutes
    FROM typed_data
)

SELECT
    dataset,

    COUNTIF(total_steps < 0) AS negative_steps,

    COUNTIF(
        LEAST(
            total_distance,
            tracker_distance,
            logged_distance,
            very_active_distance,
            moderately_active_distance,
            light_active_distance,
            sedentary_distance
        ) < 0
    ) AS negative_distances,

    COUNTIF(
        LEAST(
            very_active_minutes,
            fairly_active_minutes,
            lightly_active_minutes,
            sedentary_minutes
        ) < 0
    ) AS negative_minutes,

    COUNTIF(calories < 0) AS negative_calories,

    COUNTIF(total_minutes > 1440) AS minutes_above_24h,

    COUNTIF(total_minutes < 1440) AS minutes_below_24h,

    COUNTIF(total_steps = 0) AS zero_steps,

    COUNTIF(calories = 0) AS zero_calories,

    COUNTIF(
        total_steps = 0
        AND calories = 0
    ) AS zero_steps_and_calories

FROM activity_checks
GROUP BY dataset
ORDER BY dataset;