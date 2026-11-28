-- Bellabeat - Overview and General KPIs
-- Phase 4: Analyze

-- 1. Dataset overview and recording coverage

SELECT
    COUNT(DISTINCT user_id) AS total_users,
    COUNT(*) AS total_daily_records,

    MIN(activity_date) AS start_date,
    MAX(activity_date) AS end_date,

    DATE_DIFF(
        MAX(activity_date),
        MIN(activity_date),
        DAY
    ) + 1 AS observation_period_days,

    COUNTIF(zero_steps_and_calories) AS flagged_records,

    COUNTIF(NOT zero_steps_and_calories)
        AS eligible_activity_records,

    COUNTIF(has_sleep_data) AS sleep_records,

    COUNT(DISTINCT IF(has_sleep_data, user_id, NULL))
        AS sleep_users,

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(has_sleep_data),
            COUNT(*)
        ) * 100, 2
    ) AS overall_sleep_coverage_pct,

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(
                has_sleep_data
                AND activity_date BETWEEN
                    DATE '2016-04-12' AND DATE '2016-05-12'
            ),
            COUNTIF(
                activity_date BETWEEN
                    DATE '2016-04-12' AND DATE '2016-05-12'
            )
        ) * 100, 2
    ) AS sleep_period_coverage_pct,

    (
        SELECT COUNT(*)
        FROM `bellabeat-analytics-516011.bellabeat_analytics.hourly_wellness`
    ) AS total_hourly_records

FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`;



-- 2. General wellness KPIs and sensitivity analysis

WITH activity_samples AS (

    SELECT
        'All records' AS sample,
        *
    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

    UNION ALL

    SELECT
        'Excluding flagged records' AS sample,
        *
    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`
    WHERE NOT zero_steps_and_calories
)

SELECT
    sample,

    COUNT(*) AS daily_records,
    COUNT(DISTINCT user_id) AS users,

    ROUND(AVG(total_steps), 2)
        AS avg_daily_steps,

    ROUND(AVG(total_distance), 2)
        AS avg_daily_distance_km,

    ROUND(AVG(calories), 2)
        AS avg_daily_calories,

    ROUND(AVG(total_active_minutes), 2)
        AS avg_daily_active_minutes,

    ROUND(AVG(very_active_minutes), 2)
        AS avg_very_active_minutes,

    ROUND(AVG(fairly_active_minutes), 2)
        AS avg_fairly_active_minutes,

    ROUND(AVG(lightly_active_minutes), 2)
        AS avg_lightly_active_minutes,

    ROUND(AVG(sedentary_minutes), 2)
        AS avg_sedentary_minutes,

    ROUND(AVG(sedentary_share_pct), 2)
        AS avg_sedentary_share_pct,

    ROUND(AVG(total_recorded_minutes), 2)
        AS avg_recorded_minutes

FROM activity_samples

GROUP BY sample
ORDER BY sample;



-- 3. User recording behaviour and general sleep KPIs

WITH user_summary AS (

    SELECT
        user_id,

        COUNT(*) AS recorded_activity_days,

        COUNTIF(NOT zero_steps_and_calories)
            AS eligible_activity_days,

        COUNTIF(has_sleep_data)
            AS recorded_sleep_days

    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

    GROUP BY user_id
)

SELECT
    COUNT(*) AS total_users,

    MIN(recorded_activity_days)
        AS min_recorded_activity_days,

    MAX(recorded_activity_days)
        AS max_recorded_activity_days,

    ROUND(AVG(recorded_activity_days), 2)
        AS avg_recorded_activity_days,

    COUNTIF(eligible_activity_days = 0)
        AS users_without_eligible_activity_days,

    COUNTIF(recorded_sleep_days > 0)
        AS users_with_sleep_data,

    COUNTIF(recorded_sleep_days = 0)
        AS users_without_sleep_data,

    MIN(NULLIF(recorded_sleep_days, 0))
        AS min_sleep_days_among_recording_users,

    MAX(recorded_sleep_days)
        AS max_recorded_sleep_days,

    ROUND(
        AVG(NULLIF(recorded_sleep_days, 0)), 2
    ) AS avg_sleep_days_among_recording_users,

    (
        SELECT ROUND(AVG(total_minutes_asleep) / 60, 2)
        FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`
        WHERE has_sleep_data
    ) AS avg_sleep_hours,

    (
        SELECT ROUND(AVG(total_time_in_bed) / 60, 2)
        FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`
        WHERE has_sleep_data
    ) AS avg_hours_in_bed,

    (
        SELECT ROUND(AVG(sleep_efficiency_pct), 2)
        FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`
        WHERE has_sleep_data
    ) AS avg_sleep_efficiency_pct

FROM user_summary;