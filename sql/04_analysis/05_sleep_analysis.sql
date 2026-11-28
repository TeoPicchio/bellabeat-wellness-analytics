-- Bellabeat - Sleep Analysis
-- Phase 4: Analyze

-- 1. Distribution of recorded sleep duration

WITH sleep_categories AS (

    SELECT
        user_id,
        activity_date,
        total_minutes_asleep,
        total_time_in_bed,
        sleep_efficiency_pct,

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
    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(
        SAFE_DIVIDE(
            COUNT(*),
            SUM(COUNT(*)) OVER ()
        ) * 100, 2
    ) AS percentage_of_sleep_records,

    ROUND(AVG(total_minutes_asleep) / 60, 2)
        AS avg_sleep_hours,

    ROUND(AVG(total_time_in_bed) / 60, 2)
        AS avg_hours_in_bed,

    ROUND(AVG(sleep_efficiency_pct), 2)
        AS avg_sleep_efficiency_pct

FROM sleep_categories

GROUP BY sleep_category, category_order
ORDER BY category_order;


-- 2. Sleep patterns by day of the week

SELECT
    day_of_week,

    MOD(
        EXTRACT(DAYOFWEEK FROM activity_date) + 5,
        7
    ) + 1 AS weekday_order,

    is_weekend,

    COUNT(*) AS sleep_records,
    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(AVG(total_minutes_asleep) / 60, 2)
        AS avg_sleep_hours,

    ROUND(AVG(total_time_in_bed) / 60, 2)
        AS avg_hours_in_bed,

    ROUND(
        AVG(total_time_in_bed - total_minutes_asleep), 2
    ) AS avg_recorded_non_sleep_minutes_in_bed,

    ROUND(AVG(sleep_efficiency_pct), 2)
        AS avg_sleep_efficiency_pct,

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(total_minutes_asleep < 420),
            COUNT(*)
        ) * 100, 2
    ) AS below_7_hours_pct

FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

WHERE has_sleep_data

GROUP BY day_of_week, weekday_order, is_weekend
ORDER BY weekday_order;


