-- Bellabeat - User Segmentation Export
-- Phase 5: Share
-- Output: user_segments.csv

WITH segmented_users AS (

    SELECT
        *,

        CASE
            WHEN eligible_activity_days < 14
                THEN 'Insufficient observations'

            ELSE preliminary_segment
        END AS user_segment

    FROM `bellabeat-analytics-516011.bellabeat_analytics.user_wellness_profiles`
)

SELECT
    user_segment,

    CASE
        WHEN user_segment = 'Low movement / High sedentary share' THEN 1
        WHEN user_segment = 'Intermediate movement' THEN 2
        WHEN user_segment = 'High movement' THEN 3
        ELSE 4
    END AS segment_order,

    COUNT(*) AS segment_users,

    ROUND(
        SAFE_DIVIDE(COUNT(*), SUM(COUNT(*)) OVER ()) * 100,
        2
    ) AS percentage_of_users,

    IF(
        COUNT(*) >= 5,
        ROUND(AVG(eligible_activity_days), 2),
        NULL
    ) AS avg_activity_days,

    IF(
        COUNT(*) >= 5,
        ROUND(AVG(avg_daily_steps), 2),
        NULL
    ) AS avg_daily_steps,

    IF(
        COUNT(*) >= 5,
        ROUND(AVG(avg_active_minutes), 2),
        NULL
    ) AS avg_active_minutes,

    IF(
        COUNT(*) >= 5,
        ROUND(AVG(avg_sedentary_minutes), 2),
        NULL
    ) AS avg_sedentary_minutes,

    IF(
        COUNT(*) >= 5,
        ROUND(AVG(avg_sedentary_share_pct), 2),
        NULL
    ) AS avg_sedentary_share_pct,

    IF(
        COUNT(*) >= 5,
        ROUND(AVG(avg_daily_calories), 2),
        NULL
    ) AS avg_daily_calories,

    IF(
        COUNT(*) >= 5,
        ROUND(AVG(stddev_daily_steps), 2),
        NULL
    ) AS avg_step_variability,

    IF(
        COUNT(*) >= 5,
        ROUND(AVG(days_reaching_10000_steps_pct), 2),
        NULL
    ) AS avg_days_reaching_10000_steps_pct

FROM segmented_users

GROUP BY user_segment
ORDER BY segment_order;