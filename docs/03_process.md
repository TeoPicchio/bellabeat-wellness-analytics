# Bellabeat – Wearable Data & Wellness Behaviour Analytics

**Author:** Matteo Picchio  
**Project:** Google Data Analytics Professional Certificate – Case Study 2  
**Selected Product:** Bellabeat App  

---

## Phase 3 – Process

### 1. Data Processing Objectives

The objective of the Process phase is to transform the selected raw Fitbit datasets into structured, validated and analysis-ready datasets.

The processing strategy focuses on:

- Preserving original source data.
- Validating data quality and structural consistency.
- Standardising data types and field names.
- Identifying missing values and potential recording anomalies.
- Resolving duplicate and conflicting observations.
- Integrating complementary wellness metrics.
- Creating derived analytical variables.
- Preserving data provenance and reproducibility.
- Preventing unintended duplication and information loss during integration.

Following the scope review documented in the Prepare phase, data processing was limited to nine selected CSV files across daily activity, hourly activity and daily sleep.

The remaining twenty CSV files were excluded from the analytical scope and preserved in the original local archive.

### 2. Tools and Data Architecture

The following tools were used during the data preparation and processing workflow:

| Tool | Purpose |
|---|---|
| Microsoft Excel | Preliminary data exploration and dataset inventory |
| Power Query | Initial CSV imports and regional data type standardisation |
| Google BigQuery | SQL validation, transformation, cleaning and integration |
| Visual Studio Code | SQL script development and project documentation |

#### 2.1 BigQuery Environment

The processing workflow was implemented within the following Google BigQuery project:

`bellabeat-analytics-516011`

The project uses three datasets located in the EU multi-region.

| Dataset | Purpose |
|---|---|
| bellabeat_raw | Original observations imported from the selected CSV files |
| bellabeat_staging | Standardised, validated and cleaned working tables |
| bellabeat_analytics | Final analytical tables and views |

This layered architecture separates original data, transformation processes and analytical outputs.

#### 2.2 Processing Workflow

The general processing workflow consists of:

1. Importing selected raw CSV files.
2. Validating schemas and original record counts.
3. Assessing completeness, data types and temporal coverage.
4. Checking candidate key uniqueness.
5. Investigating overlapping records and numerical anomalies.
6. Standardising data types and field names.
7. Resolving duplicates and conflicting records.
8. Integrating complementary datasets.
9. Creating derived analytical variables.
10. Validating the final analytical datasets.

All SQL scripts are preserved within the project repository.

### 3. Raw Data Import

The nine selected CSV files were imported into the `bellabeat_raw` dataset.

| Raw Table | Original Rows |
|---|---:|
| daily_activity_period_1 | 457 |
| daily_activity_period_2 | 940 |
| hourly_steps_period_1 | 24,084 |
| hourly_steps_period_2 | 22,099 |
| hourly_calories_period_1 | 24,084 |
| hourly_calories_period_2 | 22,099 |
| hourly_intensities_period_1 | 24,084 |
| hourly_intensities_period_2 | 22,099 |
| sleep_day_period_2 | 413 |
| **Total** | **140,359** |

The original fields were imported as STRING values using explicitly defined schemas.

CSV header rows were excluded during import.

Importing fields as STRING values allowed the original representations to be preserved before systematic data type validation and conversion.

Raw data tables were retained without analytical transformations.

The total number of imported rows does not represent independent observations, as several source tables contain complementary measurements associated with the same users and timestamps.

### 4. Daily Activity Processing

#### 4.1 Data Validation

The two daily activity exports were validated for:

- Row and column counts.
- Distinct user identifiers.
- Missing values.
- Date and numerical data type compatibility.
- Duplicate user-date keys.
- Temporal overlaps.
- Conflicting measurements.
- Negative values and potential recording anomalies.

| Validation Indicator | Period 1 | Period 2 |
|---|---:|---:|
| Original Rows | 457 | 940 |
| Columns | 15 | 15 |
| Distinct User IDs | 35 | 33 |
| Missing Values | 0 | 0 |
| Invalid Date Values | 0 | 0 |
| Invalid Numeric Conversions | 0 | 0 |
| Duplicate User-Date Keys | 0 | 0 |
| Negative Step Counts | 0 | 0 |
| Negative Distance Values | 0 | 0 |
| Negative Duration Values | 0 | 0 |
| Negative Calorie Values | 0 | 0 |

#### 4.2 Temporal Overlap and Conflict Resolution

The two daily activity exports overlap on 12 April 2016.

