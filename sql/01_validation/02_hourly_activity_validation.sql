-- Bellabeat - Hourly Activity Validation
-- Purpose: Validate raw schemas, data quality and relationships
-- Source: Raw hourly activity tables

-- 1. Validate table schemas

SELECT
    table_name,
    COUNT(*) AS total_columns,
    COUNTIF(data_type = 'STRING') AS string_columns,
    COUNTIF(data_type != 'STRING') AS other_columns
FROM `bellabeat-analytics-516011.bellabeat_raw.INFORMATION_SCHEMA.COLUMNS`
WHERE STARTS_WITH(table_name, 'hourly_')
GROUP BY table_name
ORDER BY table_name;


-- 2. Validate row counts, users, temporal coverage,
-- missing values and numeric conversions

WITH combined_data AS (

    SELECT
        'Steps' AS metric,
        _TABLE_SUFFIX AS source_period,
        Id,
        ActivityHour,
        StepTotal AS primary_value,
        CAST(NULL AS STRING) AS secondary_value
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_steps_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')

    UNION ALL

    SELECT
        'Calories',
        _TABLE_SUFFIX,
        Id,
        ActivityHour,
        Calories,
        CAST(NULL AS STRING)
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_calories_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')

    UNION ALL

    SELECT
        'Intensities',
        _TABLE_SUFFIX,
        Id,
        ActivityHour,
        TotalIntensity,
        AverageIntensity
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_intensities_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')
),

parsed_data AS (

    SELECT
        *,
        SAFE.PARSE_DATETIME(
            '%m/%d/%Y %I:%M:%S %p',
            TRIM(ActivityHour)
        ) AS activity_hour
    FROM combined_data
)

SELECT
    metric,
    source_period,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT NULLIF(TRIM(Id), '')) AS unique_users,

    MIN(activity_hour) AS start_datetime,
    MAX(activity_hour) AS end_datetime,

    COUNTIF(
        Id IS NULL OR TRIM(Id) = ''
        OR ActivityHour IS NULL OR TRIM(ActivityHour) = ''
        OR primary_value IS NULL OR TRIM(primary_value) = ''
        OR (
            metric = 'Intensities'
            AND (secondary_value IS NULL OR TRIM(secondary_value) = '')
        )
    ) AS rows_with_missing_values,

    COUNTIF(
        ActivityHour IS NOT NULL
        AND TRIM(ActivityHour) != ''
        AND activity_hour IS NULL
    ) AS invalid_datetimes,

    COUNTIF(
        primary_value IS NOT NULL
        AND TRIM(primary_value) != ''
        AND SAFE_CAST(primary_value AS INT64) IS NULL
    ) AS invalid_integer_values,

    COUNTIF(
        metric = 'Intensities'
        AND secondary_value IS NOT NULL
        AND TRIM(secondary_value) != ''
        AND SAFE_CAST(secondary_value AS FLOAT64) IS NULL
    ) AS invalid_decimal_values

FROM parsed_data

GROUP BY metric, source_period
ORDER BY metric, source_period;


-- 3. Validate key uniqueness and cross-table coverage

WITH combined_keys AS (

    SELECT
        'Steps' AS metric,
        _TABLE_SUFFIX AS source_period,
        Id,
        ActivityHour
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_steps_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')

    UNION ALL

    SELECT
        'Calories',
        _TABLE_SUFFIX,
        Id,
        ActivityHour
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_calories_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')

    UNION ALL

    SELECT
        'Intensities',
        _TABLE_SUFFIX,
        Id,
        ActivityHour
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_intensities_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')
),

parsed_keys AS (

    SELECT
        metric,
        source_period,
        NULLIF(TRIM(Id), '') AS user_id,
        SAFE.PARSE_DATETIME(
            '%m/%d/%Y %I:%M:%S %p',
            TRIM(ActivityHour)
        ) AS activity_hour
    FROM combined_keys
),

key_counts AS (

    SELECT
        source_period,
        user_id,
        activity_hour,

        COUNTIF(metric = 'Steps') AS steps_records,
        COUNTIF(metric = 'Calories') AS calories_records,
        COUNTIF(metric = 'Intensities') AS intensity_records

    FROM parsed_keys
    WHERE user_id IS NOT NULL
        AND activity_hour IS NOT NULL

    GROUP BY source_period, user_id, activity_hour
)

