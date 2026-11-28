# Bellabeat | Wearable Data & Wellness Behaviour Analytics

**Business Report – Independent Portfolio Case Study**  
**Prepared by:** Matteo Picchio  
**Date:** 28 November 2026  
**Evidence period:** 12 March – 12 May 2016

## Executive Summary

This case study investigates wearable-device usage and wellness behaviour to identify opportunities for Bellabeat's app personalisation, product development and marketing strategy. It uses historical Fitbit observations as exploratory evidence, not as a representative sample of Bellabeat customers.

Movement-related personalisation is the recommended initial priority. Of 1,367 eligible daily activity observations, 34.67% recorded fewer than 5,000 steps and approximately 67.7% had a recorded sedentary share of at least 75%. These findings suggest testing adaptive movement goals and optional movement-break reminders.

Sleep-awareness features offer a complementary opportunity: 44.15% of 410 sleep observations recorded fewer than seven hours. However, activity–sleep correlations were weak, and sleep coverage was limited. The evidence therefore supports testing personalised sleep guidance rather than making claims about the effects of physical activity on sleep.

Behavioural segmentation identifies distinct movement patterns that could inform more relevant in-app experiences and marketing messages. Bellabeat should validate these hypotheses with current customer data and controlled experiments before committing to wider implementation. No revenue, retention or ROI uplift can be estimated from the available dataset.

## 1. Business Context and Analytical Objective

Bellabeat operates in the wearable technology and digital wellness sector. For this independent case study, the Bellabeat App is the selected product through which analytical insights could be translated into personalised experiences and marketing initiatives.

The analysis addresses three business questions:

1. What are some trends in smart device usage?
2. How could these trends apply to Bellabeat customers?
3. How could these trends help influence Bellabeat's marketing strategy?

The intended audience is product, marketing and business stakeholders evaluating which opportunities warrant further investigation and experimentation.

## 2. Data and Analytical Approach

The analysis follows the six phases of the Google Data Analytics framework: Ask, Prepare, Process, Analyse, Share and Act. Data were explored, cleaned, validated and integrated before the analytical outputs were exported for visualisation in Tableau.

| Evidence base | Coverage |
|---|---:|
| Distinct user IDs across the dataset | 35 |
| Eligible daily activity observations | 1,367 |
| Hourly activity observations | 46,008 |
| Sleep observations | 410 |
| Distinct IDs with sleep observations | 24 |
| Overall observation period | 12 March – 12 May 2016 |
| Sleep observation period | 12 April – 12 May 2016 |

The units of analysis differ across daily activity, hourly activity, sleep records and user-level segmentation. These populations should not be treated as interchangeable. Distinct user IDs are not independently verified individuals.

**Tools:** Microsoft Excel, Power Query, SQL, Google BigQuery, Visual Studio Code and Tableau.

The supporting [methodology](../docs/03_process.md) and [analysis documentation](../docs/04_analyze.md) provide further technical context. Results below are drawn from the two [published Tableau dashboards][1].

## 3. Key Analytical Findings

### 3.1 Movement and sedentary behaviour suggest a personalisation opportunity

| Metric | Observed result |
|---|---:|
| Average daily steps | 7,410 |
| Average daily active minutes | 223 |
| Average daily estimated calorie expenditure | 2,305 kcal |
| Eligible daily observations below 5,000 steps | 34.67% |
| Eligible daily observations with recorded sedentary share ≥75% | Approximately 67.7% |

Saturday recorded the highest average daily step count (7,831), while Sunday recorded the lowest (6,641). Average hourly steps showed peaks at 12:00 and 19:00. These patterns provide hypotheses for testing when movement guidance may be useful; they do not establish the optimal times to deliver notifications.

Daily steps and total active minutes had strong positive within-user correlations with estimated calorie expenditure (r = 0.80 and r = 0.78, respectively). These associations are descriptive, and wearable algorithms may partly explain the relationship between movement measures and estimated calories.

**Business implication:** Test adaptive movement goals and optional reminders against standard guidance, with user control over frequency and participation.

### 3.2 Sleep guidance merits a separate, exploratory product initiative

| Recorded sleep duration | Share of sleep observations |
|---|---:|
| Below 6 hours | 24.39% |
| 6 to below 7 hours | 19.76% |
| 7 to below 9 hours | 46.34% |
| 9 hours and above | 9.51% |

Overall, 44.15% of recorded sleep observations were below seven hours. Sunday had the highest recorded mean sleep duration (7.55 hours), and Thursday the lowest (6.69 hours). These are descriptive differences between observed records; unequal weekday coverage or differences in which users recorded sleep could affect the comparison.

All displayed overall and within-user activity–sleep correlations had absolute coefficients of approximately 0.20 or less. The analysis therefore provides limited evidence of strong linear relationships between the selected activity and sleep measures. It does not rule out other relationships or causal effects.

**Business implication:** Test sleep summaries, voluntary tracking guidance and personalised routine-related content independently of movement interventions. The features should be educational rather than diagnostic.

### 3.3 Behavioural segmentation supports differentiated experiences

| Exploratory segment | User IDs | Share | Potential product or marketing approach |
|---|---:|---:|---|
| Low movement / high sedentary share | 10 | 28.57% | Gradual movement goals and optional breaks |
| Intermediate movement | 16 | 45.71% | Progressive challenges and habit-building guidance |
| High movement | 7 | 20.00% | Advanced activity trends and tailored challenges |
| Insufficient observations | 2 | 5.71% | Optional tracking guidance and onboarding support |

