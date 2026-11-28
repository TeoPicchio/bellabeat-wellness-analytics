-- Bellabeat - Integrated Wellness Analysis
-- Phase 4: Analyze

-- 1. Overall and within-user activity-sleep correlations

WITH matched_data AS (

    SELECT
        user_id,
        activity_date,
        total_steps,
        total_active_minutes,
        sedentary_share_pct,
        total_minutes_asleep,
        sleep_efficiency_pct

    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

    WHERE has_sleep_data
        AND NOT zero_steps_and_calories
        AND sedentary_share_pct IS NOT NULL
),

repeated_users AS (

    SELECT
        *

    FROM matched_data

    QUALIFY COUNT(*) OVER (
        PARTITION BY user_id
    ) >= 2
),

centred_data AS (

    SELECT
        user_id,

        total_steps - AVG(total_steps) OVER (
            PARTITION BY user_id
        ) AS total_steps,

        total_active_minutes - AVG(total_active_minutes) OVER (
            PARTITION BY user_id
        ) AS total_active_minutes,

        sedentary_share_pct - AVG(sedentary_share_pct) OVER (
            PARTITION BY user_id
        ) AS sedentary_share_pct,

        total_minutes_asleep - AVG(total_minutes_asleep) OVER (
            PARTITION BY user_id
        ) AS total_minutes_asleep,

        sleep_efficiency_pct - AVG(sleep_efficiency_pct) OVER (
            PARTITION BY user_id
        ) AS sleep_efficiency_pct

    FROM repeated_users
),

comparison_data AS (

    SELECT
        'Overall - All matched observations' AS analysis_type,
        user_id,
        total_steps,
        total_active_minutes,
        sedentary_share_pct,
        total_minutes_asleep,
        sleep_efficiency_pct

    FROM matched_data

    UNION ALL

    SELECT
        'Overall - Repeated users',
        user_id,
        total_steps,
        total_active_minutes,
        sedentary_share_pct,
        total_minutes_asleep,
        sleep_efficiency_pct

    FROM repeated_users

    UNION ALL

    SELECT
        'Within-user - Repeated users',
        user_id,
        total_steps,
        total_active_minutes,
        sedentary_share_pct,
        total_minutes_asleep,
        sleep_efficiency_pct

    FROM centred_data
)

SELECT
    analysis_type,
    COUNT(*) AS matched_records,
    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(
        CORR(total_steps, total_minutes_asleep), 4
    ) AS steps_sleep_duration_corr,

    ROUND(
        CORR(total_steps, sleep_efficiency_pct), 4
    ) AS steps_sleep_efficiency_corr,

    ROUND(
        CORR(total_active_minutes, total_minutes_asleep), 4
    ) AS active_minutes_sleep_duration_corr,

    ROUND(
        CORR(total_active_minutes, sleep_efficiency_pct), 4
    ) AS active_minutes_sleep_efficiency_corr,

    ROUND(
        CORR(sedentary_share_pct, total_minutes_asleep), 4
    ) AS sedentary_share_sleep_duration_corr,

    ROUND(
        CORR(sedentary_share_pct, sleep_efficiency_pct), 4
    ) AS sedentary_share_sleep_efficiency_corr

FROM comparison_data

GROUP BY analysis_type
ORDER BY analysis_type;


-- 2. Activity patterns by recorded sleep duration

WITH sleep_activity_data AS (

    SELECT
        *,

        CASE
            WHEN total_minutes_asleep < 360 THEN 'Below 6 hours'
            WHEN total_minutes_asleep < 420 THEN '6 to below 7 hours'
            WHEN total_minutes_asleep < 540 THEN '7 to below 9 hours'
            ELSE '9 hours and above'
        END AS sleep_category,

        CASE
            WHEN total_minutes_asleep < 360 THEN 1
            WHEN total_minutes_asleep < 420 THEN 2
            WHEN total_minutes_asleep < 540 THEN 3
            ELSE 4
        END AS category_order

    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

    WHERE has_sleep_data
)

SELECT
    sleep_category,
    category_order,

    COUNT(*) AS sleep_records,

    COUNTIF(NOT zero_steps_and_calories)
        AS eligible_activity_records,

    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(AVG(total_minutes_asleep) / 60, 2)
        AS avg_sleep_hours,

    ROUND(AVG(total_time_in_bed) / 60, 2)
        AS avg_hours_in_bed,

    ROUND(AVG(sleep_efficiency_pct), 2)
        AS avg_sleep_efficiency_pct,

    ROUND(
        AVG(IF(
            NOT zero_steps_and_calories,
            total_steps,
            NULL
        )), 2
    ) AS avg_daily_steps,

    ROUND(
        AVG(IF(
            NOT zero_steps_and_calories,
            total_active_minutes,
            NULL
        )), 2
    ) AS avg_active_minutes,

    ROUND(
        AVG(IF(
            NOT zero_steps_and_calories,
            sedentary_share_pct,
            NULL
        )), 2
    ) AS avg_sedentary_share_pct,

    ROUND(
        AVG(IF(
            NOT zero_steps_and_calories,
            calories,
            NULL
        )), 2
    ) AS avg_estimated_calories

FROM sleep_activity_data

GROUP BY sleep_category, category_order
ORDER BY category_order;


