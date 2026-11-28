-- Bellabeat - Integrated Wellness Export
-- Phase 5: Share
-- Output: wellness_correlations.csv

WITH matched_data AS (

    SELECT
        user_id,
        total_steps,
        total_active_minutes,
        sedentary_share_pct,
        total_minutes_asleep,
        sleep_efficiency_pct

    FROM `bellabeat-analytics-516011.bellabeat_analytics.daily_wellness`

    WHERE has_sleep_data
        AND NOT zero_steps_and_calories
        AND sedentary_share_pct IS NOT NULL

    QUALIFY COUNT(*) OVER (
        PARTITION BY user_id
    ) >= 2
),

centred_data AS (

    SELECT
        *,

        total_steps - AVG(total_steps) OVER (
            PARTITION BY user_id
        ) AS steps_deviation,

        total_active_minutes - AVG(total_active_minutes) OVER (
            PARTITION BY user_id
        ) AS active_deviation,

        sedentary_share_pct - AVG(sedentary_share_pct) OVER (
            PARTITION BY user_id
        ) AS sedentary_deviation,

        total_minutes_asleep - AVG(total_minutes_asleep) OVER (
            PARTITION BY user_id
        ) AS sleep_deviation,

        sleep_efficiency_pct - AVG(sleep_efficiency_pct) OVER (
            PARTITION BY user_id
        ) AS efficiency_deviation

    FROM matched_data
),

correlations AS (

    SELECT
        COUNT(*) AS matched_records,
        COUNT(DISTINCT user_id) AS unique_users,

        CORR(total_steps, total_minutes_asleep) AS steps_sleep_o,
        CORR(steps_deviation, sleep_deviation) AS steps_sleep_w,

        CORR(total_steps, sleep_efficiency_pct) AS steps_eff_o,
        CORR(steps_deviation, efficiency_deviation) AS steps_eff_w,

        CORR(total_active_minutes, total_minutes_asleep) AS active_sleep_o,
        CORR(active_deviation, sleep_deviation) AS active_sleep_w,

        CORR(total_active_minutes, sleep_efficiency_pct) AS active_eff_o,
        CORR(active_deviation, efficiency_deviation) AS active_eff_w,

        CORR(sedentary_share_pct, total_minutes_asleep) AS sed_sleep_o,
        CORR(sedentary_deviation, sleep_deviation) AS sed_sleep_w,

        CORR(sedentary_share_pct, sleep_efficiency_pct) AS sed_eff_o,
        CORR(sedentary_deviation, efficiency_deviation) AS sed_eff_w

    FROM centred_data
)

SELECT
    metric.activity_metric,
    metric.sleep_metric,
    metric.metric_order,

    ROUND(metric.overall_corr, 4)
        AS overall_correlation,

    ROUND(metric.within_corr, 4)
        AS within_user_correlation,

    matched_records,
    unique_users

FROM correlations

CROSS JOIN UNNEST([
    STRUCT(
        'Total Steps' AS activity_metric,
        'Sleep Duration' AS sleep_metric,
        1 AS metric_order,
        steps_sleep_o AS overall_corr,
        steps_sleep_w AS within_corr
    ),
    STRUCT(
        'Total Steps', 'Sleep Efficiency', 2,
        steps_eff_o, steps_eff_w
    ),
    STRUCT(
        'Active Minutes', 'Sleep Duration', 3,
        active_sleep_o, active_sleep_w
    ),
    STRUCT(
        'Active Minutes', 'Sleep Efficiency', 4,
        active_eff_o, active_eff_w
    ),
    STRUCT(
        'Sedentary Share', 'Sleep Duration', 5,
        sed_sleep_o, sed_sleep_w
    ),
    STRUCT(
        'Sedentary Share', 'Sleep Efficiency', 6,
        sed_eff_o, sed_eff_w
    )
]) AS metric

ORDER BY metric_order;