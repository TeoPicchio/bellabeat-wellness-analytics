# Bellabeat – Wearable Data & Wellness Behaviour Analytics

**Author:** Matteo Picchio  
**Project:** Google Data Analytics Professional Certificate – Case Study 2  
**Selected Product:** Bellabeat App  

---

## Phase 4 – Analyze

### 1. Analytical Objectives

The objective of the Analyze phase is to identify meaningful behavioural patterns, relationships and differences within the selected Fitbit wearable device datasets.

The analysis focuses on translating observational wellness data into potential business and marketing opportunities relevant to the Bellabeat App.

The analytical framework consists of seven interconnected areas:

1. Overview and General KPIs.
2. Physical Activity Analysis.
3. Sedentary Behaviour Analysis.
4. Energy Expenditure Analysis.
5. Sleep Analysis.
6. Integrated Wellness Analysis.
7. User Segmentation.

The analysis is exploratory and descriptive. Observed relationships are not interpreted as causal effects or representative findings about Bellabeat customers.

### 2. Analytical Methodology

#### 2.1 Analytical Data Sources

The analysis was conducted using the following BigQuery analytical structures:

| Analytical Structure | Records | Analytical Grain |
|---|---:|---|
| daily_wellness | 1,373 | User and date |
| hourly_wellness | 46,008 | User and hour |
| user_wellness_profiles | 35 | User |

The user_wellness_profiles view was created during the Analyze phase to support behavioural segmentation and individual-level metric aggregation.

#### 2.2 Analytical Filtering

The following filtering rules were applied:

- Six daily activity records containing simultaneous zero steps and zero estimated calories were excluded from the primary daily activity statistics.
- Records containing zero steps but positive estimated calories were retained.
- Records containing fewer than 1,440 total recorded minutes were retained.
- All 46,008 validated hourly activity observations were retained for hourly analysis.
- All 410 validated daily sleep observations were retained for standalone sleep analysis.
- Integrated activity and sleep analyses were restricted to compatible observations satisfying the relevant quality criteria.

Flagged activity records remain available within the analytical dataset for transparency and reproducibility.

Their exclusion represents a precautionary analytical decision rather than definitive evidence that the observations are incorrect.

#### 2.3 Statistical and Analytical Methods

The analysis uses the following methods:

| Method | Analytical Purpose |
|---|---|
| Descriptive Statistics | Summarise activity, sleep and energy expenditure metrics |
| Frequency Distributions | Identify the distribution of behavioural observations |
| Temporal Analysis | Compare recorded behaviours across weekdays and hours |
| Pearson Correlation | Measure the direction and strength of linear associations |
| Within-User Mean Centring | Reduce the influence of stable between-user differences |
| Equal User Weighting | Prevent users with more observations from dominating selected comparisons |
| Rule-Based Segmentation | Identify interpretable behavioural profiles |
| Sensitivity Analysis | Assess the influence of selected methodological decisions |

Daily and hourly activity metrics were analysed at their respective levels of granularity.

Daily and hourly totals were not added together because they may represent overlapping measurements of the same behaviour.

#### 2.4 Interpretation of Correlations

Pearson correlation coefficients range from -1 to +1.

The following descriptive conventions were used:

| Absolute Correlation | Indicative Strength |
|---|---|
| Below 0.20 | Very weak |
| 0.20 to below 0.40 | Weak |
| 0.40 to below 0.60 | Moderate |
| 0.60 to below 0.80 | Strong |
| 0.80 and above | Very strong |

These categories are descriptive conventions rather than universal statistical thresholds.

Correlation coefficients are interpreted as exploratory measures of association.

Within-user mean centring reduces the influence of stable individual differences but does not eliminate all potential confounding factors.

Repeated observations from the same users and unequal recording coverage must be considered when interpreting the results.

No statistical significance or causal effects are inferred from the reported correlation coefficients.

### 3. Overview and General KPIs

#### 3.1 Dataset Coverage

| Indicator | Result |
|---|---:|
| Distinct User IDs | 35 |
| Observation Start Date | 2016-03-12 |
| Observation End Date | 2016-05-12 |
| Observation Period | 62 days |
| Total Daily Activity Records | 1,373 |
| Flagged Daily Activity Records | 6 |
| Eligible Daily Activity Records | 1,367 |
| Hourly Activity Records | 46,008 |
| Daily Sleep Records | 410 |
| Users with Sleep Data | 24 |
| Overall Sleep Data Coverage | 29.86% |
| Sleep Coverage Within Available Period | 43.62% |

