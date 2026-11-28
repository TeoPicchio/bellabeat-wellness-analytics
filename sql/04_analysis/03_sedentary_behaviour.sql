-- Bellabeat - Sedentary Behaviour Analysis
-- Phase 4: Analyze

-- 1. Distribution of recorded sedentary behaviour

WITH sedentary_categories AS (

    SELECT
        user_id,
        activity_date,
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
        SAFE_DIVIDE(
            COUNT(*),
            SUM(COUNT(*)) OVER ()
        ) * 100, 2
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


-- 2. User-level weekday versus weekend comparison

WITH user_comparison AS (

    SELECT
        user_id,

        COUNTIF(NOT is_weekend) AS weekday_records,
        COUNTIF(is_weekend) AS weekend_records,

        AVG(
            IF(NOT is_weekend, sedentary_minutes, NULL)
        ) AS weekday_sedentary_minutes,

        AVG(
            IF(is_weekend, sedentary_minutes, NULL)
        ) AS weekend_sedentary_minutes,

        AVG(
            IF(NOT is_weekend, sedentary_share_pct, NULL)
        ) AS weekday_sedentary_share,

        AVG(
            IF(is_weekend, sedentary_share_pct, NULL)
        ) AS weekend_sedentary_share,

        AVG(
            IF(NOT is_weekend, total_active_minutes, NULL)
        ) AS weekday_active_minutes,

        AVG(
            IF(is_weekend, total_active_minutes, NULL)
        ) AS weekend_active_minutes

    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

    WHERE NOT zero_steps_and_calories

    GROUP BY user_id
)

SELECT
    COUNT(*) AS comparable_users,

    SUM(weekday_records) AS weekday_records,
    SUM(weekend_records) AS weekend_records,

    ROUND(AVG(weekday_sedentary_minutes), 2)
        AS avg_weekday_sedentary_minutes,

    ROUND(AVG(weekend_sedentary_minutes), 2)
        AS avg_weekend_sedentary_minutes,

    ROUND(AVG(weekday_sedentary_share), 2)
        AS avg_weekday_sedentary_share_pct,

    ROUND(AVG(weekend_sedentary_share), 2)
        AS avg_weekend_sedentary_share_pct,

    ROUND(
        AVG(
            weekend_sedentary_share
            - weekday_sedentary_share
        ), 2
    ) AS weekend_difference_pp,

    ROUND(AVG(weekday_active_minutes), 2)
        AS avg_weekday_active_minutes,

    ROUND(AVG(weekend_active_minutes), 2)
        AS avg_weekend_active_minutes,

    COUNTIF(
        weekend_sedentary_share > weekday_sedentary_share
    ) AS users_more_sedentary_on_weekends

FROM user_comparison

WHERE weekday_records > 0
    AND weekend_records > 0
    AND weekday_sedentary_share IS NOT NULL
    AND weekend_sedentary_share IS NOT NULL;



