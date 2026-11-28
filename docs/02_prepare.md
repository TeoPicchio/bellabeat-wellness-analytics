# Bellabeat – Wearable Data & Wellness Behaviour Analytics

**Author:** Matteo Picchio  
**Project:** Google Data Analytics Professional Certificate – Case Study 2  
**Selected Product:** Bellabeat App  

---

## Phase 2 – Prepare

### 1. Data Sources

The primary data source for this project is the FitBit Fitness Tracker Data dataset, publicly available on Kaggle and recommended in the original Google Data Analytics case study.

- **Dataset:** FitBit Fitness Tracker Data
- **Platform:** Kaggle
- **Source:** https://www.kaggle.com/datasets/arashnic/fitbit
- **Data collection period:** March–May 2016
- **File format:** CSV
- **Licence:** CC0 – Public Domain
- **Data type:** Historical observational wearable device data

The dataset was generated from participants recruited through a distributed survey conducted via Amazon Mechanical Turk.

The original dataset contains information related to physical activity, steps, activity intensity, estimated energy expenditure, metabolic equivalents, sleep, heart rate and body metrics.

However, the analytical scope of this project focuses specifically on daily activity, hourly activity and daily sleep observations.

According to the original case study brief, participants consented to sharing their personal fitness tracker data.

The brief describes a sample of thirty Fitbit users. However, the exploration and subsequent SQL validation identified 35 distinct user IDs across the two daily activity exports.

This discrepancy is acknowledged as a source documentation limitation. Distinct user IDs are treated as analytical identifiers and do not independently establish the number of individual participants.

No additional external analytical datasets have been included.

### 2. Data Organisation

The original dataset contains two Fitbit data exports:

| Export | Source Folder | CSV Files |
|---|---|---:|
| Period 1 | mturkfitbit_export_3.12.16-4.11.16 | 11 |
| Period 2 | mturkfitbit_export_4.12.16-5.12.16 | 18 |
| **Total** | | **29** |

The original folder names have been preserved to maintain data provenance.

The dates indicated in the folder names represent nominal export periods. Actual temporal coverage is determined from the records contained in each selected dataset.

#### Project Data Structure

| Directory | Purpose |
|---|---|
| data/raw/ | Original ZIP archive and extracted CSV files |
| data/intermediate/ | Preliminary exploration files and intermediate working datasets |
| data/processed/ | Cleaned and analysis-ready datasets, where appropriate |
| docs/ | Documentation of the analytical phases |
| sql/ | SQL scripts for validation, cleaning, integration and analysis |
| visualizations/ | Supporting visualisations and dashboard exports |
| reports/ | Final analytical reports and business recommendations |

All 29 original CSV files are preserved locally without modification, including those excluded from the analytical scope.

Preliminary exploration was conducted using Microsoft Excel and Power Query. The corresponding workbook is stored locally as:

`data/intermediate/bellabeat_data_exploration.xlsx`

Google BigQuery is used for systematic data validation, transformation, integration and analysis.

#### BigQuery Data Architecture

The analytical environment is organised into three separate datasets:

| BigQuery Dataset | Purpose |
|---|---|
| bellabeat_raw | Original observations from the selected CSV files |
| bellabeat_staging | Standardised, validated and cleaned working tables |
| bellabeat_analytics | Integrated analytical tables and datasets supporting reporting and visualisation |

The separation between raw, staging and analytical data supports reproducibility, data provenance and traceability throughout the analytical process.

### 3. Dataset Inventory

The original archive contains 29 CSV files distributed across 18 dataset types.

| Dataset | Period 1 Rows | Period 2 Rows | Columns | Scope |
|---|---:|---:|---:|---|
| dailyActivity | 457 | 940 | 15 | Included |
| dailyCalories | — | 940 | 3 | Excluded |
| dailyIntensities | — | 940 | 10 | Excluded |
| dailySteps | — | 940 | 3 | Excluded |
| hourlyCalories | 24,084 | 22,099 | 3 | Included |
| hourlyIntensities | 24,084 | 22,099 | 4 | Included |
| hourlySteps | 24,084 | 22,099 | 3 | Included |
| minuteCaloriesNarrow | 1,445,040 | 1,325,580 | 3 | Excluded |
| minuteCaloriesWide | — | 21,645 | 62 | Excluded |
| minuteIntensitiesNarrow | 1,445,040 | 1,325,580 | 3 | Excluded |
| minuteIntensitiesWide | — | 21,645 | 62 | Excluded |
| minuteMETsNarrow | 1,445,040 | 1,325,580 | 3 | Excluded |
| minuteStepsNarrow | 1,445,040 | 1,325,580 | 3 | Excluded |
| minuteStepsWide | — | 21,645 | 62 | Excluded |
| minuteSleep | 198,559 | 188,521 | 4 | Excluded |
| sleepDay | — | 413 | 5 | Included |
| heartrate_seconds | 1,154,681 | 2,483,658 | 3 | Excluded |
| weightLogInfo | 33 | 67 | 8 | Excluded |