Shares are calculated across 35 distinct IDs and may not total exactly 100% because of rounding. The insufficient-observations group remains visible rather than being assigned an unsupported behavioural classification.

**Business implication:** Test segment-based messaging against generic messaging. Reassess segment membership with recent, sufficiently complete data and avoid treating the groups as fixed customer identities or clinical categories.

## 4. Strategic Recommendations and Measurement Plan

| Proposed priority | Initiative | Primary experiment KPI | Guardrail |
|---|---|---|---|
| 1 | Personalised Movement & Activity Guidance | Mean daily steps per eligible user | Notification opt-out rate |
| 2 | Sleep Awareness & Wellness Guidance | Weekly sleep-feature engagement | Sleep-reminder opt-out rate |
| 3 | Behaviour-Based Marketing & Personalisation | Promoted-feature adoption rate | Campaign opt-out rate |

Movement personalisation is proposed as the first priority because the activity dataset offers broader coverage than sleep and the observed movement patterns provide a direct starting point for a product experiment. This is a qualitative prioritisation, not a quantified ranking of commercial returns. Actual sequencing should also consider implementation effort, customer preferences and existing product capabilities.

### Proposed tests

- **Movement:** Compare personalised reminders and goals with standard guidance. Measure mean daily steps per eligible user, using consistent valid-day criteria; monitor recording completeness and opt-outs.
- **Sleep:** Compare personalised sleep-awareness content with standard wellness content. Measure the share of eligible users engaging with a sleep feature during a defined week; monitor recording completeness and reminder opt-outs.
- **Marketing:** Compare segment-based messaging with generic messaging. Measure the share of eligible targeted users adopting the promoted feature within a predefined window; monitor campaign opt-outs.

Randomise eligible customers at user level, establish current baselines, predefine experiment duration and minimum meaningful effects, and evaluate uncertainty before scaling. Use consistent eligibility and measurement windows across treatment and control groups. Current Bellabeat app events and customer data would be required to calculate these KPIs. No numerical improvement targets are proposed without current baselines.

## 5. Proposed Implementation Roadmap

| Stage | Illustrative timing | Decision or deliverable |
|---|---|---|
| Validation | Weeks 1–4 | Assess current customer data, consent, coverage and KPI baselines |
| Design | Weeks 5–8 | Define candidate features, segmentation logic and experiment protocols |
| Experimentation | Weeks 9–12 | Run controlled pilots, subject to sample-size requirements |
| Evaluation | Weeks 13–16 | Review primary outcomes, guardrails and customer feedback |
| Optimisation | Week 17 onwards | Refine, discontinue or expand initiatives based on evidence |

The timeline is illustrative rather than a confirmed delivery commitment. Experiment duration and scope should be determined by feasibility, statistical power and operational constraints.

## 6. Limitations and Future Evidence

- The historical dataset dates from 2016 and contains a small, non-representative sample with unknown participant demographics.
- Fitbit usage cannot be assumed to reflect the behaviour of current Bellabeat customers.
- Repeated observations from the same IDs are not independent people; users with more recorded days may contribute more heavily to observation-level summaries.
- Sleep coverage is limited to 24 IDs and a shorter period. Missing records do not demonstrate that users did not sleep or deliberately stopped tracking.
- Recorded sedentary time does not necessarily represent actual sitting time, and estimated energy expenditure may reflect wearable algorithms.
- Correlations are observational, and the behavioural segments require independent validation.
- The dataset contains no Bellabeat-specific app usage, campaign conversion, revenue or retention measures. Commercial impact cannot be estimated reliably.

Future work should prioritise consented, current customer data on feature adoption, notification response, onboarding, retention, tracking completeness and campaign performance. Data collection should be proportionate, voluntary where appropriate and compliant with applicable privacy requirements.

## 7. Conclusion

The case study demonstrates how wearable data can inform actionable product and marketing hypotheses while retaining appropriate methodological caution. Bellabeat should first validate the movement opportunity with current customer data, then test sleep-awareness features and behaviour-based personalisation through controlled experiments.

The goal is not to infer universal wellness rules from a historical Fitbit sample, but to build an evidence-led process for improving the relevance of customer experiences and evaluating their outcomes.

## Sources and Supporting Material

1. [Bellabeat – Wearable Data & Wellness Behaviour Analytics | Tableau Public][1]. The two dashboards present the aggregated analytical results used throughout this report.
2. [Fitbit Fitness Tracker Data | Kaggle][2]. Historical dataset used in the case study; evidence period specified above.
3. Project documentation: [Ask](../docs/01_ask.md), [Prepare](../docs/02_prepare.md), [Process](../docs/03_process.md), [Analyse](../docs/04_analyze.md), [Share](../docs/05_share.md) and [Act](../docs/06_act.md).

This is an independent educational and portfolio project, not an official Bellabeat business report. The recommendations and implementation roadmap are proposed actions, not observed outcomes or approved company plans.

[1]: https://public.tableau.com/app/profile/matteo.picchio2985/viz/Bellabeat-WearableDataWellnessBehaviourAnalytics/PhysicalActivityEnergyExpenditure
[2]: https://www.kaggle.com/datasets/arashnic/fitbit
