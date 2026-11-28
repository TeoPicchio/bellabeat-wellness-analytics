# 06 – Act

## 1. Objective

The Act phase translates analytical findings into actionable business recommendations for Bellabeat, with a particular focus on the Bellabeat App.

The proposed strategies aim to support:

- Product development and personalisation.
- Customer engagement and retention.
- Behaviour-based marketing.
- Data-driven decision-making.
- Continuous improvement through experimentation.

The recommendations are exploratory and should be validated using current Bellabeat customer data before full-scale implementation.

## 2. Recommendation 1 – Personalised Movement & Activity Guidance

### Supporting Evidence

- 34.67% of eligible daily observations record fewer than 5,000 steps.
- Approximately 67.7% of eligible daily observations have a recorded sedentary share of at least 75%.
- Average recorded hourly steps show peaks at 12:00 and 19:00.
- Daily steps and active minutes show strong positive within-user correlations with estimated calorie expenditure (r = 0.80 and r = 0.78, respectively).

### Proposed Actions

- Introduce personalised daily movement goals based on individual activity patterns.
- Develop adaptive movement-break reminders.
- Test activity notifications around different times of the day.
- Introduce progressive activity challenges based on individual baselines.
- Provide weekly summaries highlighting personal progress.

### Implementation Strategy

Bellabeat could use historical activity patterns to establish individual movement baselines and progressively personalise recommendations.

Notification timing should be evaluated through controlled experiments rather than assuming that observed activity peaks represent optimal notification times.

Users should retain control over notification frequency, activity goals and participation in challenges.

### Success Metrics

| KPI | Definition |
|---|---|
| Average Daily Steps | Mean daily steps per eligible user |
| Activity Goal Completion Rate | Completed daily goals / eligible daily goals |
| Movement Reminder Response Rate | Reminders followed by qualifying movement / delivered reminders |
| Recorded Sedentary Share | Recorded sedentary minutes / total recorded activity minutes |
| Notification Opt-out Rate | Users disabling notifications / users receiving notifications |

### Expected Business Value

- Greater relevance of personalised recommendations.
- Increased perceived value of the Bellabeat App.
- Potential improvements in customer engagement.
- Support for sustainable movement habits.

These outcomes represent hypotheses rather than measured business impacts.

## 3. Recommendation 2 – Sleep Awareness & Wellness Guidance

### Supporting Evidence

- 44.15% of recorded sleep observations fall below seven hours.
- 46.34% of sleep observations fall between seven and fewer than nine hours.
- Sunday shows the highest average sleep duration at 7.55 hours.
- Thursday shows the lowest average sleep duration at 6.69 hours.
- Overall and within-user correlations between physical activity and sleep outcomes are weak.
- Sleep data are available for only 24 of the 35 distinct user IDs.

### Proposed Actions

- Introduce personalised sleep summaries.
- Provide educational content on sleep awareness and consistent routines.
- Allow users to establish individual bedtime and sleep-related goals.
- Develop weekly sleep consistency reports.
- Encourage voluntary and consistent sleep tracking.

### Implementation Strategy

Sleep-related recommendations should be based on individual recorded sleep patterns rather than general assumptions about physical activity and sleep.

The observed weekday differences may inform hypotheses about wellness routines, but additional data are required to validate their relevance to Bellabeat customers.

Sleep-related features should remain educational and non-diagnostic.

### Success Metrics

| KPI | Definition |
|---|---|
| Sleep Tracking Coverage | Days with valid sleep records / eligible observation days |
| Average Recorded Sleep Duration | Mean hours of recorded sleep |
| Sleep Feature Adoption Rate | Users adopting sleep features / eligible users |
| Weekly Sleep Feature Engagement | Weekly active sleep-feature users / eligible users |
| Sleep Reminder Opt-out Rate | Users disabling sleep reminders / users receiving them |

### Expected Business Value

- Increased awareness of personal sleep patterns.
- Improved relevance of wellness-related content.
- Potentially stronger engagement with sleep-tracking features.
- Broader perceived value of the Bellabeat wellness ecosystem.

## 4. Recommendation 3 – Behaviour-Based Marketing & Personalisation

### Supporting Evidence

The behavioural segmentation analysis identifies four groups:

| User Segment | Users | Share |
|---|---:|---:|
| Low movement / High sedentary share | 10 | 28.57% |
| Intermediate movement | 16 | 45.71% |
| High movement | 7 | 20.00% |
| Insufficient observations | 2 | 5.71% |

The distribution suggests that users exhibit different activity patterns and may benefit from differentiated wellness experiences.

### Proposed Actions

#### Low Movement / High Sedentary Share

- Accessible movement challenges.
- Gradual activity goals.
- Optional movement-break reminders.
- Supportive educational content.

#### Intermediate Movement

- Progressive activity challenges.
- Personalised weekly goals.
- Progress tracking.
- Habit-building programmes.

#### High Movement

- Advanced activity insights.
- Personalised performance-oriented challenges.
- Long-term activity trends.
- Recovery and wellness-related educational content.

#### Insufficient Observations

- Simplified onboarding.
- Educational guidance on device usage.
- Optional tracking reminders.
- Collection of additional observations before behavioural classification.