Row counts and column counts describe the original files before cleaning and transformation.

The counts and schemas for the daily and hourly activity datasets have been confirmed through SQL validation in Google BigQuery.

The daily sleep dataset remains subject to SQL validation.

Counts and schemas for excluded datasets are retained as preliminary inventory information and have not been systematically validated in BigQuery.

The number of records across different files must not be interpreted as the number of independent observations, as several datasets describe complementary or potentially overlapping measurements.

### 4. Dataset Selection

The datasets were selected based on their relevance to the revised business questions, analytical potential, temporal granularity and compatibility with complementary wellness metrics.

Following a review of the original analytical scope, the project was refined to prioritise datasets that provide sufficient information to address the business objectives without introducing unnecessary processing complexity.

#### 4.1 Selected Datasets

| Dataset Group | CSV Files | Granularity | Intended Use |
|---|---:|---|---|
| Daily Activity | 2 | Daily | Activity patterns, recorded sedentary time and behavioural indicators |
| Hourly Steps | 2 | Hourly | Intraday movement patterns and recorded inactivity |
| Hourly Calories | 2 | Hourly | Intraday estimated energy expenditure |
| Hourly Intensities | 2 | Hourly | Intraday activity intensity patterns |
| Daily Sleep | 1 | Daily | Sleep duration, time in bed and estimated sleep efficiency |
| **Total** | **9** | | |

The selected datasets provide complementary information across two levels of temporal granularity.

Daily observations support the analysis of overall wellness behaviours, differences between users and patterns across days of the week.

Hourly observations support a more detailed investigation of intraday routines, activity distribution and estimated energy expenditure.

Daily sleep observations provide an additional wellness dimension that can be integrated with compatible daily activity records.

#### 4.2 Excluded Datasets

| Dataset Group | CSV Files | Reason for Exclusion |
|---|---:|---|
| Minute Activity | 8 | Daily and hourly observations provide sufficient granularity for the revised business questions |
| Minute Sleep | 2 | Detailed sleep timing and sleep status analysis are outside the project scope |
| Heart Rate | 2 | Physiological heart rate analysis is outside the revised business objectives |
| Weight and Body Metrics | 2 | Body composition and weight-related analysis are outside the revised scope |
| Separate Daily Datasets | 3 | Selected metrics are already available in the daily activity datasets |
| Wide Minute Datasets | 3 | Alternative minute-level representations are not required |
| **Total** | **20** | |

The exclusion of these datasets is a methodological decision based on analytical relevance and proportionality rather than a conclusion that the excluded data are inaccurate or unusable.

The equivalence of alternative dataset representations has not been independently established, as these comparisons are no longer necessary for the revised analytical scope.

All excluded datasets remain available in the original local source archive.

#### 4.3 Final Analytical Scope

| Indicator | Value |
|---|---:|
| Original CSV Files | 29 |
| Selected CSV Files | 9 |
| Excluded CSV Files | 20 |
| Selected Temporal Granularities | 2 |
| Main Analytical Dataset Categories | 3 |

The analytical strategy prioritises the integration of complementary wellness metrics rather than maximising the number of datasets used.

### 5. Data Dictionary

The following data dictionary describes the variables available in the selected datasets.

Data types represent the standardised or proposed analytical schema in Google BigQuery.

Source fields are initially imported as STRING values to preserve the original representations and allow systematic validation before conversion.

#### 5.1 Daily Activity

