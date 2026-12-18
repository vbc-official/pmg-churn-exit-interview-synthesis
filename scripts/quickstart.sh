#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="265"
SKILL_SLUG="pmg-churn-exit-interview-synthesis"
REPO_URL="https://github.com/vbc-official/pmg-churn-exit-interview-synthesis.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Cancellation Survey & CRM Data" "Structured exit reasons, free-text comments, plan tier, tenure at cancel, and MRR/ARR per churned account."
  printf '  - %s: %s\n' "Usage Telemetry Before Churn" "Last active date, key feature adoption, and support ticket history in the 30 days prior to cancellation."
  printf '  - %s: %s\n' "Exit Interview Transcripts (Optional)" "Notes from post-cancel calls with churned champions or buyers."
  printf '  - %s: %s\n' "Retention Target" "Current gross/net logo or revenue churn rate and target reduction."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Normalized churn taxonomy with voluntary vs. involuntary and controllable vs. uncontrollable splits."
  printf '%s\n' "2. [ ] Tenure-by-MRR churn Pareto chart/table identifying top 3 recoverable revenue leaks."
  printf '%s\n' "3. [ ] Pre-churn leading-indicator summary and verbatim customer evidence."
  printf '%s\n' "4. [ ] Prioritized retention action plan with projected MRR recovery and improved exit-survey design."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
