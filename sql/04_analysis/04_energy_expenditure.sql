-- Bellabeat - Energy Expenditure Analysis
-- Phase 4: Analyze

-- 1. Correlation between physical activity and energy expenditure

WITH activity_data AS (

    SELECT
        user_id,
        total_steps,
        total_distance,
        total_active_minutes,
        very_active_minutes,
        fairly_active_minutes,
        lightly_active_minutes,
        sedentary_minutes,
        calories

    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

    WHERE NOT zero_steps_and_calories
)

SELECT
    COUNT(*) AS daily_records,
    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(
        CORR(total_steps, calories), 4
    ) AS steps_calories_corr,

    ROUND(
        CORR(total_distance, calories), 4
    ) AS distance_calories_corr,

    ROUND(
        CORR(total_active_minutes, calories), 4
    ) AS active_minutes_calories_corr,

    ROUND(
        CORR(very_active_minutes, calories), 4
    ) AS very_active_calories_corr,

    ROUND(
        CORR(fairly_active_minutes, calories), 4
    ) AS fairly_active_calories_corr,

    ROUND(
        CORR(lightly_active_minutes, calories), 4
    ) AS lightly_active_calories_corr,

    ROUND(
        CORR(sedentary_minutes, calories), 4
    ) AS sedentary_minutes_calories_corr

FROM activity_data;


-- 2. Within-user activity and energy expenditure correlations

WITH centred_data AS (

    SELECT
        user_id,

        total_steps - AVG(total_steps) OVER (
            PARTITION BY user_id
        ) AS steps_deviation,

        total_active_minutes - AVG(total_active_minutes) OVER (
            PARTITION BY user_id
        ) AS active_minutes_deviation,

        very_active_minutes - AVG(very_active_minutes) OVER (
            PARTITION BY user_id
        ) AS very_active_deviation,

        sedentary_minutes - AVG(sedentary_minutes) OVER (
            PARTITION BY user_id
        ) AS sedentary_minutes_deviation,

        calories - AVG(calories) OVER (
            PARTITION BY user_id
        ) AS calories_deviation

    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

    WHERE NOT zero_steps_and_calories
)

SELECT
    COUNT(*) AS daily_records,
    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(
        CORR(steps_deviation, calories_deviation), 4
    ) AS within_user_steps_calories_corr,

    ROUND(
        CORR(active_minutes_deviation, calories_deviation), 4
    ) AS within_user_active_minutes_calories_corr,

    ROUND(
        CORR(very_active_deviation, calories_deviation), 4
    ) AS within_user_very_active_calories_corr,

    ROUND(
        CORR(sedentary_minutes_deviation, calories_deviation), 4
    ) AS within_user_sedentary_calories_corr

FROM centred_data;



-- 3. Energy expenditure patterns by hour and weekday

SELECT
    'Hourly' AS analysis_grain,
    FORMAT('%02d:00', hour_of_day) AS time_category,
    hour_of_day AS category_order,

    COUNT(*) AS observations,
    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(AVG(calories), 2) AS avg_estimated_calories,
    ROUND(AVG(total_steps), 2) AS avg_steps

FROM `bellabeat-analytics-516011.bellabeat_analytics.hourly_wellness`

GROUP BY hour_of_day

UNION ALL

SELECT
    'Daily' AS analysis_grain,
    day_of_week AS time_category,

    MOD(
        EXTRACT(DAYOFWEEK FROM activity_date) + 5,
        7
    ) + 1 AS category_order,

    COUNT(*) AS observations,
    COUNT(DISTINCT user_id) AS unique_users,

    ROUND(AVG(calories), 2) AS avg_estimated_calories,
    ROUND(AVG(total_steps), 2) AS avg_steps

FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

WHERE NOT zero_steps_and_calories

GROUP BY day_of_week, category_order

ORDER BY analysis_grain, category_order;