| Variable | Description | Unit | Analytical Data Type |
|---|---|---|---|
| Id | User identifier | — | STRING |
| ActivityDate | Date of activity recording | Date | DATE |
| TotalSteps | Total daily steps | Steps | INT64 |
| TotalDistance | Total recorded distance | km | FLOAT64 |
| TrackerDistance | Distance recorded by the tracker | km | FLOAT64 |
| LoggedActivitiesDistance | Distance associated with logged activities | km | FLOAT64 |
| VeryActiveDistance | Distance associated with very active periods | km | FLOAT64 |
| ModeratelyActiveDistance | Distance associated with moderately active periods | km | FLOAT64 |
| LightActiveDistance | Distance associated with lightly active periods | km | FLOAT64 |
| SedentaryActiveDistance | Distance associated with the sedentary category | km | FLOAT64 |
| VeryActiveMinutes | Time classified as very active | Minutes | INT64 |
| FairlyActiveMinutes | Time classified as fairly active | Minutes | INT64 |
| LightlyActiveMinutes | Time classified as lightly active | Minutes | INT64 |
| SedentaryMinutes | Time classified as sedentary | Minutes | INT64 |
| Calories | Estimated daily energy expenditure | kcal | INT64 |

Daily activity observations represent device-recorded behavioural metrics rather than independently measured physiological outcomes.

#### 5.2 Hourly Activity

| Variable | Description | Unit | Analytical Data Type |
|---|---|---|---|
| Id | User identifier | — | STRING |
| ActivityHour | Date and hour of recording | Date and time | DATETIME |
| StepTotal | Steps recorded during the hour | Steps | INT64 |
| Calories | Estimated hourly energy expenditure | kcal | INT64 |
| TotalIntensity | Total recorded intensity during the hour | Device-defined | INT64 |
| AverageIntensity | Average recorded intensity during the hour | Device-defined | FLOAT64 |

Hourly steps, calories and intensity measurements are stored in separate original CSV files.

These complementary metrics are integrated into a single hourly activity table after validating their key uniqueness and compatibility.

Intensity measurements will be interpreted according to their device-defined scale. Clinical or physiological interpretations will not be inferred without supporting documentation.

#### 5.3 Daily Sleep

| Variable | Description | Unit | Proposed Analytical Data Type |
|---|---|---|---|
| Id | User identifier | — | STRING |
| SleepDay | Date associated with the sleep summary | Date | DATE |
| TotalSleepRecords | Number of recorded sleep episodes | Records | INT64 |
| TotalMinutesAsleep | Total recorded time asleep | Minutes | INT64 |
| TotalTimeInBed | Total recorded time in bed | Minutes | INT64 |

Daily sleep observations are available only for the second export period.

Estimated sleep efficiency may be derived from the relationship between recorded sleep duration and time in bed:

Sleep Efficiency (%) = Total Minutes Asleep / Total Time in Bed × 100

This indicator will be calculated only for valid observations with positive recorded time in bed.

Estimated sleep efficiency will be treated as a descriptive behavioural indicator rather than a clinical measurement of sleep quality.

Daily sleep summaries do not provide sufficient information to establish detailed sleep timing, sleep stages or overnight physiological changes.

#### 5.4 Derived Variables

Additional analytical variables will be created during the Process and Analyze phases.

| Derived Variable | Definition | Purpose |
|---|---|---|
| source_period | Identifier of the original export period | Data provenance |
| total_active_minutes | Sum of very active, fairly active and lightly active minutes | Daily activity duration |
| total_recorded_minutes | Sum of active and sedentary minutes | Recording completeness assessment |
| below_1440_minutes | Indicates whether total recorded minutes are below 1,440 | Data quality monitoring |
| zero_steps_and_calories | Indicates simultaneous zero steps and zero estimated calories | Potential recording anomaly |
| sedentary_share | Recorded sedentary minutes divided by total recorded minutes | Relative recorded sedentary behaviour |
| sleep_efficiency_pct | Recorded minutes asleep divided by time in bed, multiplied by 100 | Descriptive sleep indicator |
| day_of_week | Day of the week derived from the activity or sleep date | Weekly behavioural patterns |
| is_weekend | Indicates whether an observation occurred on Saturday or Sunday | Weekday and weekend comparisons |
| hour_of_day | Hour extracted from the hourly activity timestamp | Intraday behavioural patterns |

Derived indicators will be calculated using valid denominators and appropriate handling of missing or anomalous observations.

Total recorded minutes will not be interpreted as a direct measurement of device wear time.

### 6. Data Granularity and Relationships

The selected datasets contain observations at two temporal granularities.

| Dataset Group | Granularity | Candidate Key |
|---|---|---|
| Daily Activity | User and day | Id + ActivityDate |
| Hourly Steps | User and hour | Id + ActivityHour |
| Hourly Calories | User and hour | Id + ActivityHour |
| Hourly Intensities | User and hour | Id + ActivityHour |
| Daily Sleep | User and sleep summary date | Id + SleepDay |

