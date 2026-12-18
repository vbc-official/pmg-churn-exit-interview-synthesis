import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
