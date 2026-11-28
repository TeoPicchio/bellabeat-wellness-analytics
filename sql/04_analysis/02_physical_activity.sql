-- Bellabeat - Physical Activity Analysis
-- Phase 4: Analyze

-- 1. Distribution of daily step counts

WITH step_categories AS (

    SELECT
        user_id,
        activity_date,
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
        SAFE_DIVIDE(
            COUNT(*),
            SUM(COUNT(*)) OVER ()
        ) * 100, 2
    ) AS percentage_of_days,

    ROUND(AVG(total_steps), 2) AS avg_daily_steps

FROM step_categories

GROUP BY step_category, category_order
ORDER BY category_order;


-- 2. Physical activity patterns by day of the week

SELECT
    day_of_week,

    MOD(
        EXTRACT(DAYOFWEEK FROM activity_date) + 5,
        7
    ) + 1 AS weekday_order,

    is_weekend,

    COUNT(*) AS daily_records,
    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(AVG(total_steps), 2)
        AS avg_daily_steps,

    ROUND(AVG(total_distance), 2)
        AS avg_daily_distance_km,

    ROUND(AVG(total_active_minutes), 2)
        AS avg_active_minutes,

    ROUND(AVG(very_active_minutes), 2)
        AS avg_very_active_minutes,

    ROUND(AVG(fairly_active_minutes), 2)
        AS avg_fairly_active_minutes,

    ROUND(AVG(lightly_active_minutes), 2)
        AS avg_lightly_active_minutes,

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



-- 3. Physical activity patterns by hour of the day

SELECT
    hour_of_day,

    COUNT(*) AS hourly_records,
    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(AVG(total_steps), 2)
        AS avg_hourly_steps,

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