Sleep data are available only for the second export period.

The overall sleep coverage percentage describes the proportion of daily activity observations with corresponding sleep records across the complete analytical dataset.

The period-specific coverage percentage describes the same proportion within the available daily sleep observation period.

Neither indicator represents a direct measure of application engagement or sleep tracking adherence.

#### 3.2 General Activity KPIs

The primary daily activity statistics were calculated using 1,367 non-flagged observations.

| KPI | Result |
|---|---:|
| Average Daily Steps | 7,409.76 |
| Average Daily Distance | 5.31 km |
| Average Estimated Daily Calories | 2,304.88 kcal |
| Average Daily Active Minutes | 222.54 min |
| Average Very Active Minutes | 19.96 min |
| Average Fairly Active Minutes | 13.66 min |
| Average Lightly Active Minutes | 188.92 min |
| Average Sedentary Minutes | 999.42 min |
| Average Sedentary Share | 80.48% |
| Average Total Recorded Minutes | 1,221.96 min |

The majority of recorded activity duration belongs to the lightly active category.

A substantial proportion of recorded time is classified as sedentary.

However, recorded sedentary minutes cannot be interpreted as confirmed sitting time or definitive physiological sedentary behaviour.

These statistics are calculated across user-day observations, meaning that users with more recorded days contribute more observations to the overall averages.

The average sedentary share represents the mean of individual daily ratios rather than the ratio of aggregated sedentary and recorded minutes.

#### 3.3 Sensitivity Analysis

The primary activity KPIs were compared before and after excluding the six flagged observations.

| KPI | All Records | Excluding Flagged Records |
|---|---:|---:|
| Daily Records | 1,373 | 1,367 |
| Distinct User IDs | 35 | 35 |
| Average Daily Steps | 7,377.38 | 7,409.76 |
| Average Daily Distance | 5.29 km | 5.31 km |
| Average Daily Calories | 2,294.81 | 2,304.88 |
| Average Active Minutes | 221.57 | 222.54 |
| Average Sedentary Minutes | 1,001.35 | 999.42 |
| Average Sedentary Share | 80.57% | 80.48% |

Excluding the flagged observations increased average daily steps by approximately 0.44%.

The overall descriptive KPIs remained substantially unchanged.

This indicates that the primary findings are not materially affected by the exclusion of these six observations.

#### 3.4 Recording Behaviour

| Indicator | Minimum | Average | Maximum |
|---|---:|---:|---:|
| Recorded Activity Days per User | 8 | 39.23 | 62 |
| Recorded Sleep Days per Sleep-Recording User | 1 | 17.08 | 31 |

All 35 users have at least one eligible activity observation.

Twenty-four users have available sleep observations, while eleven users have no recorded daily sleep data.

Differences in recording frequency highlight the importance of accounting for observation coverage when comparing users and creating behavioural segments.

Recording frequency is interpreted as data availability rather than direct evidence of application engagement.

#### 3.5 General Sleep KPIs

| KPI | Result |
|---|---:|
| Daily Sleep Observations | 410 |
| Distinct User IDs | 24 |
| Average Recorded Sleep Duration | 6.99 hours |
| Average Recorded Time in Bed | 7.64 hours |
| Average Estimated Sleep Efficiency | 91.65% |

These indicators represent averages across daily sleep observations rather than equally weighted user-level averages.

### 4. Physical Activity Analysis

#### 4.1 Daily Step Distribution

Daily observations were classified into five descriptive step-count categories.

| Daily Step Category | Observations | Percentage | Average Steps |
|---|---:|---:|---:|
| Below 5,000 | 474 | 34.67% | 2,006.29 |
| 5,000–7,499 | 250 | 18.29% | 6,280.73 |
| 7,500–9,999 | 213 | 15.58% | 8,729.23 |
| 10,000–12,499 | 231 | 16.90% | 11,096.81 |
| 12,500 and above | 199 | 14.56% | 16,006.44 |