SELECT
    source_period,
    COUNT(*) AS distinct_hourly_keys,

    COUNTIF(steps_records > 1) AS duplicated_steps_keys,
    COUNTIF(calories_records > 1) AS duplicated_calories_keys,
    COUNTIF(intensity_records > 1) AS duplicated_intensity_keys,

    COUNTIF(steps_records = 0) AS missing_steps_keys,
    COUNTIF(calories_records = 0) AS missing_calories_keys,
    COUNTIF(intensity_records = 0) AS missing_intensity_keys,

    COUNTIF(
        steps_records = 1
        AND calories_records = 1
        AND intensity_records = 1
    ) AS perfectly_matching_keys

FROM key_counts
GROUP BY source_period
ORDER BY source_period;


-- 4. Identify overlapping and conflicting hourly records

WITH combined_data AS (

    SELECT
        'Steps' AS metric,
        _TABLE_SUFFIX AS source_period,
        Id AS user_id,
        ActivityHour,
        CAST(StepTotal AS INT64) AS primary_value,
        CAST(NULL AS FLOAT64) AS secondary_value
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_steps_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')

    UNION ALL

    SELECT
        'Calories',
        _TABLE_SUFFIX,
        Id,
        ActivityHour,
        CAST(Calories AS INT64),
        CAST(NULL AS FLOAT64)
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_calories_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')

    UNION ALL

    SELECT
        'Intensities',
        _TABLE_SUFFIX,
        Id,
        ActivityHour,
        CAST(TotalIntensity AS INT64),
        CAST(AverageIntensity AS FLOAT64)
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_intensities_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')
),

typed_data AS (

    SELECT
        *,
        PARSE_DATETIME(
            '%m/%d/%Y %I:%M:%S %p',
            TRIM(ActivityHour)
        ) AS activity_hour
    FROM combined_data
),

overlapping_records AS (

    SELECT
        p1.metric,
        p1.user_id,
        p1.activity_hour,

        (
            p1.primary_value IS DISTINCT FROM p2.primary_value
            OR
            p1.secondary_value IS DISTINCT FROM p2.secondary_value
        ) AS is_conflicting

    FROM typed_data AS p1

    INNER JOIN typed_data AS p2
        ON p1.metric = p2.metric
        AND p1.user_id = p2.user_id
        AND p1.activity_hour = p2.activity_hour

    WHERE p1.source_period = '1'
        AND p2.source_period = '2'
)

SELECT
    metric,
    COUNT(*) AS overlapping_records,
    COUNTIF(NOT is_conflicting) AS identical_records,
    COUNTIF(is_conflicting) AS conflicting_records,
    MIN(activity_hour) AS first_overlapping_hour,
    MAX(activity_hour) AS last_overlapping_hour
FROM overlapping_records
GROUP BY metric
ORDER BY metric;


-- 5. Check numerical anomalies and hourly consistency

WITH combined_data AS (

    SELECT
        'Steps' AS metric,
        _TABLE_SUFFIX AS source_period,
        ActivityHour,
        CAST(StepTotal AS INT64) AS primary_value,
        CAST(NULL AS FLOAT64) AS secondary_value
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_steps_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')

    UNION ALL

    SELECT
        'Calories',
        _TABLE_SUFFIX,
        ActivityHour,
        CAST(Calories AS INT64),
        CAST(NULL AS FLOAT64)
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_calories_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')

    UNION ALL

    SELECT
        'Intensities',
        _TABLE_SUFFIX,
        ActivityHour,
        CAST(TotalIntensity AS INT64),
        CAST(AverageIntensity AS FLOAT64)
    FROM `bellabeat-analytics-516011.bellabeat_raw.hourly_intensities_period_*`
    WHERE _TABLE_SUFFIX IN ('1', '2')
),

typed_data AS (

    SELECT
        *,
        PARSE_DATETIME(
            '%m/%d/%Y %I:%M:%S %p',
            TRIM(ActivityHour)
        ) AS activity_hour
    FROM combined_data
)

SELECT
    metric,
    source_period,
    COUNT(*) AS total_rows,

    COUNTIF(primary_value < 0) AS negative_primary_values,
    COUNTIF(secondary_value < 0) AS negative_secondary_values,

    COUNTIF(primary_value = 0) AS zero_primary_values,
    COUNTIF(secondary_value = 0) AS zero_secondary_values,

    MIN(primary_value) AS min_primary_value,
    MAX(primary_value) AS max_primary_value,
    ROUND(AVG(primary_value), 2) AS avg_primary_value,

    MIN(secondary_value) AS min_secondary_value,
    MAX(secondary_value) AS max_secondary_value,
    ROUND(AVG(secondary_value), 4) AS avg_secondary_value,

    COUNTIF(
        EXTRACT(MINUTE FROM activity_hour) != 0
        OR EXTRACT(SECOND FROM activity_hour) != 0
    ) AS misaligned_hourly_records

FROM typed_data
GROUP BY metric, source_period
ORDER BY metric, source_period;