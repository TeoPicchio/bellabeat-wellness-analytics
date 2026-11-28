# Bellabeat | Wearable Data & Wellness Behaviour Analytics

**Independent data analytics portfolio project · Google Data Analytics Professional Certificate case study**

This project explores historical Fitbit wearable data to identify opportunities for personalised wellness experiences, product development and behaviour-based marketing for the Bellabeat App.

[View the interactive Tableau dashboards](https://public.tableau.com/app/profile/matteo.picchio2985/viz/Bellabeat-WearableDataWellnessBehaviourAnalytics/PhysicalActivityEnergyExpenditure) · [Read the business report](reports/Bellabeat_Business_Report.md) · [Explore the SQL scripts](sql/)

## Business objective

The analysis addresses three business questions:

1. What are some trends in smart device usage?
2. How could these trends apply to Bellabeat customers?
3. How could these trends help influence Bellabeat's marketing strategy?

The goal is to translate exploratory behavioural evidence into testable product and marketing recommendations, rather than to assume that Fitbit users represent Bellabeat customers.

## Dataset and scope

Source: [Fitbit Fitness Tracker Data (Kaggle)](https://www.kaggle.com/datasets/arashnic/fitbit).

| Analytical coverage | Value |
|---|---:|
| Overall observation period | 12 March – 12 May 2016 |
| Distinct user IDs | 35 |
| Cleaned daily activity records | 1,373 |
| Eligible daily activity records | 1,367 |
| Hourly activity records | 46,008 |
| Sleep records | 410 |
| Distinct user IDs with sleep records | 24 |
| Sleep observation period | 12 April – 12 May 2016 |
| Matched records for activity–sleep correlations | 409 (23 user IDs) |

The analytical populations differ by metric. Distinct IDs are not independently verified individuals, and missing observations do not indicate zero activity or sleep.

## Tools and technical skills

| Tool | Application |
|---|---|
| Microsoft Excel & Power Query | Data exploration, profiling and quality checks |
| SQL & Google BigQuery | Validation, cleaning, deduplication, integration, aggregation and exploratory analysis |
| Tableau | Dashboard development, KPI cards, visual storytelling and custom tooltips |
| Visual Studio Code & Markdown | SQL scripts, technical documentation and business reporting |

The project demonstrates multi-period data integration, key-based duplicate handling, data quality validation, analytical eligibility rules, Pearson correlation analysis (overall and within-user), rule-based behavioural segmentation and communication of business insights.

## Analytical workflow

The project follows the six phases of the Google Data Analytics framework.

| Phase | Description | Documentation |
|---|---|---|
| Ask | Business problem, stakeholders and analytical questions | [01 – Ask](docs/01_ask.md) |
| Prepare | Source selection, dataset exploration and limitations | [02 – Prepare](docs/02_prepare.md) |
| Process | Cleaning, validation, deduplication and integration | [03 – Process](docs/03_process.md) |
| Analyse | SQL analysis, correlations, segmentation and exports | [04 – Analyse](docs/04_analyze.md) |
| Share | Tableau dashboards and communication of findings | [05 – Share](docs/05_share.md) |
| Act | Strategic recommendations, KPIs and proposed experiments | [06 – Act](docs/06_act.md) |

## Key findings

| Area | Observed result | Business implication |
|---|---|---|
| Physical activity | 7,410 average daily steps; 34.67% of eligible daily records below 5,000 steps | Test personalised movement goals |
| Recorded sedentary behaviour | 67.67% of eligible daily records have a recorded sedentary share of at least 75% | Test optional movement-break reminders |
| Activity timing | Local peaks in average recorded hourly steps at 12:00 and 19:00 | Investigate notification timing experimentally |
| Estimated energy expenditure | Within-user correlations with daily steps (r = 0.80) and active minutes (r = 0.78) | Explore movement-related feedback without causal calorie claims |
| Sleep | 44.15% of recorded sleep observations below seven hours; mean recorded duration of 6.99 hours | Test personalised sleep awareness and educational guidance |
| Activity–sleep relationships | All displayed correlations have absolute coefficients of approximately 0.20 or less | Avoid assuming strong linear relationships between the selected activity and sleep measures |
| Behavioural segmentation | 28.57% of distinct IDs in the low-movement / high-sedentary-share segment | Test differentiated in-app experiences and messaging |

### Behavioural segmentation

| Segment | User IDs | Share |
|---|---:|---:|
| Low movement / High sedentary share | 10 | 28.57% |
| Intermediate movement | 16 | 45.71% |
| High movement | 7 | 20.00% |
| Insufficient observations | 2 | 5.71% |

Shares may not total exactly 100% because of rounding. Segments are exploratory, not clinical classifications. Missing behavioural metrics for the insufficient-observations group are not treated as zero.

## Interactive dashboards

Both dashboards are available in one [Tableau Public workbook](https://public.tableau.com/app/profile/matteo.picchio2985/viz/Bellabeat-WearableDataWellnessBehaviourAnalytics/PhysicalActivityEnergyExpenditure). Use the workbook tabs to switch between them.

### 1. Physical Activity & Energy Expenditure

Four KPI cards and five analytical charts covering daily step distribution, weekly and hourly activity patterns, recorded sedentary share and correlations with estimated calorie expenditure.

![Physical Activity & Energy Expenditure](visualizations/physical_activity_dashboard.png)

### 2. Sleep & Wellness Behaviour

Four analytical charts covering sleep duration distribution, weekly sleep patterns, activity–sleep correlations and behavioural user segmentation.

![Sleep & Wellness Behaviour](visualizations/sleep_wellness_dashboard.png)

Both dashboards include customised tooltips, key findings, sample information and methodological limitations. The visualisations are based on ten aggregated CSV outputs.

## Strategic recommendations

| Proposed priority | Initiative | Primary experiment KPI |
|---|---|---|
| 1 | Personalised Movement & Activity Guidance | Mean daily steps per eligible user |
| 2 | Sleep Awareness & Wellness Guidance | Weekly sleep-feature engagement |
| 3 | Behaviour-Based Marketing & Personalisation | Promoted-feature adoption rate |

Validate the initiatives with current Bellabeat customer data and controlled experiments before wider implementation. Monitor data completeness, opt-outs and customer experience alongside primary outcomes. These proposals are hypotheses, not measured commercial impacts.

See the [business report](reports/Bellabeat_Business_Report.md) and [Act phase](docs/06_act.md) for the full measurement plan and proposed implementation roadmap.

## Repository structure

```text
Bellabeat_Case_Study/
├── README.md
├── data/
│   └── processed/
│       └── tableau/          # Aggregated visualisation inputs
├── docs/                    # Six analytical phases
├── sql/                     # Validation, cleaning, integration, analysis and exports
├── reports/                 # Business report
└── visualizations/          # Tableau project materials
```

The structure above describes the intended public portfolio. Raw and individual-level data, local exploration files and user identifiers should not be included in the public repository.

## Reproducing the analysis

1. Obtain the original dataset from the linked Kaggle source.
2. Review the source selection and processing methodology in `docs/`.
3. Load the selected source files into BigQuery and adapt project and dataset identifiers in the SQL scripts to your environment.
4. Execute the scripts in dependency order: validation, cleaning, integration, analysis and exports.
5. Use the resulting aggregate CSV files to reproduce the Tableau visualisations.

Local BigQuery permissions, dataset locations and source-file paths may need to be configured. The public workbook and business report allow the results to be reviewed without running BigQuery.

## Limitations

- Historical observations from 2016, with a small, non-representative sample and unknown demographics.
- Limited sleep coverage and unequal numbers of observations across users.
- Recorded sedentary time does not necessarily correspond to actual sitting time.
- Estimated calorie expenditure may partly reflect wearable-device algorithms.
- Correlation does not imply causation; segmentation requires further validation.
- No Bellabeat-specific app engagement, conversion, revenue or retention data are available, preventing reliable estimates of commercial impact.

## Author

**Matteo Picchio**

Independent educational and portfolio project based on the Google Data Analytics Professional Certificate case study. Not affiliated with or commissioned by Bellabeat.