The step-count categories were selected for descriptive analysis and do not represent clinical classifications or universal health recommendations.

Key findings include:

- 34.67% of daily observations contain fewer than 5,000 steps.
- 52.96% contain fewer than 7,500 steps.
- 31.46% reach at least 10,000 steps.

These percentages describe recorded daily observations rather than distinct users.

The results suggest substantial variability in movement behaviour and support the exploration of personalised and progressively adaptive movement goals.

#### 4.2 Weekly Activity Patterns

| Day | Average Steps | Average Active Minutes | Days Reaching 10,000 Steps |
|---|---:|---:|---:|
| Monday | 7,541.32 | 218.98 | 32.98% |
| Tuesday | 7,757.56 | 230.80 | 36.00% |
| Wednesday | 7,547.58 | 223.22 | 33.33% |
| Thursday | 7,343.62 | 214.66 | 30.57% |
| Friday | 7,187.53 | 229.06 | 26.63% |
| Saturday | 7,830.97 | 238.11 | 33.50% |
| Sunday | 6,641.14 | 201.94 | 27.08% |

Saturday presents the highest average daily step count and active duration.

Sunday presents the lowest average step count and active duration.

Tuesday records the highest proportion of observations reaching at least 10,000 steps.

The differences between Saturday and Sunday indicate that weekend days should not automatically be treated as behaviourally equivalent.

#### 4.3 Intraday Activity Patterns

Hourly activity analysis was conducted using all 46,008 validated hourly observations.

| Recorded Hour | Average Hourly Steps |
|---|---:|
| 03:00 | 6.85 |
| 06:00 | 148.24 |
| 09:00 | 431.37 |
| 12:00 | 534.26 |
| 15:00 | 398.06 |
| 18:00 | 550.27 |
| 19:00 | 554.89 |
| 21:00 | 283.50 |
| 23:00 | 112.09 |

The complete hourly distribution is available in the associated SQL analysis.

The main observed patterns include:

- Very low recorded movement during overnight hours.
- Increasing activity from approximately 06:00.
- A midday activity peak around 12:00.
- A relative reduction in movement around 15:00.
- An evening activity peak between 18:00 and 19:00.
- Declining movement after 20:00.

Average hourly steps were used rather than total steps to account for differences in the number of available observations across hourly categories.

The observed patterns may support hypotheses regarding the timing of personalised movement reminders.

However, recorded clock times do not establish a confirmed common geographical time zone, and observed activity patterns do not demonstrate the effectiveness of notifications.

### 5. Sedentary Behaviour Analysis

#### 5.1 Distribution of Recorded Sedentary Share

Daily observations were classified according to the percentage of total recorded minutes categorised as sedentary.

| Sedentary Share Category | Records | Percentage | Average Steps | Average Active Minutes |
|---|---:|---:|---:|---:|
| Below 60% | 52 | 3.80% | 10,505.33 | 403.83 |
| 60% to below 75% | 390 | 28.53% | 10,965.23 | 325.49 |
| 75% to below 90% | 612 | 44.77% | 7,884.02 | 234.52 |
| 90% and above | 313 | 22.90% | 1,538.02 | 40.74 |

The categories are descriptive analytical thresholds rather than validated clinical classifications.

Approximately 67.67% of eligible daily observations contain a recorded sedentary share of at least 75%.

The category with a sedentary share of 90% or above represents 22.90% of daily observations and contains substantially lower average step counts and active duration.

The relationship between recorded sedentary share and daily movement is not strictly monotonic across all categories.

Differences in activity intensity, movement type and recording completeness may influence the observed patterns.

The results support the exploration of incremental movement goals and personalised activity encouragement.

#### 5.2 Weekday and Weekend Comparison

A user-level comparison was conducted to assign equal weight to each user.

All 35 users had eligible observations during both weekdays and weekends.

| Metric | Weekdays | Weekends |
|---|---:|---:|
| Daily Observations | 978 | 389 |
| Average Sedentary Minutes | 1,022.69 | 982.15 |
| Average Sedentary Share | 80.91% | 80.42% |
| Average Active Minutes | 220.18 | 220.25 |

The average difference in recorded sedentary share between weekends and weekdays was -0.49 percentage points.

Seventeen out of thirty-five users, representing 48.57% of the sample, recorded a higher average sedentary share during weekends.

