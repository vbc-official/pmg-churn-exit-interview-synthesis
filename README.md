# Synthesizing Churn Exit Surveys and Cancellation Reasons into Roadmap Fixes (Tổng hợp khảo sát rời bỏ và lý do hủy gói thành cải tiến lộ trình sản phẩm)

> **Category / Danh mục:** Product Management & Agile | **Repository:** `vbc-official/pmg-churn-exit-interview-synthesis` | **License:** MIT

- **EN:** Analyzes quantitative cancellation-flow surveys, voluntary churn cohorts, and qualitative exit interviews to isolate root churn drivers and prioritize high-ROI retention fixes.
- **VI:** **Tổng hợp khảo sát rời bỏ và lý do hủy gói thành cải tiến lộ trình sản phẩm** - Phân tích dữ liệu khảo sát khi hủy gói, nhóm khách hàng rời bỏ tự nguyện và phỏng vấn thoát để cô lập nguyên nhân gốc rễ gây churn và ưu tiên các giải pháp giữ chân có ROI cao.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Synthesizing Churn Exit Surveys and Cancellation Reasons into Roadmap Fixes** (**Tổng hợp khảo sát rời bỏ và lý do hủy gói thành cải tiến lộ trình sản phẩm**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Monthly or quarterly churn is rising and leadership needs clarity on product gaps vs. pricing vs. bad-fit acquisition.
- Redesigning a vague self-serve cancellation survey ('Other' is 50% of responses) into high-signal taxonomy.
- Converting raw CS offboarding notes and support tickets into prioritized retention roadmap bets.
- Separating controllable product churn from uncontrollable external churn (company shut down, M&A).

**Sample Prompts (EN / VI):**
- *"Use `pmg-churn-exit-interview-synthesis` to execute Synthesizing Churn Exit Surveys and Cancellation Reasons into Roadmap Fixes for my current project."*
- *"Áp dụng skill `pmg-churn-exit-interview-synthesis` (Tổng hợp khảo sát rời bỏ và lý do hủy gói thành cải tiến lộ trình sản phẩm) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Synthesizing Churn Exit Surveys and Cancellation Reasons into Roadmap Fixes."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Distinguish controllable churn (missing capability, bugs, poor onboarding, price/value mismatch) from uncontrollable churn.
- Weight churn reasons by lost MRR/ARR and cohort tenure, not just raw logo count.
- Early churn (Day 0-30) is almost always an onboarding or expectation mismatch; late churn (Month 6+) is value decay or competitive displacement.
- Pair cancellation surveys with 15-minute non-defensive exit interviews for high-MRR accounts.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Cancellation Survey & CRM Data** | Structured exit reasons, free-text comments, plan tier, tenure at cancel, and MRR/ARR per churned account. |
| **Usage Telemetry Before Churn** | Last active date, key feature adoption, and support ticket history in the 30 days prior to cancellation. |
| **Exit Interview Transcripts (Optional)** | Notes from post-cancel calls with churned champions or buyers. |
| **Retention Target** | Current gross/net logo or revenue churn rate and target reduction. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Cancellation Survey & CRM Data": "<Structured exit reasons, free-text comments, pla>",
  "Usage Telemetry Before Churn": "<Last active date, key feature adoption, and supp>",
  "Exit Interview Transcripts (Optional)": "<Notes from post-cancel calls with churned champi>",
  "Retention Target": "<Current gross/net logo or revenue churn rate and>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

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

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Revenue-Weighted Prioritization: Rank churn drivers by `Lost MRR Attributable to Driver`, not raw count alone.
- Controllable Churn Filter: Exclude involuntary billing failures and business closures when evaluating product-market fit.
- Tenure Split Rule: Never mix Day-14 churn and Year-2 churn in the same root-cause bucket; their fixes are fundamentally different.
- Zero Dark Patterns: Cancellation flows must remain 1-click accessible and honest; use save offers (pause, lower tier) without hiding the cancel button.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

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

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pmg-churn-exit-interview-synthesis.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pmg-churn-exit-interview-synthesis` (Windows) or `~/.gemini/config/plugins/pmg-churn-exit-interview-synthesis` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pmg-churn-exit-interview-synthesis/` into `.agents/skills/pmg-churn-exit-interview-synthesis` or `.claude/skills/pmg-churn-exit-interview-synthesis`.

### Repository Layout / Cấu trúc tệp
```text
pmg-churn-exit-interview-synthesis/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pmg-churn-exit-interview-synthesis/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