| Overlap Indicator | Result |
|---|---:|
| Combined Original Rows | 1,397 |
| Overlapping User-Date Keys | 24 |
| Identical Overlapping Records | 0 |
| Conflicting Overlapping Records | 24 |

The overlapping observations were investigated before deduplication.

The comparison established that all 24 observations from the second export contained higher daily step counts and higher estimated calorie expenditure.

Additionally:

- 21 observations contained higher total recorded minutes.
- 2 observations contained equal total recorded minutes.
- 1 observation contained lower total recorded minutes.

These findings suggest that the second export may contain more complete daily observations for the overlapping date.

However, higher recorded values do not independently establish greater measurement accuracy.

The second export was therefore prioritised when resolving matching user-date keys.

All non-overlapping records were retained.

Entire records were selected rather than combining individual maximum values from different exports, avoiding the creation of artificial observations.

The resolution strategy was implemented using:

- ROW_NUMBER()
- PARTITION BY
- ORDER BY
- QUALIFY

#### 4.3 Standardisation and Quality Flags

The original fields were converted into appropriate analytical data types:

- STRING for user identifiers.
- DATE for activity dates.
- INT64 for steps, calories and duration measurements.
- FLOAT64 for distance measurements.

Column names were standardised using snake_case.

The two exports were combined using UNION ALL, with a source_period field identifying the original export.

The standardised observations were stored in:

`bellabeat_staging.daily_activity_typed`

The following derived variables were created:

| Variable | Definition |
|---|---|
| total_recorded_minutes | Sum of very active, fairly active, lightly active and sedentary minutes |
| below_1440_minutes | Indicates whether total recorded minutes are below 1,440 |
| zero_steps_and_calories | Indicates simultaneous zero steps and zero estimated calories |

Observations with zero steps or fewer than 1,440 total recorded minutes were not automatically removed.

These observations may reflect inactivity, sleep, incomplete recording or other device-related limitations.

Total recorded minutes were not interpreted as a direct measure of device wear time.

Observations containing simultaneous zero steps and zero calories were retained but flagged as potential recording anomalies.

#### 4.4 Final Daily Activity Table

The final cleaned daily activity table is:

`bellabeat_staging.daily_activity_clean`

| Final Validation Indicator | Result |
|---|---:|
| Rows Before Deduplication | 1,397 |
| Overlapping Rows Removed | 24 |
| Final Rows | 1,373 |
| Distinct User IDs | 35 |
| Period 1 Rows Retained | 433 |
| Period 2 Rows Retained | 940 |
| First Activity Date | 2016-03-12 |
| Last Activity Date | 2016-05-12 |
| Duplicate User-Date Keys | 0 |
| Records Below 1,440 Recorded Minutes | 665 |
| Flagged Activity Records | 6 |

The final dataset contains one record per user per calendar day.

### 5. Hourly Activity Processing

#### 5.1 Data Validation

The six hourly activity datasets contain three complementary metric groups across two export periods:

- Hourly steps.
- Hourly estimated calorie expenditure.
- Hourly activity intensity.

The datasets were validated for structural consistency, temporal coverage, missing values, data type compatibility, key uniqueness and numerical anomalies.

| Validation Indicator | Period 1 | Period 2 |
|---|---:|---:|
| Rows per Metric Dataset | 24,084 | 22,099 |
| Distinct User IDs per Dataset | 34 | 33 |
| Missing Values | 0 | 0 |
| Invalid Datetime Values | 0 | 0 |
| Invalid Numeric Conversions | 0 | 0 |
| Duplicate Keys | 0 | 0 |
| Negative Metric Values | 0 | 0 |
| Misaligned Hourly Timestamps | 0 | 0 |
| Perfectly Matching Hourly Keys | 24,084 | 22,099 |

The validation confirmed that the steps, calories and intensity datasets share identical user-hour keys within each original export period.

This established a one-to-one relationship between the three complementary metric groups.

#### 5.2 Standardisation and Horizontal Integration

The original hourly timestamps were converted into DATETIME values.

Numerical metrics were converted into INT64 or FLOAT64 values as appropriate.

The hourly datasets were combined across export periods using wildcard table queries.

The _TABLE_SUFFIX pseudocolumn was used to preserve the source period.

The three complementary metric groups were integrated using INNER JOIN operations based on:

- source_period
- user_id
- activity_hour

Including the source period in the join conditions prevented unintended matches between overlapping observations from different exports.

INNER JOIN was selected because all hourly keys were confirmed to match across the three metric groups within each period.

The resulting integrated table was stored as:

`bellabeat_staging.hourly_activity_typed`

The table contained 46,183 records and seven columns.