No substantial overall difference in recorded sedentary share or active duration emerged between weekdays and weekends.

The findings suggest that individual behavioural patterns may provide a more useful basis for personalisation than a uniform weekday-versus-weekend strategy.

### 6. Energy Expenditure Analysis

#### 6.1 Overall Activity and Energy Expenditure Correlations

Pearson correlations were calculated using 1,367 eligible daily observations from 35 users.

| Activity Variable | Correlation with Estimated Calories |
|---|---:|
| Total Distance | 0.6275 |
| Very Active Minutes | 0.5990 |
| Total Steps | 0.5756 |
| Total Active Minutes | 0.4579 |
| Fairly Active Minutes | 0.3040 |
| Lightly Active Minutes | 0.2749 |
| Sedentary Minutes | -0.1107 |

Total distance presents the strongest positive linear association with estimated daily energy expenditure among the selected variables.

Very active minutes and total steps also present notable positive associations.

Recorded sedentary minutes present a very weak negative association.

#### 6.2 Within-User Correlation Analysis

Within-user mean centring was applied to evaluate associations between daily deviations from individual average activity and calorie expenditure.

| Activity Variable | Overall Correlation | Within-User Correlation |
|---|---:|---:|
| Total Steps | 0.5756 | 0.8024 |
| Total Active Minutes | 0.4579 | 0.7761 |
| Very Active Minutes | 0.5990 | 0.5899 |
| Sedentary Minutes | -0.1107 | -0.1811 |

The association between steps and estimated calorie expenditure becomes considerably stronger after accounting for individual average values.

A similar pattern emerges for total active minutes.

These results indicate that observations with higher movement relative to individual averages tend to contain higher estimated energy expenditure relative to individual averages.

The within-user correlations are pooled across centred observations. Users with more eligible observations therefore retain greater influence on the overall coefficients.

The results support the exploration of personalised progress tracking and individual behavioural baselines.

However, activity and calorie metrics originate from the same wearable device and may share components of the underlying estimation algorithms.

The findings do not independently validate physiological energy expenditure or establish causal effects.

#### 6.3 Temporal Energy Expenditure

| Day | Average Estimated Calories |
|---|---:|
| Monday | 2,298.40 |
| Tuesday | 2,350.58 |
| Wednesday | 2,320.76 |
| Thursday | 2,246.80 |
| Friday | 2,325.10 |
| Saturday | 2,349.42 |
| Sunday | 2,239.01 |

Tuesday records the highest average estimated daily energy expenditure, while Sunday records the lowest.

At the hourly level:

| Recorded Hour | Average Estimated Calories |
|---|---:|
| 03:00 | 67.56 |
| 12:00 | 115.32 |
| 15:00 | 106.15 |
| 18:00 | 119.14 |
| 19:00 | 118.79 |

The hourly energy expenditure pattern broadly follows the recorded movement distribution, with higher values around midday and early evening.

These patterns are consistent with the positive associations observed between movement and estimated energy expenditure, while remaining dependent on device-generated measurements.

### 7. Sleep Analysis

#### 7.1 Recorded Sleep Duration Distribution

The sleep analysis includes all 410 validated sleep observations from 24 users.

| Sleep Duration Category | Records | Percentage | Average Sleep Hours | Average Sleep Efficiency |
|---|---:|---:|---:|---:|
| Below 6 hours | 100 | 24.39% | 4.40 | 85.46% |
| 6 to below 7 hours | 81 | 19.76% | 6.53 | 93.02% |
| 7 to below 9 hours | 190 | 46.34% | 7.88 | 94.35% |
| 9 hours and above | 39 | 9.51% | 10.17 | 91.49% |

Approximately 44.15% of recorded sleep observations contain fewer than seven hours of recorded sleep.

The category between seven and nine hours contains the largest number of observations and the highest average estimated sleep efficiency.

These findings describe recorded sleep summaries and do not establish whether individual users obtain sufficient sleep.

The available data may include incomplete recordings, multiple sleep episodes and differences in tracking behaviour.

#### 7.2 Weekly Sleep Patterns