### Implementation Strategy

Bellabeat could develop a dynamic, behaviour-based personalisation framework using recent and sufficiently complete customer activity data.

User segments should be periodically reassessed to reflect behavioural changes.

Marketing campaigns and in-app recommendations should be evaluated against generic messaging through controlled experiments.

Segmentation should not be interpreted as a clinical classification or used to infer sensitive personal characteristics.

### Success Metrics

| KPI | Definition |
|---|---|
| Campaign Click-Through Rate | Campaign clicks / delivered impressions |
| Feature Adoption Rate | Users adopting a promoted feature / eligible targeted users |
| Challenge Participation Rate | Challenge participants / eligible invited users |
| 30-Day Retention Rate | Users active on day 30 / users in the initial cohort |
| Campaign Opt-out Rate | Users opting out / users receiving campaign communications |

### Expected Business Value

- More relevant marketing communications.
- Improved targeting of product features.
- Potential increases in customer engagement and retention.
- Reduced reliance on generic wellness messaging.

## 5. Implementation Roadmap

| Phase | Proposed Period | Activities |
|---|---|---|
| Phase 1 – Validation | Weeks 1–4 | Collect current Bellabeat customer data, assess data quality and establish KPI baselines |
| Phase 2 – Design | Weeks 5–8 | Define segmentation rules, design personalised features and prepare experiment protocols |
| Phase 3 – Experimentation | Weeks 9–12 | Launch controlled pilot programmes and A/B tests |
| Phase 4 – Evaluation | Weeks 13–16 | Assess KPI performance, customer feedback and unintended effects |
| Phase 5 – Optimisation | Week 17 onwards | Refine successful initiatives and gradually expand implementation |

The proposed timeline is illustrative and subject to resource availability, technical feasibility and experimental sample-size requirements.

## 6. Experimentation Framework

Before implementing the proposed strategies at scale, Bellabeat should evaluate their effectiveness through controlled experiments.

### Experimental Design

- Define a clear business hypothesis.
- Establish a primary success metric.
- Randomly allocate eligible users to control and treatment groups.
- Measure pre-experiment behavioural baselines.
- Determine an appropriate sample size and experiment duration.
- Monitor engagement, behavioural outcomes and guardrail metrics.
- Evaluate statistical uncertainty and practical significance.
- Scale, refine or discontinue initiatives based on the results.

### Proposed Experiments

| Experiment | Control Group | Treatment Group | Primary KPI |
|---|---|---|---|
| Personalised movement reminders | Standard reminders | Personalised reminders | Average Daily Steps |
| Personalised sleep guidance | Standard wellness content | Personalised sleep guidance | Weekly Sleep Feature Engagement |
| Behaviour-based marketing | Generic messaging | Segment-based messaging | Feature Adoption Rate |

Notification opt-outs, customer complaints, data quality and customer experience should be monitored as guardrails.

KPI targets should be established using current Bellabeat baselines rather than historical Fitbit data.

## 7. Data Collection and Future Analysis

To strengthen future business decisions, Bellabeat should consider collecting and analysing:

- Current customer activity and sleep data.
- App usage and feature adoption events.
- Notification delivery and response data.
- Customer onboarding events.
- Customer retention and churn indicators.
- Marketing campaign performance.
- Voluntarily provided customer feedback.
- Device usage and data completeness indicators.

All data collection should follow applicable privacy requirements, informed consent principles and data minimisation practices.

Additional analytical opportunities include:

- Customer cohort analysis.
- Retention and churn analysis.
- Behavioural segment migration.
- Longitudinal wellness behaviour analysis.
- Campaign effectiveness measurement.
- Personalisation performance evaluation.

## 8. Risks and Limitations

The proposed recommendations should be interpreted in light of the following limitations:

- The dataset was collected in 2016.
- The sample contains only 35 distinct user IDs.
- Participant demographics are unknown.
- Fitbit users may not represent Bellabeat customers.
- Sleep data coverage is limited.
- Recorded sedentary time does not necessarily represent actual sitting time.
- Estimated calorie expenditure may be influenced by wearable device algorithms.
- Observational correlations do not establish causation.
- Behavioural segments require further validation.
- The dataset does not contain Bellabeat app engagement, marketing conversion, revenue or retention data.

Consequently, no direct financial impact, return on investment or customer retention improvement can be estimated reliably from the available dataset.

## 9. Final Strategic Recommendation

Bellabeat should prioritise the development and controlled evaluation of personalised wellness experiences based on individual behavioural patterns.

Movement-related personalisation represents the proposed initial priority, followed by sleep-awareness features and behaviour-based marketing initiatives.

Rather than adopting a universal wellness strategy, Bellabeat could progressively develop a customer-centred approach supported by continuous data collection, experimentation and performance measurement.

The success of these initiatives should be assessed through measurable customer outcomes, responsible data practices and evidence-based decision-making.

## 10. Conclusion

The Act phase completes the six-stage data analytics framework by translating exploratory wearable data findings into practical product and marketing hypotheses.

The proposed recommendations demonstrate how data analytics can support strategic decision-making within the wearable technology and digital wellness industries, while recognising the limitations of historical observational data.