#### 5.3 Overlap Resolution

The hourly activity exports contain overlapping observations on 12 April 2016, between 00:00 and 10:00.

| Metric | Overlapping Records | Identical Records | Conflicting Records |
|---|---:|---:|---:|
| Steps | 175 | 175 | 0 |
| Calories | 175 | 175 | 0 |
| Intensities | 175 | 175 | 0 |

Unlike the daily activity exports, all overlapping hourly observations contained identical measurements after standardisation.

The overlapping records were removed using ROW_NUMBER() and QUALIFY.

The second export was prioritised to maintain a consistent source selection strategy.

This decision did not alter the recorded values because the overlapping measurements were identical.

#### 5.4 Final Hourly Activity Table

The final cleaned hourly activity table is:

`bellabeat_staging.hourly_activity_clean`

| Final Validation Indicator | Result |
|---|---:|
| Rows Before Deduplication | 46,183 |
| Overlapping Rows Removed | 175 |
| Final Rows | 46,008 |
| Distinct User IDs | 35 |
| Period 1 Rows Retained | 23,909 |
| Period 2 Rows Retained | 22,099 |
| First Recorded Timestamp | 2016-03-12 00:00:00 |
| Last Recorded Timestamp | 2016-05-12 15:00:00 |
| Rows with Missing Values | 0 |
| Duplicate User-Hour Keys | 0 |

The final dataset contains one record per user per hour.

Zero step counts and zero intensity values were retained because they may represent periods of recorded inactivity.

Such observations will not automatically be interpreted as confirmed sedentary behaviour or device wear.

### 6. Daily Sleep Processing

#### 6.1 Data Validation

Daily sleep summaries are available only for the second export period.

The original sleep dataset was validated for completeness, temporal coverage, data type compatibility, duplicate records and numerical consistency.

| Validation Indicator | Result |
|---|---:|
| Original Rows | 413 |
| Columns | 5 |
| Distinct User IDs | 24 |
| First Sleep Date | 2016-04-12 |
| Last Sleep Date | 2016-05-12 |
| Rows with Missing Values | 0 |
| Invalid Datetime Records | 0 |
| Invalid Numeric Records | 0 |
| Non-Midnight Timestamps | 0 |
| Invalid Sleep Values | 0 |
| Sleep Duration Above Time in Bed | 0 |
| Time in Bed Above 1,440 Minutes | 0 |
| Zero Sleep Minutes | 0 |

Recorded sleep duration ranged from 58 to 796 minutes.

Recorded time in bed ranged from 61 to 961 minutes.

Extreme observations were retained because the available data did not provide sufficient evidence to classify them as erroneous.

#### 6.2 Duplicate Resolution

| Duplicate Indicator | Result |
|---|---:|
| Distinct User-Date Keys | 410 |
| Duplicated Keys | 3 |
| Rows Associated with Duplicate Keys | 6 |
| Excess Duplicate Rows | 3 |
| Identical Excess Rows | 3 |
| Conflicting Keys | 0 |

All excess duplicate records contained identical measurements after standardisation.

Duplicate rows were removed using SELECT DISTINCT.

No conflict resolution or imputation was required.

#### 6.3 Standardisation and Sleep Efficiency

Sleep timestamps were converted into DATE values.

Sleep record counts and duration measurements were converted into INT64 values.

A derived sleep efficiency indicator was created using SAFE_DIVIDE.

Sleep Efficiency (%) = Total Minutes Asleep / Total Time in Bed × 100

The indicator represents the proportion of recorded time in bed classified as time asleep.

It is interpreted as a descriptive, device-based wellness metric rather than a clinical assessment of sleep quality.

#### 6.4 Final Daily Sleep Table

The final cleaned daily sleep table is:

`bellabeat_staging.daily_sleep_clean`

| Final Validation Indicator | Result |
|---|---:|
| Original Rows | 413 |
| Duplicate Rows Removed | 3 |
| Final Rows | 410 |
| Distinct User IDs | 24 |
| Excess Duplicate Rows | 0 |
| Invalid Sleep Efficiency Values | 0 |
| Minimum Sleep Efficiency | 49.84% |
| Maximum Sleep Efficiency | 100.00% |
| Average Sleep Efficiency | 91.65% |

The reported average sleep efficiency is calculated across the 410 daily sleep observations rather than across individual user-level averages.

The final dataset contains one record per user per sleep summary date.

### 7. Final Data Integration

The final analytical model consists of two separate structures:

- A daily wellness table.
- An hourly wellness view.

Maintaining separate temporal granularities prevents unintended duplication of daily metrics during hourly analysis.