Candidate keys are validated for uniqueness and completeness before integration.

When processing the two original export periods, the source period is temporarily included in the analytical key to distinguish observations originating from different exports.

Overlapping records are investigated and resolved before the creation of final clean tables.

#### 6.1 Daily Activity Integration

The two daily activity exports are combined vertically to create a single daily activity dataset.

The final analytical grain is:

**One record per user per calendar day.**

Overlapping user-date observations are resolved using a documented conflict resolution strategy.

Original observations remain preserved in the raw dataset.

#### 6.2 Hourly Activity Integration

The hourly steps, calories and intensity datasets are integrated horizontally using:

- Source period
- User identifier
- Activity hour

The compatibility of these keys has been confirmed through SQL validation.

After integrating the complementary metrics, overlapping observations between the two exports are removed.

The final analytical grain is:

**One record per user per hour.**

#### 6.3 Daily Activity and Sleep Integration

Daily activity and daily sleep observations will be integrated using:

- User identifier
- Analytical date

The daily activity dataset will provide the primary analytical population.

A LEFT JOIN may be used to retain activity observations even when corresponding sleep data are unavailable.

Analyses involving sleep metrics will be restricted to observations with compatible and valid sleep records.

Missing sleep observations will not be interpreted as zero sleep.

The date assigned to each sleep summary will be used according to its source representation, with the limitations of overnight date attribution acknowledged.

#### 6.4 Integration Across Temporal Granularities

Daily and hourly activity datasets will primarily be analysed at their respective levels of granularity.

Where integration is analytically useful, hourly observations will be aggregated to the daily level before being combined with daily activity or sleep metrics.

Daily totals and hourly-derived totals will not be added together, as they may represent overlapping measurements of the same behaviour.

Differences in recording coverage will be considered when comparing metrics across temporal granularities.

This approach prevents unintended duplication, many-to-many joins and artificial increases in aggregated metrics.

#### 6.5 Temporal Representation

Temporal fields are represented using DATE or DATETIME values because the available CSV timestamps do not explicitly specify time zones.

No unsupported time zone conversion will be applied.

Intraday patterns will therefore be interpreted according to the recorded clock times rather than a confirmed common geographical time zone.

### 7. Data Credibility – ROCCC Assessment

The reliability of the dataset was assessed using the ROCCC framework.

| Criterion | Assessment | Explanation |
|---|---|---|
| Reliable | Limited | Device-generated observations provide useful behavioural information, but the small sample and unknown measurement conditions limit generalisability. |
| Original | Partially verified | The dataset contains exported Fitbit measurements, but the complete original collection and processing methodology is not independently documented. |
| Comprehensive | Limited | Multiple wellness dimensions are available, but recording coverage varies across users and demographic information is insufficient. |
| Current | Limited | The data were collected in 2016 and may not reflect contemporary wearable technology or consumer behaviour. |
| Cited | Partially satisfied | The dataset is referenced by Google and publicly available through Kaggle, although the complete provenance of the original collection remains limited. |

Overall, the dataset is considered suitable for exploratory and educational analysis.

However, its limitations prevent it from being treated as a representative sample of Bellabeat customers or the current wearable technology market.

### 8. Data Licensing, Privacy and Accessibility

The original Google case study brief and the Kaggle dataset listing identify the Fitbit dataset as distributed under a CC0 – Public Domain licence.

The case study brief attributes the dataset to Mobius, and the Kaggle dataset is accessible through the arashnic account URL.

The complete provenance of the original data collection has not been independently established.

Although the dataset is publicly accessible, it contains individual-level wellness and behavioural information.

The following principles will be applied:

- Preserve the original source files.
- Treat user identifiers as pseudonymous identifiers.
- Avoid attempts to identify individual participants.
- Avoid publishing individual-level health or behavioural records.
- Publish aggregated analytical results that reduce the risk of individual identification.
- Avoid reporting excessively small groups or potentially identifying combinations of metrics.
- Restrict the publication of raw and intermediate datasets containing individual-level information.
- Provide links to the original dataset for reproducibility.
- Exclude credentials and sensitive configuration files from the public repository.

The project will be published on GitHub with documented SQL scripts, analytical methodology and aggregated results.

Tableau Public visualisations will use appropriately aggregated datasets without exposing individual user identifiers or underlying individual-level wellness records.

### 9. Data Quality Assessment

Preliminary exploration was conducted using Microsoft Excel and Power Query for the two daily activity exports.

During the initial import, differences between American and Italian regional settings caused incorrect interpretation of decimal values and dates.

