-- Bellabeat - User Segmentation
-- Phase 4: Analyze

-- 1. Create user-level behavioural profiles

CREATE OR REPLACE VIEW
    `bellabeat-analytics-516011.bellabeat_analytics.user_wellness_profiles` AS

WITH user_metrics AS (

    SELECT
        user_id,

        COUNT(*) AS recorded_activity_days,

        COUNTIF(NOT zero_steps_and_calories)
            AS eligible_activity_days,

        COUNTIF(has_sleep_data)
            AS recorded_sleep_days,

        AVG(IF(
            NOT zero_steps_and_calories,
            total_steps,
            NULL
        )) AS avg_daily_steps,

        AVG(IF(
            NOT zero_steps_and_calories,
            total_active_minutes,
            NULL
        )) AS avg_active_minutes,

        AVG(IF(
            NOT zero_steps_and_calories,
            sedentary_minutes,
            NULL
        )) AS avg_sedentary_minutes,

        AVG(IF(
            NOT zero_steps_and_calories,
            sedentary_share_pct,
            NULL
        )) AS avg_sedentary_share_pct,

        AVG(IF(
            NOT zero_steps_and_calories,
            calories,
            NULL
        )) AS avg_daily_calories,

        STDDEV_SAMP(IF(
            NOT zero_steps_and_calories,
            total_steps,
            NULL
        )) AS stddev_daily_steps,

        SAFE_DIVIDE(
            COUNTIF(
                NOT zero_steps_and_calories
                AND total_steps >= 10000
            ),
            COUNTIF(NOT zero_steps_and_calories)
        ) * 100 AS days_reaching_10000_steps_pct,

        AVG(IF(
            has_sleep_data,
            total_minutes_asleep,
            NULL
        )) / 60 AS avg_sleep_hours,

        AVG(IF(
            has_sleep_data,
            sleep_efficiency_pct,
            NULL
        )) AS avg_sleep_efficiency_pct

    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

    GROUP BY user_id
)

SELECT
    *,

    CASE
        WHEN avg_daily_steps IS NULL
            OR avg_sedentary_share_pct IS NULL
            THEN 'Insufficient observations'

        WHEN avg_daily_steps < 5000
            OR avg_sedentary_share_pct >= 90
            THEN 'Low movement / High sedentary share'

        WHEN avg_daily_steps < 10000
            THEN 'Intermediate movement'

        ELSE 'High movement'
    END AS preliminary_segment

FROM user_metrics;


-- 2. Segment characteristics and sensitivity analysis

WITH observation_thresholds AS (

    SELECT minimum_days
    FROM UNNEST([7, 14, 21]) AS minimum_days
),

segmented_users AS (

    SELECT
        t.minimum_days,
        u.*,

        CASE
            WHEN u.eligible_activity_days < t.minimum_days
                THEN 'Insufficient observations'

            ELSE u.preliminary_segment
        END AS user_segment

    FROM `bellabeat-analytics-516011.bellabeat_analytics.user_wellness_profiles` AS u

    CROSS JOIN observation_thresholds AS t
)

SELECT
    minimum_days,
    user_segment,

    COUNT(*) AS segment_users,

    ROUND(
        SAFE_DIVIDE(
            COUNT(*),
            SUM(COUNT(*)) OVER (
                PARTITION BY minimum_days
            )
        ) * 100, 2
    ) AS percentage_of_users,

    ROUND(AVG(eligible_activity_days), 2)
        AS avg_activity_days,

    ROUND(AVG(avg_daily_steps), 2)
        AS avg_daily_steps,

    ROUND(AVG(avg_active_minutes), 2)
        AS avg_active_minutes,

    ROUND(AVG(avg_sedentary_minutes), 2)
        AS avg_sedentary_minutes,

    ROUND(AVG(avg_sedentary_share_pct), 2)
        AS avg_sedentary_share_pct,

    ROUND(AVG(avg_daily_calories), 2)
        AS avg_daily_calories,

    ROUND(AVG(stddev_daily_steps), 2)
        AS avg_step_variability,

    ROUND(AVG(days_reaching_10000_steps_pct), 2)
        AS avg_days_reaching_10000_steps_pct,

    COUNTIF(recorded_sleep_days > 0)
        AS users_with_sleep_data,

    COUNTIF(recorded_sleep_days >= 5)
        AS users_with_sufficient_sleep_data,

    ROUND(
        AVG(IF(
            recorded_sleep_days >= 5,
            avg_sleep_hours,
            NULL
        )), 2
    ) AS avg_sleep_hours,

    ROUND(
        AVG(IF(
            recorded_sleep_days >= 5,
            avg_sleep_efficiency_pct,
            NULL
        )), 2
    ) AS avg_sleep_efficiency_pct

FROM segmented_users

GROUP BY minimum_days, user_segment

ORDER BY minimum_days, user_segment;