#### 7.1 Daily Wellness Table

The cleaned daily activity and daily sleep datasets were integrated using a LEFT JOIN based on:

- user_id
- activity_date and sleep_date

Daily activity was selected as the primary analytical dataset.

The LEFT JOIN preserves all daily activity observations regardless of sleep data availability.

Sleep metrics remain NULL when no corresponding sleep observation is available.

Missing sleep observations were not replaced with zero values.

The resulting analytical table is:

`bellabeat_analytics.daily_wellness`

The table contains:

- Daily step counts.
- Recorded activity distances.
- Activity duration metrics.
- Recorded sedentary minutes.
- Estimated daily calorie expenditure.
- Recording quality flags.
- Available daily sleep metrics.
- Derived behavioural and temporal indicators.

#### 7.2 Derived Daily Analytical Variables

| Variable | Definition |
|---|---|
| day_of_week | Name of the recorded day of the week |
| is_weekend | Indicates whether the observation occurred on Saturday or Sunday |
| total_active_minutes | Sum of very active, fairly active and lightly active minutes |
| sedentary_share_pct | Percentage of total recorded minutes classified as sedentary |
| has_sleep_data | Indicates whether a corresponding daily sleep record is available |

Sedentary Share (%) = Sedentary Minutes / Total Recorded Minutes × 100

The indicator describes the proportion of recorded minutes classified as sedentary and does not necessarily represent the proportion of an entire calendar day spent sedentary.

SAFE_DIVIDE is used to prevent division-by-zero errors.

#### 7.3 Hourly Wellness View

The cleaned hourly activity dataset was extended with additional temporal and behavioural variables.

The resulting analytical view is:

`bellabeat_analytics.hourly_wellness`

| Derived Variable | Definition |
|---|---|
| activity_date | Calendar date extracted from the hourly timestamp |
| hour_of_day | Recorded hour of the day |
| day_of_week | Name of the recorded day of the week |
| is_weekend | Indicates whether the observation occurred on Saturday or Sunday |
| zero_steps_hour | Indicates whether zero steps were recorded during the hour |

A logical view was selected instead of an additional physical table because the hourly analytical structure requires only derived fields and does not require further dataset integration.

The hourly view preserves the original user-hour analytical grain.

### 8. Final Data Quality Validation

Following the integration process, the final analytical datasets were validated to assess row count consistency, key uniqueness and join coverage.

#### 8.1 Daily Wellness Validation

| Validation Indicator | Result |
|---|---:|
| Total Daily Records | 1,373 |
| Distinct Activity User IDs | 35 |
| Excess Duplicate Keys | 0 |
| Matched Sleep Records | 410 |
| Daily Records Without Sleep Data | 963 |
| Users with Available Sleep Data | 24 |
| Unmatched Sleep Records | 0 |
| Flagged Activity Records | 6 |

All 410 cleaned daily sleep observations were successfully matched to corresponding daily activity records.

The integration preserved all 1,373 daily activity records without generating duplicate keys.

#### 8.2 Sleep Data Coverage

| Coverage Indicator | Result |
|---|---:|
| Daily Activity Records with Sleep Data | 29.86% |
| Daily Activity Records Without Sleep Data | 70.14% |
| Activity Users with Available Sleep Data | 68.57% |
| Cleaned Sleep Records Successfully Matched | 100.00% |

These percentages describe data availability across the complete analytical dataset.

They do not represent direct measures of sleep tracking adherence or application engagement.

Daily sleep data are available only for the second export period.

Consequently, integrated sleep analyses will be restricted to observations with available and compatible sleep records.

#### 8.3 Hourly Wellness Validation

| Validation Indicator | Result |
|---|---:|
| Cleaned Hourly Activity Records | 46,008 |
| Final Hourly Wellness Records | 46,008 |
| Distinct User IDs | 35 |
| Duplicate User-Hour Keys in Source Table | 0 |
| Records Lost During View Creation | 0 |

The hourly wellness view preserves the analytical grain and record count of the cleaned hourly activity table.

### 9. Final Data Architecture

The completed processing workflow produced the following working tables and analytical structures.

#### 9.1 Staging Dataset

| Table | Records | Analytical Grain |
|---|---:|---|
| daily_activity_typed | 1,397 | User, date and source period |
| daily_activity_clean | 1,373 | User and date |
| hourly_activity_typed | 46,183 | User, hour and source period |
| hourly_activity_clean | 46,008 | User and hour |
| daily_sleep_clean | 410 | User and sleep summary date |

#### 9.2 Analytics Dataset

