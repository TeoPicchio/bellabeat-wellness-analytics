# Bellabeat – Wearable Data & Wellness Behaviour Analytics

**Author:** Matteo Picchio  
**Project:** Google Data Analytics Professional Certificate – Case Study 2  
**Industry:** Fitness, Wellness & Wearable Technology  
**Project Type:** Multidimensional Data Analytics & Marketing Analytics  
**Selected Product:** Bellabeat App  

---

## Phase 1 – Ask

### 1. Company Background

Bellabeat is a technology company founded in 2013 by Urška Sršen and Sando Mur, specialising in health-focused smart products designed for women.

The company combines technology, design and wellness to help users better understand their health and daily habits through data related to physical activity, sleep, stress and reproductive health.

According to the case study brief, Bellabeat aims to identify new growth opportunities in the smart device market through data-driven insights and marketing strategies.

### 2. Business Scenario

For this case study, I assume the role of a Junior Data Analyst within Bellabeat's Marketing Analytics Team.

Urška Sršen, Bellabeat's co-founder and Chief Creative Officer, has requested an analysis of smart device usage data to better understand consumer behaviour and identify potential growth opportunities.

This project extends the original case study through a multidimensional analysis of publicly available Fitbit data, exploring physical activity, sedentary behaviour, estimated energy expenditure, sleep patterns and recording habits.

Rather than analysing these dimensions independently, the project aims to investigate their relationships and identify meaningful wellness behaviour profiles that could inform Bellabeat's marketing strategy.

The analysis combines daily and hourly activity data with daily sleep records, enabling the exploration of behavioural patterns across different temporal granularities.

The final results will be presented to Bellabeat's executive team within the simulated business scenario.

This project is an independent educational case study and does not represent an official collaboration with Bellabeat or Fitbit.

### 3. Products and Services

According to the original case study brief, Bellabeat offers the following products and services:

| Product | Description |
|---|---|
| Bellabeat App | A wellness application providing insights into activity, sleep, stress, menstrual cycles and mindfulness. |
| Bellabeat Leaf | A wearable wellness tracker monitoring physical activity, sleep and stress. |
| Bellabeat Time | A watch combining traditional design with smart wellness tracking technology. |
| Bellabeat Spring | A smart water bottle designed to monitor daily water intake. |
| Bellabeat Membership | A subscription-based service offering personalised wellness guidance. |

### 4. Product Selection

The selected product for this case study is the **Bellabeat App**.

The application was selected because its wellness tracking features provide a relevant context for exploring multiple dimensions of user behaviour, including physical activity, sedentary behaviour and sleep habits.

Integrating daily and hourly wellness metrics may help identify behavioural patterns, potential user needs and opportunities for personalised wellness content, engagement initiatives and targeted marketing communication.

The Bellabeat App also provides a suitable business context for exploring how behavioural insights could support personalised activity goals, wellness reminders, educational content and user-specific recommendations.

### 5. Key Stakeholders

| Stakeholder | Role | Interest in the Analysis |
|---|---|---|
| Urška Sršen | Co-founder and Chief Creative Officer | Identifying growth opportunities and improving marketing strategy. |
| Sando Mur | Co-founder and Executive Team Member | Supporting strategic business decisions through data-driven insights. |
| Bellabeat Marketing Analytics Team | Data collection, analysis and reporting | Understanding consumer behaviour and developing actionable recommendations. |

The primary audience for the final analysis is Bellabeat's executive team.

### 6. Business Task

Conduct a multidimensional analysis of publicly available Fitbit wearable device data to identify meaningful patterns and relationships across physical activity, sedentary behaviour, estimated energy expenditure, sleep and recording habits.

Combine daily and hourly observations to understand how wellness behaviours vary across users, days of the week and hours of the day.

Integrate activity and sleep data, where compatible observations are available, to explore potential relationships between different wellness behaviours.

Use these findings to identify meaningful behavioural user segments and evaluate how different wellness profiles could inform personalised experiences, user engagement initiatives and targeted marketing strategies for the Bellabeat App.

The final objective is to translate analytical findings into three actionable, evidence-based marketing recommendations, while acknowledging the limitations of the available data.

### 7. Business Questions

#### 7.1 Primary Business Questions

The following questions are defined in the original Google Data Analytics case study:

1. What are some trends in smart device usage?
2. How could these trends apply to Bellabeat customers?
3. How could these trends help influence Bellabeat's marketing strategy?

#### 7.2 Supporting Analytical Questions

The supporting questions are organised into six interconnected analytical areas.

**A. Physical Activity and Sedentary Behaviour**

1. What are the main physical activity and recorded sedentary behaviour patterns among Fitbit users?
2. How do physical activity and periods of recorded inactivity vary throughout the day and across the week?
3. How do activity intensity, duration and consistency differ across users?

**B. Energy Expenditure Analysis**

4. What relationships exist between daily step counts, activity intensity, active minutes and estimated energy expenditure?
5. How does estimated energy expenditure vary across hours of the day and days of the week?

**C. Sleep Patterns**

6. What patterns emerge in recorded sleep duration, time in bed and estimated sleep efficiency?
7. How do recorded sleep habits vary across users and days of the week?

**D. Integrated Wellness Analysis**

8. What associations exist between physical activity, recorded sedentary time and sleep duration or estimated sleep efficiency?

**E. User Behaviour and Segmentation**

9. How consistently are activity and sleep observations recorded across users?
10. Can users be grouped into meaningful behavioural segments based on their activity patterns, recorded sedentary time and available sleep metrics?