These issues were addressed by removing automatic type conversions and applying appropriate data types using English (United States) regional settings where required.

The preliminary findings were subsequently investigated through systematic SQL validation in Google BigQuery.

#### 9.1 Daily Activity Validation

| Quality Indicator | Period 1 | Period 2 |
|---|---:|---:|
| Rows | 457 | 940 |
| Columns | 15 | 15 |
| Distinct User IDs | 35 | 33 |
| First Recorded Date | 2016-03-12 | 2016-04-12 |
| Last Recorded Date | 2016-04-12 | 2016-05-12 |
| Missing Values | 0 | 0 |
| Invalid Date Values | 0 | 0 |
| Invalid Numeric Conversions | 0 | 0 |
| Duplicate User-Date Keys | 0 | 0 |

Both daily activity datasets passed the structural, completeness and key uniqueness checks conducted in Excel and Google BigQuery.

#### 9.2 Comparison Between Daily Activity Exports

| Indicator | Result |
|---|---:|
| Total Rows Before Integration | 1,397 |
| Distinct User IDs – Period 1 | 35 |
| Distinct User IDs – Period 2 | 33 |
| Common User IDs | 33 |
| Combined Distinct User IDs | 35 |
| Overlapping Calendar Days | 1 |
| Overlapping User-Date Keys | 24 |
| Identical Overlapping Records | 0 |
| Conflicting Overlapping Records | 24 |
| Distinct User-Date Keys Across Both Exports | 1,373 |

The two daily activity exports overlap on 12 April 2016.

All 24 overlapping user-date keys contain conflicting measurements.

The subsequent investigation in BigQuery found that:

- All 24 records from Period 2 contain higher daily step counts.
- All 24 records from Period 2 contain higher estimated calorie expenditure.
- Twenty-one records from Period 2 contain higher total recorded minutes.
- Two records contain equal total recorded minutes.
- One record from Period 2 contains lower total recorded minutes.

These findings suggest that the second export may contain more complete daily observations for the overlapping date.

However, higher recorded values do not independently prove greater measurement accuracy.

A documented conflict resolution strategy was therefore established during the Process phase, prioritising the second export for matching user-date keys.

#### 9.3 Daily Activity Quality Observations

| Quality Indicator | Period 1 | Period 2 |
|---|---:|---:|
| Negative Step Counts | 0 | 0 |
| Negative Distance Values | 0 | 0 |
| Negative Duration Values | 0 | 0 |
| Negative Calorie Values | 0 | 0 |
| Total Recorded Minutes Above 1,440 | 0 | 0 |
| Total Recorded Minutes Below 1,440 | 224 | 462 |
| Zero Step Counts | 61 | 77 |
| Zero Calorie Values | 5 | 4 |
| Simultaneous Zero Steps and Calories | 5 | 4 |

Observations with zero steps or fewer than 1,440 recorded minutes are not automatically considered invalid.

Simultaneous zero steps and zero estimated calories are flagged as potential recording anomalies.

The absence of complete recording context prevents these observations from being conclusively attributed to inactivity, device non-wear or incomplete tracking.

The treatment of these observations is documented in the Process phase.

#### 9.4 Hourly Activity Validation

| Quality Indicator | Period 1 | Period 2 |
|---|---:|---:|
| Rows per Metric Dataset | 24,084 | 22,099 |
| Distinct User IDs per Dataset | 34 | 33 |
| First Recorded Timestamp | 2016-03-12 00:00:00 | 2016-04-12 00:00:00 |
| Last Recorded Timestamp | 2016-04-12 10:00:00 | 2016-05-12 15:00:00 |
| Missing Values | 0 | 0 |
| Invalid Datetime Values | 0 | 0 |
| Invalid Numeric Conversions | 0 | 0 |
| Duplicate Keys | 0 | 0 |
| Missing Keys Across Metric Datasets | 0 | 0 |
| Perfectly Matching Hourly Keys | 24,084 | 22,099 |
| Negative Metric Values | 0 | 0 |
| Misaligned Hourly Timestamps | 0 | 0 |

The validation confirmed a one-to-one relationship between hourly steps, calories and intensity records within each original export period.

The three metric datasets can therefore be integrated without losing observations or multiplying records.

#### 9.5 Comparison Between Hourly Activity Exports

| Metric | Overlapping Records | Identical Records | Conflicting Records |
|---|---:|---:|---:|
| Steps | 175 | 175 | 0 |
| Calories | 175 | 175 | 0 |
| Intensities | 175 | 175 | 0 |

