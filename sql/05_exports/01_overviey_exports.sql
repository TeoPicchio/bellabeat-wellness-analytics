-- Bellabeat - Tableau Overview Export
-- Phase 5: Share
-- Output: overview_kpis.csv

SELECT
    COUNT(DISTINCT user_id) AS total_users,
    COUNT(*) AS total_daily_records,
    COUNTIF(NOT zero_steps_and_calories)
        AS eligible_daily_records,

    MIN(activity_date) AS start_date,
    MAX(activity_date) AS end_date,

    DATE_DIFF(
        MAX(activity_date),
        MIN(activity_date),
        DAY
    ) + 1 AS observation_period_days,

    ROUND(AVG(IF(
        NOT zero_steps_and_calories,
        total_steps, NULL
    )), 2) AS avg_daily_steps,

    ROUND(AVG(IF(
        NOT zero_steps_and_calories,
        total_distance, NULL
    )), 2) AS avg_daily_distance_km,

    ROUND(AVG(IF(
        NOT zero_steps_and_calories,
        calories, NULL
    )), 2) AS avg_daily_calories,

    ROUND(AVG(IF(
        NOT zero_steps_and_calories,
        total_active_minutes, NULL
    )), 2) AS avg_active_minutes,

    ROUND(AVG(IF(
        NOT zero_steps_and_calories,
        sedentary_minutes, NULL
    )), 2) AS avg_sedentary_minutes,

    ROUND(AVG(IF(
        NOT zero_steps_and_calories,
        sedentary_share_pct, NULL
    )), 2) AS avg_sedentary_share_pct,

    COUNTIF(has_sleep_data) AS sleep_records,

    COUNT(DISTINCT IF(
        has_sleep_data, user_id, NULL
    )) AS sleep_users,

    ROUND(AVG(IF(
        has_sleep_data,
        total_minutes_asleep, NULL
    )) / 60, 2) AS avg_sleep_hours,

    ROUND(AVG(IF(
        has_sleep_data,
        total_time_in_bed, NULL
    )) / 60, 2) AS avg_hours_in_bed,

    ROUND(AVG(IF(
        has_sleep_data,
        sleep_efficiency_pct, NULL
    )), 2) AS avg_sleep_efficiency_pct,

    (
        SELECT COUNT(*)
        FROM `bellabeat-analytics-516011.bellabeat_analytics.hourly_wellness`
    ) AS total_hourly_records

FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`;