**F. Marketing and Business Insights**

11. How could the identified behavioural patterns and user segments inform personalised wellness content and targeted marketing strategies?
12. What potential engagement initiatives could Bellabeat test based on the identified daily routines and wellness profiles?

The feasibility and interpretation of these questions will be assessed throughout the Prepare, Process and Analyze phases, considering data quality, temporal coverage, compatibility, recording completeness and sample size.

### 8. Project Objectives and Scope

#### Project Objectives

- Identify relevant patterns in wearable device data.
- Understand physical activity, recorded sedentary behaviour and daily routines.
- Analyse activity patterns across hours of the day and days of the week.
- Explore relationships between physical activity, activity intensity and estimated energy expenditure.
- Investigate sleep habits and their associations with physical activity and recorded sedentary time.
- Integrate complementary datasets across daily and hourly temporal granularities.
- Identify meaningful behavioural user segments.
- Translate analytical findings into potential marketing and engagement opportunities.
- Communicate results through effective and interactive data visualisations.

#### Project Scope

The project focuses on exploratory and descriptive analysis of publicly available Fitbit fitness tracker data collected between March and May 2016.

The analytical scope includes nine selected CSV files across three main dataset categories:

| Dataset Category | Selected CSV Files | Granularity | Analytical Purpose |
|---|---:|---|---|
| Daily Activity | 2 | Daily | Physical activity, sedentary minutes, activity duration and estimated energy expenditure. |
| Hourly Activity | 6 | Hourly | Intraday patterns in steps, estimated calorie expenditure and activity intensity. |
| Daily Sleep | 1 | Daily | Recorded sleep duration, time in bed and estimated sleep efficiency. |
| **Total** | **9** | **Daily and Hourly** | **Integrated wellness behaviour analysis.** |

The selected activity datasets cover both available export periods, while daily sleep data are available only for the second export period.

The analysis will prioritise the integration of complementary wellness metrics rather than the independent exploration of individual datasets.

Daily activity and hourly activity data will be analysed at their respective levels of granularity. Where appropriate, hourly observations will be aggregated to the daily level before integration with other daily metrics.

Activity and sleep analyses will be integrated using compatible user and date observations, while accounting for differences in temporal coverage and data availability.

Behavioural segmentation will primarily rely on activity metrics, with sleep characteristics incorporated where sufficient observations are available.

#### Out of Scope

The following data categories are excluded from the analytical scope:

- Minute-level physical activity data.
- Minute-level sleep data.
- Metabolic Equivalent of Task (MET) data.
- Second-level heart rate data.
- Weight, BMI and other body composition metrics.
- Supplementary datasets containing alternative representations of selected activity metrics.

These datasets remain part of the original data source but are excluded to maintain a focused and proportionate analytical scope.

Daily and hourly observations provide sufficient granularity to address the revised business questions without introducing unnecessary processing complexity.

#### Analytical Limitations

The following limitations will guide the interpretation of the results:

- The dataset contains a relatively small sample of Fitbit users.
- The observation period is limited, and the data were collected in 2016.
- Fitbit users may not be representative of Bellabeat's target customers.
- Demographic information required to assess representativeness is limited or unavailable.
- Sleep data have more limited temporal and user coverage than activity data.
- Missing observations and zero values may reflect recording limitations rather than actual behaviour.
- Recorded sedentary minutes and periods of zero activity are not definitive measures of physiological sedentary behaviour or device wear time.
- Calorie expenditure represents device-generated estimates rather than directly measured energy expenditure.
- Estimated sleep efficiency will be treated as a descriptive indicator derived from recorded sleep duration and time in bed, rather than a clinical assessment of sleep quality.
- Data recording frequency will not be interpreted as direct evidence of application engagement.
- Behavioural segments will be exploratory and will not represent validated Bellabeat customer personas.
- Observed associations will not be interpreted as causal relationships.

Since the dataset does not contain proprietary Bellabeat customer data, the findings cannot directly measure Bellabeat App engagement, customer retention, sales, conversion rates or marketing campaign performance.

Wellness metrics will not be used for clinical or medical assessments.

Marketing recommendations will therefore represent potential business opportunities and testable hypotheses requiring further validation through Bellabeat's proprietary customer data.

### 9. Expected Deliverables

The final project will include:

1. A clear summary of the business task and analytical objectives.
2. A description and assessment of the selected data sources.
3. Documentation of data validation, cleaning, transformation and integration.
4. Reproducible SQL scripts used for data processing and analysis.
5. A multidimensional analysis of wellness behaviour patterns.
6. Exploratory behavioural user segmentation.
7. Supporting data visualisations and interactive Tableau dashboards.
8. A summary of the key analytical findings and limitations.
9. Three actionable marketing recommendations supported by the analysis.

The completed case study will be documented and published on GitHub as a professional data analytics portfolio project, with interactive visualisations available through Tableau Public.

Published analytical outputs will focus on aggregated results and will avoid exposing individual-level wellness records or user identifiers.

The project will subsequently be presented on LinkedIn.

### 10. References

- Google Data Analytics Professional Certificate – Case Study 2: *How Can a Wellness Technology Company Play It Smart?*
- [Google Data Analytics Capstone: Complete a Case Study](https://www.coursera.org/learn/google-data-analytics-capstone)
- [FitBit Fitness Tracker Data – Kaggle](https://www.kaggle.com/datasets/arashnic/fitbit)

---

**Next Phase:** [02 – Prepare](02_prepare.md)