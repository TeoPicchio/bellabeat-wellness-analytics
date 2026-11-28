-- Bellabeat - Tableau Activity Exports
-- Phase 5: Share

-- 1. Output: daily_steps_distribution.csv

WITH step_categories AS (
    SELECT
        total_steps,

        CASE
            WHEN total_steps < 5000 THEN 'Below 5,000'
            WHEN total_steps < 7500 THEN '5,000-7,499'
            WHEN total_steps < 10000 THEN '7,500-9,999'
            WHEN total_steps < 12500 THEN '10,000-12,499'
            ELSE '12,500 and above'
        END AS step_category,

        CASE
            WHEN total_steps < 5000 THEN 1
            WHEN total_steps < 7500 THEN 2
            WHEN total_steps < 10000 THEN 3
            WHEN total_steps < 12500 THEN 4
            ELSE 5
        END AS category_order

    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`
    WHERE NOT zero_steps_and_calories
)

SELECT
    step_category,
    category_order,
    COUNT(*) AS daily_records,

    ROUND(
        SAFE_DIVIDE(COUNT(*), SUM(COUNT(*)) OVER ()) * 100,
        2
    ) AS percentage_of_days,

    ROUND(AVG(total_steps), 2) AS avg_daily_steps

FROM step_categories
GROUP BY step_category, category_order
ORDER BY category_order;



-- 2. Output: weekly_activity.csv

SELECT
    day_of_week,

    MOD(
        EXTRACT(DAYOFWEEK FROM activity_date) + 5, 7
    ) + 1 AS weekday_order,

    is_weekend,
    COUNT(*) AS daily_records,
    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(AVG(total_steps), 2)
        AS avg_daily_steps,

    ROUND(AVG(total_distance), 2)
        AS avg_daily_distance_km,

    ROUND(AVG(calories), 2)
        AS avg_daily_calories,

    ROUND(AVG(total_active_minutes), 2)
        AS avg_active_minutes,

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

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(total_steps >= 10000),
            COUNT(*)
        ) * 100, 2
    ) AS days_reaching_10000_steps_pct

FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

WHERE NOT zero_steps_and_calories

GROUP BY day_of_week, weekday_order, is_weekend
ORDER BY weekday_order;



-- 3. Output: hourly_activity.csv

SELECT
    hour_of_day,
    FORMAT('%02d:00', hour_of_day) AS hour_label,

    COUNT(*) AS hourly_records,
    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(AVG(total_steps), 2)
        AS avg_hourly_steps,

    ROUND(AVG(calories), 2)
        AS avg_hourly_calories,

    ROUND(AVG(total_intensity), 2)
        AS avg_total_intensity,

    ROUND(AVG(average_intensity), 4)
        AS avg_activity_intensity,

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(total_steps = 0),
            COUNT(*)
        ) * 100, 2
    ) AS zero_steps_hours_pct

FROM `bellabeat-analytics-516011.bellabeat_analytics.hourly_wellness`

GROUP BY hour_of_day
ORDER BY hour_of_day;



-- 4. Output: sedentary_distribution.csv

WITH sedentary_categories AS (

    SELECT
        total_steps,
        total_active_minutes,
        sedentary_minutes,
        sedentary_share_pct,

        CASE
            WHEN sedentary_share_pct IS NULL THEN 'Unavailable'
            WHEN sedentary_share_pct < 60 THEN 'Below 60%'
            WHEN sedentary_share_pct < 75 THEN '60% to below 75%'
            WHEN sedentary_share_pct < 90 THEN '75% to below 90%'
            ELSE '90% and above'
        END AS sedentary_category,

        CASE
            WHEN sedentary_share_pct IS NULL THEN 5
            WHEN sedentary_share_pct < 60 THEN 1
            WHEN sedentary_share_pct < 75 THEN 2
            WHEN sedentary_share_pct < 90 THEN 3
            ELSE 4
        END AS category_order

    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

    WHERE NOT zero_steps_and_calories
)

SELECT
    sedentary_category,
    category_order,
    COUNT(*) AS daily_records,

    ROUND(
        SAFE_DIVIDE(COUNT(*), SUM(COUNT(*)) OVER ()) * 100,
        2
    ) AS percentage_of_days,

    ROUND(AVG(total_steps), 2)
        AS avg_daily_steps,

    ROUND(AVG(total_active_minutes), 2)
        AS avg_active_minutes,

    ROUND(AVG(sedentary_minutes), 2)
        AS avg_sedentary_minutes,

    ROUND(AVG(sedentary_share_pct), 2)
        AS avg_sedentary_share_pct

FROM sedentary_categories

GROUP BY sedentary_category, category_order
ORDER BY category_order;



-- 5. Output: energy_correlations.csv

WITH centred_data AS (

    SELECT
        user_id,
        total_steps,
        total_active_minutes,
        very_active_minutes,
        sedentary_minutes,
        calories,

        total_steps - AVG(total_steps) OVER (
            PARTITION BY user_id
        ) AS steps_deviation,

        total_active_minutes - AVG(total_active_minutes) OVER (
            PARTITION BY user_id
        ) AS active_deviation,

        very_active_minutes - AVG(very_active_minutes) OVER (
            PARTITION BY user_id
        ) AS very_active_deviation,

        sedentary_minutes - AVG(sedentary_minutes) OVER (
            PARTITION BY user_id
        ) AS sedentary_deviation,

        calories - AVG(calories) OVER (
            PARTITION BY user_id
        ) AS calories_deviation

    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

    WHERE NOT zero_steps_and_calories
),

correlations AS (

    SELECT
        COUNT(*) AS daily_records,
        COUNT(DISTINCT user_id) AS unique_users,

        CORR(total_steps, calories) AS steps_overall,
        CORR(steps_deviation, calories_deviation) AS steps_within,

        CORR(total_active_minutes, calories) AS active_overall,
        CORR(active_deviation, calories_deviation) AS active_within,

        CORR(very_active_minutes, calories) AS very_active_overall,
        CORR(very_active_deviation, calories_deviation) AS very_active_within,

        CORR(sedentary_minutes, calories) AS sedentary_overall,
        CORR(sedentary_deviation, calories_deviation) AS sedentary_within

    FROM centred_data
)

SELECT
    metric.metric_name,
    metric.metric_order,

    ROUND(metric.overall_corr, 4)
        AS overall_correlation,

    ROUND(metric.within_corr, 4)
        AS within_user_correlation,

    daily_records,
    unique_users

FROM correlations

CROSS JOIN UNNEST([
    STRUCT(
        'Total Steps' AS metric_name,
        1 AS metric_order,
        steps_overall AS overall_corr,
        steps_within AS within_corr
    ),
    STRUCT(
        'Total Active Minutes', 2,
        active_overall, active_within
    ),
    STRUCT(
        'Very Active Minutes', 3,
        very_active_overall, very_active_within
    ),
    STRUCT(
        'Sedentary Minutes', 4,
        sedentary_overall, sedentary_within
    )
]) AS metric

ORDER BY metric_order;