| Day | Sleep Records | Average Sleep Hours | Average Hours in Bed | Average Sleep Efficiency |
|---|---:|---:|---:|---:|
| Monday | 46 | 6.99 | 7.62 | 91.97% |
| Tuesday | 65 | 6.74 | 7.39 | 91.09% |
| Wednesday | 66 | 7.24 | 7.83 | 92.13% |
| Thursday | 64 | 6.69 | 7.25 | 92.27% |
| Friday | 57 | 6.76 | 7.42 | 92.01% |
| Saturday | 57 | 6.98 | 7.66 | 91.50% |
| Sunday | 55 | 7.55 | 8.39 | 90.51% |

Sunday presents the longest average recorded sleep duration and time in bed.

Thursday presents the shortest average recorded sleep duration.

Friday contains the highest proportion of sleep observations below seven hours, at 54.39%.

Sunday also presents the lowest average estimated sleep efficiency, despite having the highest average recorded sleep duration.

This illustrates that sleep duration and estimated sleep efficiency represent different descriptive dimensions.

The findings may inform hypotheses regarding personalised sleep routines and educational wellness content.

However, differences in user composition and recording coverage across weekdays limit the strength of these interpretations.

### 8. Integrated Wellness Analysis

#### 8.1 Activity and Sleep Relationships

The integration between daily activity and daily sleep produced 410 matched observations from 24 users.

All matched sleep observations met the primary activity eligibility criteria and contained available sedentary share values.

For the within-user analysis, users with fewer than two matched observations were excluded.

The resulting repeated-user sample contained 409 observations from 23 users.

Overall correlations were recalculated using the same repeated-user sample to support a consistent methodological comparison.

| Relationship | Overall Correlation | Within-User Correlation |
|---|---:|---:|
| Steps and Sleep Duration | -0.1989 | -0.1449 |
| Steps and Sleep Efficiency | -0.1109 | -0.0113 |
| Active Minutes and Sleep Duration | -0.0715 | -0.0761 |
| Active Minutes and Sleep Efficiency | 0.0399 | 0.0480 |
| Sedentary Share and Sleep Duration | -0.1582 | -0.0824 |
| Sedentary Share and Sleep Efficiency | -0.0247 | -0.0256 |

All reported correlations have an absolute value below 0.20.

No strong linear association was identified between daily physical activity, recorded sedentary share, sleep duration and estimated sleep efficiency.

In particular, the relationship between daily steps and estimated sleep efficiency becomes close to zero after within-user mean centring.

The findings do not support strong claims that increasing daily movement necessarily improves recorded sleep outcomes.

However, weak correlations do not establish independence between physical activity and sleep.

Potential non-linear associations, delayed relationships, measurement limitations and unobserved confounding factors remain outside the current analysis.

The comparisons are based on observations assigned to the same calendar date. The temporal ordering of activity and sleep cannot be established from these summaries.

#### 8.2 Activity Patterns by Sleep Duration

| Sleep Duration Category | Observations | Average Steps | Average Active Minutes | Average Sedentary Share | Average Calories |
|---|---:|---:|---:|---:|---:|
| Below 6 hours | 100 | 9,484.03 | 260.87 | 75.14% | 2,262.25 |
| 6 to below 7 hours | 81 | 9,213.57 | 270.88 | 72.02% | 2,601.70 |
| 7 to below 9 hours | 190 | 8,176.80 | 261.38 | 71.91% | 2,396.52 |
| 9 hours and above | 39 | 6,226.13 | 223.33 | 71.81% | 2,238.72 |

Average step counts decrease progressively across the recorded sleep duration categories.

However, the differences between categories may reflect individual characteristics, recording patterns and differences in the time available for daily activity.

The weak correlation coefficients and observational study design prevent causal interpretation.

#### 8.3 Multidimensional Weekly Patterns

Sunday presents a notable combination of descriptive weekly patterns:

- Lowest average daily step count.
- Lowest average daily active duration.
- Lowest average estimated daily energy expenditure.
- Highest average recorded sleep duration.
- Highest average recorded time in bed.

These patterns may suggest a greater emphasis on rest during Sundays.

However, the standalone activity and sleep statistics were calculated from different analytical populations.

The observed weekday-level patterns do not establish that the same individuals simultaneously recorded higher sleep duration and lower physical activity.

#### 8.4 Integrated Wellness Implications

