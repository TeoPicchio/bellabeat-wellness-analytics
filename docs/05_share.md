# 05 – Share

## 1. Objective

The Share phase focuses on communicating analytical
findings through interactive visualisations, translating
data into actionable business insights for Bellabeat's
product and marketing strategy.

## 2. Data Visualisation

Two interactive dashboards were developed using Tableau
and published on Tableau Public.

The dashboards use aggregated datasets exported from
Google BigQuery following data cleaning, validation,
integration and exploratory analysis.

## 3. Dashboard 1 – Physical Activity & Energy Expenditure

The first dashboard focuses on physical activity,
sedentary behaviour and estimated energy expenditure.

### Key Performance Indicators

- Total users
- Average daily steps
- Average daily calories
- Average daily active minutes

### Visualisations

- Daily Step Distribution
- Weekly Activity Patterns
- Hourly Activity Patterns
- Recorded Sedentary Share Distribution
- Correlations with Estimated Calorie Expenditure

### Key Findings

- 34.67% of eligible daily observations record fewer
  than 5,000 steps.
- Average recorded hourly steps show peaks at 12:00
  and 19:00.
- Approximately 67.7% of eligible daily observations
  have a recorded sedentary share of at least 75%.
- Daily steps and active minutes show strong positive
  within-user correlations with estimated calorie
  expenditure (r = 0.80 and r = 0.78, respectively).

## 4. Dashboard 2 – Sleep & Wellness Behaviour

The second dashboard explores sleep patterns,
activity–sleep relationships and behavioural user
segmentation.

### Visualisations

- Sleep Duration Distribution
- Weekly Sleep Patterns
- Correlations between Physical Activity and Sleep
- Behavioural User Segmentation

### Key Findings

- 44.15% of recorded sleep observations fall below
  seven hours.
- Sunday records the highest average sleep duration
  (7.55 hours), while Thursday records the lowest
  (6.69 hours).
- Overall and within-user correlations between
  physical activity and sleep outcomes are weak.
- 28.57% of users belong to the low-movement /
  high-sedentary-share segment.
- 5.71% of users have insufficient observations
  for behavioural classification.

## 5. Visualisation Design

Both dashboards follow a consistent visual design:

- Fixed dimensions: 1280 × 2020 pixels.
- Consistent colour palette and typography.
- Customised tooltips.
- Clearly labelled metrics and measurement units.
- Dedicated key insights sections.
- Explicit data sources, sample sizes and limitations.
- Consistent scales for correlation comparisons.
- Interactive navigation between dashboards.

## 6. Data Privacy and Publication

The published dashboards use aggregated analytical
outputs rather than individual-level wearable records.

Behavioural metrics for small segments are suppressed
where appropriate.

No individual user identifiers are displayed.

## 7. Limitations

- Historical data collected in 2016.
- Small, non-representative sample.
- Unknown participant demographics.
- Limited sleep data coverage.
- Recorded sedentary time does not necessarily
  represent actual sitting time.
- Estimated calorie expenditure may be influenced
  by wearable device algorithms.
- Correlation does not imply causation.
- Behavioural segments are exploratory and require
  further validation.
- Fitbit users are not necessarily representative
  of Bellabeat customers.

## 8. Deliverables

- Two interactive Tableau dashboards.
- Nine analytical visualisations.
- Four key performance indicators.
- Ten aggregated CSV datasets.
- Packaged Tableau workbook (.twbx).
- Public Tableau visualisation.

## 9. Tableau Public

[Bellabeat – Wearable Data & Wellness Behaviour Analytics](https://public.tableau.com/app/profile/matteo.picchio2985/viz/Bellabeat-WearableDataWellnessBehaviourAnalytics/PhysicalActivityEnergyExpenditure)

## 10. Outcome

The Share phase translates the analytical findings
into accessible business insights, providing the
foundation for the strategic recommendations
developed during the Act phase.