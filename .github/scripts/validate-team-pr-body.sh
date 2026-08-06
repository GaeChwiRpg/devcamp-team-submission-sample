#!/usr/bin/env bash

set -euo pipefail

error() {
  echo "::error::$1" >&2
  exit 1
}

trim_len() {
  printf '%s' "$1" | tr -d '[:space:]' | wc -c | tr -d ' '
}

count_stage_checks() {
  local section="$1"
  local count=0
  local line

  while IFS= read -r line; do
    case "$line" in
      "- [x] 기획"|"- [X] 기획"|"- [x] 코딩"|"- [X] 코딩"|"- [x] 테스트"|"- [X] 테스트"|"- [x] 리뷰"|"- [X] 리뷰"|"- [x] 배포·운영"|"- [X] 배포·운영"|"- [x] 배포"|"- [X] 배포")
        count=$((count + 1))
        ;;
    esac
  done <<EOF
$section
EOF

  printf '%s' "$count"
}

load_body() {
  if [ "$#" -gt 0 ]; then
    cat "$1"
    return
  fi

  printf '%s' "${PR_BODY:-}"
}

extract_section() {
  local header="$1"

  awk -v header="## ${header}" '
    $0 == header { in_section = 1; next }
    /^## / && in_section { exit }
    in_section { print }
  ' <<< "$BODY"
}

BODY="$(load_body "$@")"

if [ -z "$BODY" ]; then
  error "PR 본문이 비어있습니다. 템플릿을 채워주세요."
fi

stages="$(count_stage_checks "$BODY")"
if [ "$stages" -lt 1 ]; then
  error "라이프사이클 단계를 1개 이상 체크해주세요 (기획 / 코딩 / 테스트 / 리뷰 / 배포·운영)."
fi

verification="$(extract_section "검증" | awk '!/^[[:space:]]*$/ && !/^- \[[ xX]\]/ { print }')"
verification_len=$(trim_len "$verification")
if [ "$verification_len" -lt 10 ]; then
  error "'검증' 섹션을 채워주세요. 어떤 테스트 / 시나리오 / 측정으로 확인했는지 1줄 이상."
fi

body_text="$(printf '%s\n' "$BODY" | awk '!/^[[:space:]]*-?[[:space:]]*\[[ xX]\]/ && !/^[[:space:]]*#/ && !/^<!--/ { print }')"
body_len=$(trim_len "$body_text")
if [ "$body_len" -lt 200 ]; then
  error "PR 본문 본글이 너무 짧습니다 (${body_len}자). 담당 기능 / 검증 / AI 보조 흔적을 200자 이상 작성해주세요."
fi

echo "✅ PR body validation passed (stages=${stages}, verification_len=${verification_len}, body_len=${body_len})"