The findings suggest that physical activity and sleep should be considered complementary wellness dimensions rather than being linked through unsupported causal claims.

Personalised activity feedback and sleep-related educational content may therefore be developed as distinct but complementary product experiences.

Any claims regarding improvements in sleep resulting from increased physical activity would require additional evidence and appropriate validation.

### 9. User Segmentation

#### 9.1 Segmentation Methodology

An exploratory rule-based segmentation approach was selected to create interpretable and reproducible behavioural profiles.

Machine learning clustering was not adopted because of the limited sample size and the exploratory objectives of the project.

A user-level analytical view was created:

`bellabeat_analytics.user_wellness_profiles`

The view contains one record per user and includes:

- Recorded activity days.
- Eligible activity days.
- Recorded sleep days.
- Average daily steps.
- Average active minutes.
- Average sedentary minutes.
- Average sedentary share.
- Average estimated daily calories.
- Sample standard deviation of daily steps.
- Percentage of eligible days reaching 10,000 steps.
- Average recorded sleep duration.
- Average estimated sleep efficiency.
- Preliminary behavioural segment.

The final analytical classification applies a minimum observation threshold to the preliminary segment.

Each user contributes equally to segment-level averages, regardless of their individual number of recorded days.

#### 9.2 Segmentation Rules

The primary segmentation requires at least 14 eligible daily activity observations.

| Segment | Classification Criteria |
|---|---|
| Insufficient Observations | Fewer than 14 eligible activity observations or unavailable classification metrics |
| Low Movement / High Sedentary Share | Average daily steps below 5,000 OR average sedentary share of at least 90% |
| Intermediate Movement | Average daily steps from 5,000 to below 10,000 AND average sedentary share below 90% |
| High Movement | Average daily steps of at least 10,000 AND average sedentary share below 90% |

The insufficient observation rule takes priority over the behavioural classification rules.

The low movement or high sedentary share rule takes priority over the intermediate and high movement classifications.

The selected thresholds are exploratory methodological choices rather than validated clinical classifications.

Sleep metrics were not used to assign behavioural segments because sleep observations are unavailable for a substantial proportion of users.

#### 9.3 Segment Distribution

| User Segment | Users | Percentage of Total Users |
|---|---:|---:|
| Low Movement / High Sedentary Share | 10 | 28.57% |
| Intermediate Movement | 16 | 45.71% |
| High Movement | 7 | 20.00% |
| Insufficient Observations | 2 | 5.71% |
| **Total** | **35** | **100.00%** |

Percentages may not sum exactly to 100% due to rounding.

Thirty-three users, representing 94.29% of the total sample, were assigned to one of the three behavioural segments.

The remaining two users were retained in the insufficient observation category rather than being assigned behavioural profiles based on limited data.

#### 9.4 Segment Characteristics

| Metric | Low Movement | Intermediate Movement | High Movement |
|---|---:|---:|---:|
| Users | 10 | 16 | 7 |
| Average Eligible Activity Days | 41.00 | 40.31 | 42.14 |
| Average Daily Steps | 3,512.06 | 7,656.92 | 12,730.51 |
| Average Active Minutes | 130.34 | 251.31 | 297.33 |
| Average Sedentary Minutes | 1,181.96 | 909.45 | 948.62 |
| Average Sedentary Share | 89.42% | 76.89% | 75.48% |
| Average Estimated Daily Calories | 2,108.75 | 2,360.81 | 2,436.13 |
| Average Daily Step Standard Deviation | 2,866.24 | 3,748.06 | 4,043.62 |
| Average Percentage of Days Reaching 10,000 Steps | 3.52% | 26.24% | 84.13% |

The intermediate movement segment represents the largest behavioural group.

The low movement segment records substantially lower average steps and active duration, alongside a higher recorded sedentary share.

The high movement segment records the highest average daily step count, active duration and estimated calorie expenditure.

Differences in step counts and sedentary share are partly expected because these variables are used to define the segments.

These differences do not independently validate the segmentation approach.

The reported standard deviation values represent averages of individual step-count variability. Higher absolute variability does not necessarily indicate lower behavioural consistency when average movement levels differ.

#### 9.5 Segmentation Sensitivity Analysis

The segmentation was evaluated using minimum observation thresholds of seven, fourteen and twenty-one eligible activity days.