The overlapping hourly observations cover recorded timestamps between 00:00 and 10:00 on 12 April 2016.

Unlike the daily activity exports, the overlapping hourly records contain identical measurements.

These duplicate observations can be resolved without modifying the recorded metric values.

The second export is prioritised for overlapping keys to maintain a consistent data provenance strategy.

#### 9.6 Daily Sleep – Preliminary Assessment

The daily sleep dataset is available only in the second export period.

The preliminary inventory indicates 413 rows and five columns.

Potential duplicate observations have been identified as an issue requiring investigation, but their exact number and characteristics remain subject to SQL validation.

The daily sleep dataset will be assessed for:

- Row and column counts.
- Distinct user counts.
- Actual temporal coverage.
- Missing values and invalid records.
- Date and numeric type compatibility.
- Exact duplicate rows and duplicate user-date keys.
- Negative or implausible sleep durations.
- Consistency between recorded time asleep and time in bed.
- Compatibility with daily activity observations.

Final sleep coverage and the number of valid observations will be documented in the Process phase.

#### 9.7 Validation Strategy

Systematic SQL validation focuses exclusively on the nine datasets included in the revised analytical scope.

The validation framework includes:

- Row and column counts.
- Data type and date format validation.
- Distinct user counts.
- Missing values and invalid records.
- Duplicate candidate keys.
- Exact and conflicting overlapping records.
- Temporal coverage and recording consistency.
- Numeric ranges and potential anomalies.
- Join coverage and relationship cardinality.
- Consistency between raw and transformed row counts.

Detailed transformation logic, conflict resolution rules and final table validation results are documented separately in the Process phase.

The absence of missing values or duplicate keys does not guarantee that a dataset is complete, accurate or representative.

### 10. Data Limitations

Several limitations must be considered when interpreting the analytical findings.

| Limitation | Analytical Implication |
|---|---|
| Limited Sample Size | Findings cannot be confidently generalised to the wider population. |
| Historical Data | Recorded behaviours may differ from current wearable usage patterns. |
| External Fitbit Data | Participants cannot be assumed to represent Bellabeat customers. |
| Limited Demographic Information | Gender, age and other demographic characteristics cannot be reliably assessed. |
| Unequal Recording Coverage | Comparisons may involve different numbers of recorded days or hours. |
| Limited Sleep Coverage | Sleep-related analysis is restricted to the second export period and users with available observations. |
| Device-Based Estimates | Recorded activity, energy expenditure and sleep indicators may contain measurement errors. |
| Missing Recording Context | Inactivity cannot always be distinguished from device non-wear or incomplete tracking. |
| Temporal Overlap | Overlapping observations require documented resolution before integration. |
| Unspecified Time Zones | Intraday patterns reflect recorded clock times without confirmed geographical alignment. |
| Sleep Date Attribution | Daily sleep summaries do not establish precise overnight timing or causal direction between activity and sleep. |
| Observational Data | Identified relationships cannot establish causality. |
| Missing Business Metrics | Direct measurement of app engagement, customer retention, revenue and marketing effectiveness is not possible. |

The analysis will remain exploratory and descriptive.

Comparisons between users will consider differences in observation frequency and recording coverage where appropriate.

Recording frequency will be interpreted as data availability rather than direct evidence of application engagement.

Recorded sedentary time and periods of zero activity will not be interpreted as definitive physiological measurements of sedentary behaviour.

Estimated energy expenditure and sleep efficiency will be treated as descriptive device-based indicators rather than clinical measurements.

Behavioural profiles and marketing recommendations will be treated as exploratory findings and business hypotheses requiring validation with more recent and representative Bellabeat-specific data.

### 11. References

- Google Data Analytics Professional Certificate – Case Study 2: *How Can a Wellness Technology Company Play It Smart?*
- [Google Data Analytics Capstone: Complete a Case Study](https://www.coursera.org/learn/google-data-analytics-capstone)
- [FitBit Fitness Tracker Data – Kaggle](https://www.kaggle.com/datasets/arashnic/fitbit)
- Original source archive: `Bellabeat_Portfolio.zip`
- Preliminary exploration workbook: `data/intermediate/bellabeat_data_exploration.xlsx`
- SQL validation scripts: `sql/01_validation/`
- SQL cleaning scripts: `sql/02_cleaning/`

---

**Previous Phase:** [01 – Ask](01_ask.md)  
**Next Phase:** [03 – Process](03_process.md)