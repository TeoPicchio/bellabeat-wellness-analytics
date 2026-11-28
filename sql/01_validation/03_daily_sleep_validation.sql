-- Bellabeat - Daily Sleep Validation
-- Purpose: Validate sleep records, data quality and key uniqueness

-- 1. Validate structure, coverage and numerical consistency

WITH parsed_data AS (

    SELECT
        NULLIF(TRIM(Id), '') AS user_id,

        SAFE.PARSE_DATETIME(
            '%m/%d/%Y %I:%M:%S %p',
            TRIM(SleepDay)
        ) AS sleep_datetime,

        SAFE_CAST(TotalSleepRecords AS INT64) AS total_sleep_records,
        SAFE_CAST(TotalMinutesAsleep AS INT64) AS total_minutes_asleep,
        SAFE_CAST(TotalTimeInBed AS INT64) AS total_time_in_bed,

        (
            NULLIF(TRIM(Id), '') IS NULL
            OR NULLIF(TRIM(SleepDay), '') IS NULL
            OR NULLIF(TRIM(TotalSleepRecords), '') IS NULL
            OR NULLIF(TRIM(TotalMinutesAsleep), '') IS NULL
            OR NULLIF(TRIM(TotalTimeInBed), '') IS NULL
        ) AS has_missing_values

    FROM `bellabeat-analytics-516011.bellabeat_raw.sleep_day_period_2`
)

SELECT
    COUNT(*) AS total_rows,

    (
        SELECT COUNT(*)
        FROM `bellabeat-analytics-516011.bellabeat_raw.INFORMATION_SCHEMA.COLUMNS`
        WHERE table_name = 'sleep_day_period_2'
    ) AS total_columns,

    COUNT(DISTINCT user_id) AS unique_users,

    MIN(DATE(sleep_datetime)) AS start_date,
    MAX(DATE(sleep_datetime)) AS end_date,

    COUNTIF(has_missing_values) AS rows_with_missing_values,

    COUNTIF(
        NOT has_missing_values
        AND sleep_datetime IS NULL
    ) AS invalid_datetimes,

    COUNTIF(
        NOT has_missing_values
        AND (
            total_sleep_records IS NULL
            OR total_minutes_asleep IS NULL
            OR total_time_in_bed IS NULL
        )
    ) AS invalid_numeric_records,

    COUNTIF(
        TIME(sleep_datetime) != TIME '00:00:00'
    ) AS non_midnight_timestamps,

    COUNTIF(
        total_sleep_records <= 0
        OR total_minutes_asleep < 0
        OR total_time_in_bed <= 0
    ) AS invalid_sleep_values,

    COUNTIF(
        total_minutes_asleep > total_time_in_bed
    ) AS sleep_duration_above_time_in_bed,

    COUNTIF(
        total_time_in_bed > 1440
    ) AS time_in_bed_above_24h,

    COUNTIF(
        total_minutes_asleep = 0
    ) AS zero_sleep_minutes,

    MIN(total_minutes_asleep) AS min_sleep_minutes,
    MAX(total_minutes_asleep) AS max_sleep_minutes,

    MIN(total_time_in_bed) AS min_time_in_bed,
    MAX(total_time_in_bed) AS max_time_in_bed

FROM parsed_data;


-- 2. Identify duplicate and conflicting daily sleep records

WITH parsed_data AS (

    SELECT
        NULLIF(TRIM(Id), '') AS user_id,

        DATE(
            SAFE.PARSE_DATETIME(
                '%m/%d/%Y %I:%M:%S %p',
                TRIM(SleepDay)
            )
        ) AS sleep_date,

        SAFE_CAST(TotalSleepRecords AS INT64) AS total_sleep_records,
        SAFE_CAST(TotalMinutesAsleep AS INT64) AS total_minutes_asleep,
        SAFE_CAST(TotalTimeInBed AS INT64) AS total_time_in_bed

    FROM `bellabeat-analytics-516011.bellabeat_raw.sleep_day_period_2`
),

record_groups AS (

    SELECT
        user_id,
        sleep_date,
        total_sleep_records,
        total_minutes_asleep,
        total_time_in_bed,
        COUNT(*) AS occurrences

    FROM parsed_data
    WHERE user_id IS NOT NULL
        AND sleep_date IS NOT NULL

    GROUP BY
        user_id,
        sleep_date,
        total_sleep_records,
        total_minutes_asleep,
        total_time_in_bed
),

key_counts AS (

    SELECT
        user_id,
        sleep_date,
        SUM(occurrences) AS total_records,
        COUNT(*) AS distinct_versions,
        SUM(occurrences - 1) AS repeated_identical_records

    FROM record_groups
    GROUP BY user_id, sleep_date
)

SELECT
    COUNT(*) AS distinct_user_date_keys,

    COUNTIF(total_records > 1) AS duplicated_keys,

    SUM(
        IF(total_records > 1, total_records, 0)
    ) AS rows_with_duplicate_keys,

    SUM(total_records - 1) AS excess_duplicate_rows,

    SUM(repeated_identical_records) AS identical_excess_rows,

    COUNTIF(distinct_versions > 1) AS conflicting_keys

FROM key_counts;