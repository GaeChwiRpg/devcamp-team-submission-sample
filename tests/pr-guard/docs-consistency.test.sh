#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
PAAR_CARDS="${ROOT_DIR}/PAAR-CARDS.md"
PR_TEMPLATE="${ROOT_DIR}/.github/PULL_REQUEST_TEMPLATE.md"
README_FILE="${ROOT_DIR}/README.md"
INTERVIEW_FILE="${ROOT_DIR}/INTERVIEW-ANSWERS.md"
PRD_FILE="${ROOT_DIR}/PRD.md"
PR_SAMPLE="${ROOT_DIR}/examples/week9-team-project-pr.md"
CHECKLIST_SAMPLE="${ROOT_DIR}/examples/week9-team-project-evidence-checklist.md"

fail() {
  echo "FAIL $1" >&2
  exit 1
}

assert_contains() {
  local file="$1"
  local pattern="$2"
  local label="$3"

  rg -q --fixed-strings -- "$pattern" "$file" || fail "${label}: missing '${pattern}' in ${file}"
  echo "PASS ${label}"
}

assert_not_contains() {
  local file="$1"
  local pattern="$2"
  local label="$3"

  if rg -q --fixed-strings -- "$pattern" "$file"; then
    fail "${label}: found forbidden '${pattern}' in ${file}"
  fi

  echo "PASS ${label}"
}

assert_contains "$PAAR_CARDS" "<!-- PAAR:MEMBERS:START -->" "marker-start"
assert_contains "$PAAR_CARDS" "<!-- PAAR:MEMBERS:END -->" "marker-end"
assert_contains "$PAAR_CARDS" "- Baseline evidence path:" "paar-baseline-path"
assert_contains "$PAAR_CARDS" "- Baseline observed result:" "paar-baseline-result"
assert_contains "$PAAR_CARDS" "- Action code paths:" "paar-action-paths"
assert_contains "$PAAR_CARDS" "- Action PR/commit (optional):" "paar-action-optional"
assert_contains "$PAAR_CARDS" "- Result evidence path:" "paar-result-path"
assert_contains "$PAAR_CARDS" "- Result (same condition/invariant):" "paar-result"

assert_not_contains "$PR_TEMPLATE" "## PR 유형" "template-no-pr-type-section"
assert_not_contains "$PR_TEMPLATE" "대표 PAAR PR" "template-no-representative-pr"
assert_contains "$PR_TEMPLATE" "## PAAR 링크 (선택)" "template-optional-paar-section"
assert_contains "$PR_TEMPLATE" '- PAAR card: `PAAR-CARDS.md#학생-이름--paar-id`' "template-paar-link-example"

assert_not_contains "$README_FILE" "대표 PAAR PR" "readme-no-representative-pr"
assert_contains "$README_FILE" "선택적으로 남깁니다" "readme-optional-linkage"

assert_not_contains "$INTERVIEW_FILE" "대표 PAAR PR" "interview-no-representative-pr"
assert_contains "$INTERVIEW_FILE" "Problem → Analyze → Action → Result" "interview-canonical-paar"
assert_contains "$INTERVIEW_FILE" "관련 PR/commit은 있으면" "interview-optional-pr"
assert_not_contains "$INTERVIEW_FILE" "PAAR 5장" "interview-no-five-card-paar"

assert_contains "$PRD_FILE" "## 2. 학생별 PAAR 후보" "prd-member-paar"
assert_contains "$PRD_FILE" "실제 코드 경로" "prd-action-code-path"

assert_not_contains "$PR_SAMPLE" "## PR 유형" "sample-no-pr-type-section"
assert_contains "$PR_SAMPLE" "## PAAR 링크 (선택)" "sample-optional-paar-section"

assert_not_contains "$CHECKLIST_SAMPLE" "대표 PAAR PR" "checklist-no-representative-pr"
assert_contains "$CHECKLIST_SAMPLE" "## PAAR 카드와 연결한다면 추가" "checklist-optional-paar-guidance"

echo "All documentation consistency checks passed."
