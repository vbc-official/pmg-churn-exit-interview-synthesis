#!/usr/bin/env python3
"""Python runner and input validator for pmg-churn-exit-interview-synthesis."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "265",
  "slug": "pmg-churn-exit-interview-synthesis",
  "title": "Synthesizing Churn Exit Surveys and Cancellation Reasons into Roadmap Fixes",
  "description": "Analyzes quantitative cancellation-flow surveys, voluntary churn cohorts, and qualitative exit interviews to isolate root churn drivers and prioritize high-ROI retention fixes.",
  "category": "Product Management & Agile",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Cancellation Survey & CRM Data",
      "detail": "Structured exit reasons, free-text comments, plan tier, tenure at cancel, and MRR/ARR per churned account."
    },
    {
      "field": "Usage Telemetry Before Churn",
      "detail": "Last active date, key feature adoption, and support ticket history in the 30 days prior to cancellation."
    },
    {
      "field": "Exit Interview Transcripts (Optional)",
      "detail": "Notes from post-cancel calls with churned champions or buyers."
    },
    {
      "field": "Retention Target",
      "detail": "Current gross/net logo or revenue churn rate and target reduction."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Clean and Normalize Churn Taxonomy",
      "actions": [
        "Map raw survey options and free-text 'Other' responses into a mutually exclusive taxonomy: Onboarding/Activation, Missing Feature, Reliability/Bugs, Price/Value, Switched to Competitor, No Longer Needed.",
        "Separate voluntary churn from involuntary failed-payment churn (which belongs to dunning/billing recovery)."
      ]
    },
    {
      "stepTitle": "Segment by Tenure and Revenue Impact",
      "actions": [
        "Cross-tabulate churn reasons by account tenure (<= 30 days, 31-90 days, 90+ days) and lost MRR.",
        "Identify whether early-tenure churn stems from over-promised marketing or stalled setup."
      ]
    },
    {
      "stepTitle": "Trace Pre-Churn Behavioral Signals",
      "actions": [
        "Compare product usage of churned accounts against retained cohorts to find leading drop-off indicators.",
        "Check if 'Too Expensive' actually means 'Low Utilization' (value perception problem rather than list price)."
      ]
    },
    {
      "stepTitle": "Run Root-Cause Synthesis and Opportunity Sizing",
      "actions": [
        "Rank top 3 controllable churn drivers by recoverable ARR and fix feasibility.",
        "Extract verbatim customer quotes that illustrate the exact breaking point for each top driver."
      ]
    },
    {
      "stepTitle": "Convert Findings into Retention Interventions",
      "actions": [
        "Propose targeted fixes: onboarding nudges for Day-30 churn, reliability sprints for bug churn, or pause-plan/downgrade saves for seasonal churn.",
        "Upgrade the cancellation flow with dynamic save offers only where ethical and value-aligned (never dark-pattern traps)."
      ]
    }
  ],
  "rules": [
    "Revenue-Weighted Prioritization: Rank churn drivers by `Lost MRR Attributable to Driver`, not raw count alone.",
    "Controllable Churn Filter: Exclude involuntary billing failures and business closures when evaluating product-market fit.",
    "Tenure Split Rule: Never mix Day-14 churn and Year-2 churn in the same root-cause bucket; their fixes are fundamentally different.",
    "Zero Dark Patterns: Cancellation flows must remain 1-click accessible and honest; use save offers (pause, lower tier) without hiding the cancel button."
  ],
  "pitfalls": [
    "Accepting 'Too expensive' at face value without checking whether the account ever activated core features.",
    "Letting 'Other' or 'No longer needed' exceed 25% of responses due to lazy survey design.",
    "Building one-off enterprise features requested by a single churning logo that was a bad ICP fit from day one.",
    "Ignoring involuntary churn (expired cards), which often accounts for 15% to 30% of SaaS churn."
  ],
  "checklist": [
    "Normalized churn taxonomy with voluntary vs. involuntary and controllable vs. uncontrollable splits.",
    "Tenure-by-MRR churn Pareto chart/table identifying top 3 recoverable revenue leaks.",
    "Pre-churn leading-indicator summary and verbatim customer evidence.",
    "Prioritized retention action plan with projected MRR recovery and improved exit-survey design."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