| User Segment | Minimum 7 Days | Minimum 14 Days | Minimum 21 Days |
|---|---:|---:|---:|
| Low Movement / High Sedentary Share | 12 | 10 | 10 |
| Intermediate Movement | 16 | 16 | 16 |
| High Movement | 7 | 7 | 7 |
| Insufficient Observations | 0 | 2 | 2 |
| Total Users | 35 | 35 | 35 |

Increasing the minimum observation threshold from seven to fourteen days moved two users from the low movement segment to the insufficient observation category.

Increasing the threshold from fourteen to twenty-one days did not change the segment distribution.

The primary threshold of fourteen eligible observations was therefore retained.

This sensitivity analysis indicates stability with respect to the selected minimum observation thresholds.

It does not establish temporal stability, external validity or robustness to alternative behavioural classification thresholds.

#### 9.6 Supplementary Sleep Characteristics

Sleep metrics were used as supplementary descriptive characteristics rather than segmentation criteria.

Individual sleep averages were included in segment summaries only when at least five daily sleep observations were available.

Eighteen users met this supplementary requirement.

However, sleep coverage varies considerably across behavioural segments.

The small number of eligible sleep-recording users in some segments prevents reliable comparisons and increases privacy concerns when publishing disaggregated wellness statistics.

Consequently, segment-level sleep differences are not used as primary analytical findings or as the basis for targeted marketing recommendations.

Public visualisations will avoid exposing individual profiles and small-group sleep statistics.

#### 9.7 Potential Segment-Based Opportunities

| User Segment | Potential Product and Marketing Opportunity |
|---|---|
| Low Movement / High Sedentary Share | Progressive movement goals, low-barrier challenges and personalised movement reminders |
| Intermediate Movement | Adaptive goals, gamification and individual progress feedback |
| High Movement | Advanced challenges, activity variety and performance-oriented progress tracking |
| Insufficient Observations | Support for initial data recording before behavioural personalisation |

These opportunities represent exploratory hypotheses rather than validated Bellabeat customer personas.

Further evaluation using proprietary Bellabeat customer data would be required before operational implementation.

### 10. Key Analytical Findings and Business Implications

#### Finding 1 – Recorded Movement Levels Vary Considerably

More than half of eligible daily observations contain fewer than 7,500 steps.

Approximately one-third contain fewer than 5,000 steps.

The behavioural segmentation also identifies substantial differences in average movement levels.

**Potential business implication:** explore personalised movement goals that adapt to individual behavioural baselines rather than applying a uniform target.

#### Finding 2 – Recorded Activity Follows Distinct Daily Patterns

Recorded movement generally increases during the morning, reaches a midday peak, declines around mid-afternoon and reaches another peak during early evening.

Sunday records lower average movement than other weekdays.

However, the user-level comparison does not indicate a substantial overall difference between weekdays and weekends.

**Potential business implication:** test personalised movement reminders based on individual routines, while exploring mid-afternoon and Sunday as candidate intervention periods.

#### Finding 3 – Individual Baselines Provide Useful Analytical Context

The correlation between daily steps and estimated calorie expenditure increases from 0.5756 to 0.8024 following within-user mean centring.

A similar pattern emerges for total active minutes.

**Potential business implication:** explore progress feedback, adaptive goals and comparisons with individual historical averages.

The findings do not demonstrate that these product features would improve user engagement or health outcomes.

#### Finding 4 – Recorded Sedentary Share Identifies Different Behavioural Patterns

Approximately 22.90% of eligible daily observations contain a recorded sedentary share of at least 90%.

These observations contain an average of approximately 1,538 daily steps.

**Potential business implication:** investigate simple and achievable movement initiatives for users displaying consistently low recorded movement.

Recording limitations must be considered before interpreting inactivity or targeting individual users.

#### Finding 5 – Sleep Represents a Complementary Wellness Dimension

Approximately 44.15% of available sleep observations contain fewer than seven recorded hours of sleep.

The available activity and sleep measurements do not demonstrate strong same-date linear associations.

**Potential business implication:** explore personalised sleep-related content and routine tracking without claiming that increased activity necessarily improves sleep outcomes.

#### Finding 6 – Exploratory Behavioural Segments Support Differentiated Strategies