| Analytical Structure | Type | Records | Analytical Grain |
|---|---|---:|---|
| daily_wellness | Table | 1,373 | User and date |
| hourly_wellness | View | 46,008 | User and hour |

The daily wellness table will support:

- Daily physical activity analysis.
- Recorded sedentary behaviour analysis.
- Estimated energy expenditure analysis.
- Sleep behaviour analysis.
- Integrated activity and sleep analysis.
- Exploratory user segmentation.

The hourly wellness view will support:

- Intraday activity patterns.
- Hourly step distribution.
- Hourly estimated energy expenditure.
- Activity intensity patterns.
- Weekday and weekend comparisons.

The two analytical structures will be used independently or combined only after appropriate aggregation.

Daily and hourly totals will not be added together because they may represent overlapping measurements of the same activity.

### 10. Reproducibility and Analytical Considerations

#### 10.1 SQL Script Organisation

The processing workflow is documented in the following SQL scripts:

| SQL Script | Purpose |
|---|---|
| sql/01_validation/01_daily_activity_validation.sql | Daily activity validation |
| sql/01_validation/02_hourly_activity_validation.sql | Hourly activity validation |
| sql/01_validation/03_daily_sleep_validation.sql | Daily sleep validation |
| sql/02_cleaning/01_daily_activity_cleaning.sql | Daily activity standardisation and conflict resolution |
| sql/02_cleaning/02_hourly_activity_cleaning.sql | Hourly activity standardisation, integration and deduplication |
| sql/02_cleaning/03_daily_sleep_cleaning.sql | Daily sleep standardisation and deduplication |
| sql/03_integration/01_wellness_integration.sql | Final analytical model and integration validation |

The original CSV files remain preserved locally.

The SQL scripts provide a reproducible transformation workflow from raw source tables to the final analytical datasets.

Reproduction in a different BigQuery environment requires the corresponding raw table imports and adjustment of the project and dataset identifiers where necessary.

#### 10.2 Remaining Data Limitations

Although the selected datasets passed the defined structural and integration checks, several analytical limitations remain:

- The sample contains a limited number of distinct user IDs.
- The observations were collected during a limited period in 2016.
- Users have unequal numbers of recorded days and hours.
- Daily sleep data are available for only a subset of users and dates.
- Some activity records may reflect incomplete recording.
- Six daily activity records remain flagged as potential recording anomalies.
- Zero activity values do not establish confirmed inactivity or device wear.
- Estimated calorie expenditure is not a directly measured physiological outcome.
- Sleep efficiency does not represent a clinical assessment of sleep quality.
- Recorded sleep summary dates do not establish precise overnight timing.
- The dataset does not provide direct measures of Bellabeat App engagement or business performance.
- Recorded timestamps do not explicitly identify time zones.

These limitations will guide metric selection, data filtering, aggregation and interpretation during the Analyze phase.

Flagged records will be retained for transparency, with their analytical treatment determined according to the requirements of each metric.

Comparisons between users will account for differences in observation coverage where appropriate.

Sleep-related analyses will use the relevant subset of available sleep observations.

Exploratory findings will not be interpreted as causal relationships or representative conclusions about Bellabeat customers.

### 11. Process Phase Summary

The Process phase successfully transformed nine selected raw CSV files into validated, integrated and analysis-ready datasets.

| Processing Outcome | Result |
|---|---:|
| Original CSV Files | 29 |
| Selected and Processed CSV Files | 9 |
| Excluded CSV Files | 20 |
| Total Imported Source Rows | 140,359 |
| Conflicting Daily Activity Rows Removed | 24 |
| Identical Integrated Hourly Rows Removed | 175 |
| Identical Daily Sleep Rows Removed | 3 |
| Final Daily Activity Records | 1,373 |
| Final Hourly Activity Records | 46,008 |
| Final Daily Sleep Records | 410 |
| Matched Daily Sleep Records | 410 |
| Final Analytical Structures | 2 |
| Distinct Activity User IDs | 35 |
| User IDs with Available Sleep Data | 24 |
| Excess Duplicate Daily or Hourly Keys | 0 |

The final analytical datasets preserve complementary wellness measurements at their appropriate temporal granularities while maintaining data provenance, structural consistency and documented quality flags.

All selected datasets are now ready for exploratory and descriptive analysis.

The next phase will focus on identifying meaningful behavioural patterns, evaluating relationships between wellness metrics, developing exploratory user segments and translating analytical findings into business insights relevant to the Bellabeat App.

---

**Previous Phase:** [02 – Prepare](02_prepare.md)  
**Next Phase:** [04 – Analyze](04_analyze.md)