---
name: pmg-churn-exit-interview-synthesis
description: >-
  Use when: Monthly or quarterly churn is rising and leadership needs clarity on product gaps vs. pricing vs. bad-fit acquisition. Analyzes quantitative cancellation-flow surveys, voluntary churn cohorts, and qualitative exit interviews to isolate root churn drivers and prioritize high-ROI retention fixes. Produces: Normalized churn taxonomy with voluntary vs. involuntary and controllable vs. uncontrollable splits. | Kích hoạt khi cần: Tổng hợp khảo sát rời bỏ và lý do hủy gói thành cải tiến lộ trình sản phẩm - Phân tích dữ liệu khảo sát khi hủy gói, nhóm khách hàng rời bỏ tự nguyện và phỏng vấn thoát để cô lập nguyên nhân gốc rễ gây churn và ưu tiên các giải pháp giữ chân có ROI cao..
---

# Synthesizing Churn Exit Surveys and Cancellation Reasons into Roadmap Fixes (Tổng hợp khảo sát rời bỏ và lý do hủy gói thành cải tiến lộ trình sản phẩm)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Product Management & Agile | **Repository:** `vbc-official/pmg-churn-exit-interview-synthesis`
> **VI Summary:** Phân tích dữ liệu khảo sát khi hủy gói, nhóm khách hàng rời bỏ tự nguyện và phỏng vấn thoát để cô lập nguyên nhân gốc rễ gây churn và ưu tiên các giải pháp giữ chân có ROI cao.

## 1. When to Use / Khi nào kích hoạt
- Monthly or quarterly churn is rising and leadership needs clarity on product gaps vs. pricing vs. bad-fit acquisition.
- Redesigning a vague self-serve cancellation survey ('Other' is 50% of responses) into high-signal taxonomy.
- Converting raw CS offboarding notes and support tickets into prioritized retention roadmap bets.
- Separating controllable product churn from uncontrollable external churn (company shut down, M&A).

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Distinguish controllable churn (missing capability, bugs, poor onboarding, price/value mismatch) from uncontrollable churn.
- Weight churn reasons by lost MRR/ARR and cohort tenure, not just raw logo count.
- Early churn (Day 0-30) is almost always an onboarding or expectation mismatch; late churn (Month 6+) is value decay or competitive displacement.
- Pair cancellation surveys with 15-minute non-defensive exit interviews for high-MRR accounts.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Cancellation Survey & CRM Data** | Structured exit reasons, free-text comments, plan tier, tenure at cancel, and MRR/ARR per churned account. |
| **Usage Telemetry Before Churn** | Last active date, key feature adoption, and support ticket history in the 30 days prior to cancellation. |
| **Exit Interview Transcripts (Optional)** | Notes from post-cancel calls with churned champions or buyers. |
| **Retention Target** | Current gross/net logo or revenue churn rate and target reduction. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
### Step 1: Clean and Normalize Churn Taxonomy
  - Map raw survey options and free-text 'Other' responses into a mutually exclusive taxonomy: Onboarding/Activation, Missing Feature, Reliability/Bugs, Price/Value, Switched to Competitor, No Longer Needed.
  - Separate voluntary churn from involuntary failed-payment churn (which belongs to dunning/billing recovery).

### Step 2: Segment by Tenure and Revenue Impact
  - Cross-tabulate churn reasons by account tenure (<= 30 days, 31-90 days, 90+ days) and lost MRR.
  - Identify whether early-tenure churn stems from over-promised marketing or stalled setup.

### Step 3: Trace Pre-Churn Behavioral Signals
  - Compare product usage of churned accounts against retained cohorts to find leading drop-off indicators.
  - Check if 'Too Expensive' actually means 'Low Utilization' (value perception problem rather than list price).

### Step 4: Run Root-Cause Synthesis and Opportunity Sizing
  - Rank top 3 controllable churn drivers by recoverable ARR and fix feasibility.
  - Extract verbatim customer quotes that illustrate the exact breaking point for each top driver.

### Step 5: Convert Findings into Retention Interventions
  - Propose targeted fixes: onboarding nudges for Day-30 churn, reliability sprints for bug churn, or pause-plan/downgrade saves for seasonal churn.
  - Upgrade the cancellation flow with dynamic save offers only where ethical and value-aligned (never dark-pattern traps).

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Revenue-Weighted Prioritization: Rank churn drivers by `Lost MRR Attributable to Driver`, not raw count alone.
- Controllable Churn Filter: Exclude involuntary billing failures and business closures when evaluating product-market fit.
- Tenure Split Rule: Never mix Day-14 churn and Year-2 churn in the same root-cause bucket; their fixes are fundamentally different.
- Zero Dark Patterns: Cancellation flows must remain 1-click accessible and honest; use save offers (pause, lower tier) without hiding the cancel button.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Accepting 'Too expensive' at face value without checking whether the account ever activated core features.
- [!] Letting 'Other' or 'No longer needed' exceed 25% of responses due to lazy survey design.
- [!] Building one-off enterprise features requested by a single churning logo that was a bad ICP fit from day one.
- [!] Ignoring involuntary churn (expired cards), which often accounts for 15% to 30% of SaaS churn.

### Verification Checklist
- [ ] Normalized churn taxonomy with voluntary vs. involuntary and controllable vs. uncontrollable splits.
- [ ] Tenure-by-MRR churn Pareto chart/table identifying top 3 recoverable revenue leaks.
- [ ] Pre-churn leading-indicator summary and verbatim customer evidence.
- [ ] Prioritized retention action plan with projected MRR recovery and improved exit-survey design.
