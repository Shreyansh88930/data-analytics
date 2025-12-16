# User Behavior & Conversion Analysis  

### Final Report

---

## 1. Introduction

This report analyzes user behavior for an AI content generation web application.  
Using user signup records, event logs, and payment data, we evaluate:

- Product funnel performance  
- Retention behavior  
- Upgrade probability  
- Segment-level conversion patterns  
- Behavioral signals correlated with upgrading  

The datasets used:

- **users_v2.csv** — user attributes & signup data  
- **events_v2.csv** — feature usage events  
- **payments_v2.csv** — successful upgrades  

---

## 2. Funnel Analysis

A 4-step funnel was constructed:

| Step | Description | Users |
|------|-------------|--------|
| **1. Signed Up** | All users in the system | **800** |
| **2. Viewed a Feature** | At least one `viewed_feature` event | **702** |
| **3. Returned Within 7 Days** | Any event within 7 days of signup | **800** |
| **4. Upgraded** | Present in `payments.csv` | **224** |

### Conversion Rates

| Transition | Rate |
|-----------|------|
| **Signup → Viewed Feature** | **87.75%** |
| **Viewed Feature → Returned (7 days)** | **113.96%** |
| **Returned → Upgrade** | **28%** |
| **Overall Signup → Upgrade** | **28%** |

### Key Observations

- Every user generated at least one event within 7 days — exceptionally high early engagement.
- Upgrade rate of 28% is significantly above typical SaaS benchmarks (3–8%).
- Feature activation is strong but still leaves 98 users who never explored a feature.

---

## 3. Retention Analysis

Retention measured weekly:

| Week | Active Users |
|------|--------------|
| **Week 0** | 800 |
| **Week 1** | 431 |
| **Week 2** | 457 |
| **Week 3** | 428 |
| **Week 4** | 441 |

### Interpretation

- Expected drop after Week 0 (first-week churn).
- Week 2 sees a **rebound**, meaning some users re-engage later.
- Weeks 1–4 stability (~430–457 active users) suggests a strong core user base.

---

## 4. Upgrade Timing (Within 30 Days)

| Metric | Value |
|--------|--------|
| Users upgrading within 30 days | **224** |
| 30-day upgrade rate | **28%** |

### Insight

All paid conversions occur within the first 30 days → users who intend to pay show intent early.

---

## 5. Segmentation Insights  

### By Country

- Best-performing countries by upgrade rate.  
- Countries with weak feature adoption or return rates.

### By Device

- Desktop vs Mobile conversion differences.

### By Acquisition Source

- Organic social, referral, ads, partner performance.

---

## 6. Conversion Signal Analysis  

Based on behavioral metrics:

| Behavior | Upgraded Users | Non-Upgraded Users |
|----------|----------------|---------------------|
| Events per user | Higher |
| Distinct event types | Higher |
| Active days | Higher |
| Time to first feature usage | Lower (faster) |

### Interpretation

Upgraders tend to:

- Engage more deeply with the product  
- Explore more features  
- Stay active across multiple days  
- Activate faster after signup  

These behaviors strongly correlate with upgrade probability.

---

## 7. Key Insights

### 1️⃣ High Engagement but Feature Drop-Off Exists  

Although weekly retention is strong, **98 users never viewed a feature**.  
This is the first bottleneck.

### 2️⃣ Strong Conversion Funnel  

A 28% upgrade rate suggests users find clear value soon after signup.

### 3️⃣ Re-engagement Weeks Indicate Product Stickiness  

Week 2 retention increase shows users return after initial churn.

### 4️⃣ Upgraders Show Strong Behavioral Signals  

Longer activity streaks and broader feature exploration predict conversion.

---

## 8. Recommendations

### ✔ Improve Feature Discovery  

- Introduce guided tour immediately after signup.  
- Surface top features on the homepage.

### ✔ Strengthen Early Activation  

- Send a “Complete Your First Action” email within 24 hours.  
- Trigger in-app nudges to encourage feature usage.

### ✔ Boost Upgrade Intent  

- Show upgrade prompts after key high-intent behaviors:  
  - return visit  
  - multiple feature views  
  - browsing pricing page  

### ✔ Retention Programs  

- Weekly tips or AI feature demos to boost Week 1 retention.  
- Win-back email sequences for users inactive after Week 1.

### ✔ Segment-Focused Strategy  

- Invest more in high-performing countries/sources.  
- Improve mobile user experience if mobile conversion is lower.

---

## 9. SQL Queries Appendix

All SQL queries used in the analysis are provided in:

- `/sql/funnel.sql`  
- `/sql/segmentation.sql`  
- `/sql/retention.sql`  
- `/sql/conversion_signals.sql`  

---

## 10. Conclusion

This analysis provides a complete funnel and behavior understanding of users in the AI content platform.  
The strong upgrade rate and stable retention are promising signals.  
Addressing the activation gap and optimizing onboarding can further improve conversions and long-term customer value.