Thirty-three of the thirty-five users were assigned to three behavioural segments using the primary minimum observation threshold.

The segment distribution remained unchanged when the minimum observation requirement increased from fourteen to twenty-one days.

**Potential business implication:** explore differentiated wellness experiences according to observed behavioural patterns and data availability.

These findings provide a foundation for the three final marketing recommendations to be developed during the Act phase.

### 11. Analytical Limitations

The following limitations must be considered when interpreting the results.

| Limitation | Analytical Implication |
|---|---|
| Small Sample Size | Results cannot be confidently generalised to the wider population |
| Historical Observations | Recorded behaviours from 2016 may not reflect contemporary wearable usage |
| External Fitbit Data | Participants cannot be assumed to represent Bellabeat customers |
| Unequal Recording Coverage | Some users contribute more observations to overall descriptive statistics |
| Limited Sleep Availability | Sleep analysis is restricted to a smaller temporal and user sample |
| Recording Completeness | Zero movement and recorded sedentary time may reflect device-related limitations |
| Device-Generated Metrics | Activity intensity, energy expenditure and sleep estimates may share measurement limitations |
| Repeated User Observations | Correlations do not represent independent participant-level measurements |
| Temporal Attribution | Same-date activity and sleep records do not establish temporal ordering |
| Unspecified Time Zones | Intraday findings reflect recorded clock times |
| Exploratory Segmentation | Segment thresholds are methodological choices rather than externally validated classifications |
| Observational Analysis | Correlations and descriptive differences cannot establish causality |
| Missing Business Data | App engagement, retention, conversion, revenue and campaign effectiveness cannot be directly assessed |

The analytical findings should be interpreted as exploratory insights and potential business hypotheses.

No clinical assessments, statistical significance claims or causal conclusions are inferred.

Public reporting will use aggregated analytical outputs and avoid exposing individual-level wellness records, user identifiers and potentially identifying small-group statistics.

### 12. SQL Organisation and Analyze Phase Summary

#### 12.1 SQL Analysis Scripts

| SQL Script | Purpose |
|---|---|
| sql/04_analysis/01_overview_and_kpis.sql | Dataset coverage, general KPIs and sensitivity analysis |
| sql/04_analysis/02_physical_activity.sql | Step distribution and temporal movement patterns |
| sql/04_analysis/03_sedentary_behaviour.sql | Sedentary share distribution and weekday-weekend comparison |
| sql/04_analysis/04_energy_expenditure.sql | Correlation analysis and temporal energy expenditure |
| sql/04_analysis/05_sleep_analysis.sql | Sleep duration distribution and weekly sleep patterns |
| sql/04_analysis/06_integrated_wellness.sql | Activity and sleep relationships |
| sql/04_analysis/07_user_segmentation.sql | User-level profiles, segmentation and sensitivity analysis |

A total of seventeen SQL statements were developed across the seven analytical scripts, including the creation of the user-level analytical view.

The scripts preserve the analytical logic, metric definitions and methodological decisions required to reproduce the results.

#### 12.2 Analyze Phase Summary

| Analytical Outcome | Result |
|---|---:|
| Analytical Areas Completed | 7 |
| SQL Analysis Scripts | 7 |
| SQL Statements | 17 |
| Eligible Daily Activity Observations | 1,367 |
| Hourly Activity Observations | 46,008 |
| Daily Sleep Observations | 410 |
| Distinct User IDs | 35 |
| Users with Sleep Data | 24 |
| Behaviourally Classified Users | 33 |
| Behavioural Segments | 3 |
| Key Analytical Findings | 6 |

The Analyze phase successfully identified meaningful descriptive patterns across physical activity, recorded sedentary behaviour, estimated energy expenditure, sleep and individual behavioural profiles.

The analysis also identified relationships that were weaker than initially expected, demonstrating the importance of evidence-based interpretation rather than assuming relationships between wellness dimensions.

The findings provide a structured foundation for interactive data visualisation, business communication and evidence-informed marketing recommendations.

The next phase will focus on communicating the most relevant analytical findings through Tableau dashboards and supporting visualisations.

---

**Previous Phase:** [03 – Process](03_process.md)  
**Next Phase:** [05 – Share](05_share.md)