#!/usr/bin/env bash
# ai-issue-report.sh — 배포·운영 레인 미션 골격
#
# 서버 에러 로그를 AI에 넘겨 ① 제목+원인 추정 ② 심각도 ③ 재현 curl 을 담은
# 이슈 초안을 만들고, 팀이 쓰는 이슈 트래커에 등록한다.
# 이슈 트래커는 팀 자유 — 아래는 GitHub Issue(gh CLI) 버전. Jira 를 쓰면
# 마지막 단계만 Jira MCP / REST API 호출로 바꾸면 된다.
#
# 사용:
#   ANTHROPIC_API_KEY=... ./scripts/ai-issue-report.sh app.log
#
# 등록된 이슈에는 반드시 사람이 검수 코멘트(확정 / 오탐)를 남긴다.
# 오탐이면 왜 오탐인지 한 줄 — 그게 AI-EVIDENCE.md 레인 5의 증거다.

set -euo pipefail

LOG_FILE="${1:?사용법: ai-issue-report.sh <에러로그파일>}"
MODEL="${ANTHROPIC_MODEL:-claude-sonnet-5}"

# 1) 에러 로그에서 최근 스택트레이스 구간을 자른다 (마지막 ERROR 부터 120줄).
#    TODO: 팀 로그 포맷에 맞게 조정 (예: logback 패턴, JSON 로그면 jq 사용)
ERROR_CHUNK=$(awk '/ERROR/{found=NR} END{if(!found) exit 1; print found}' "$LOG_FILE" \
  | xargs -I{} tail -n +{} "$LOG_FILE" | head -n 120)

if [ -z "$ERROR_CHUNK" ]; then
  echo "ERROR 로그가 없습니다. 정상."
  exit 0
fi

# 2) AI에 이슈 초안 작성을 시킨다. 형식을 강제해야 이슈가 그대로 등록 가능하다.
PROMPT=$(cat <<'EOF'
너는 백엔드 서비스의 운영 엔지니어다. 아래 에러 로그를 보고 이슈 초안을 한국어로 작성해라.
반드시 이 형식을 지켜라:

제목: [심각도] 한 줄 요약
심각도: CRITICAL / HIGH / MEDIUM / LOW 중 하나 + 판단 이유 한 줄
원인 추정: 스택트레이스에 근거해서 2~3줄. 로그에 없는 내용을 지어내지 마라.
재현 방법: 이 에러를 재현할 것으로 추정되는 curl 명령 1개 (엔드포인트/파라미터는 로그에서 유추)

--- 에러 로그 ---
EOF
)

BODY=$(jq -n \
  --arg model "$MODEL" \
  --arg prompt "$PROMPT
$ERROR_CHUNK" \
  '{model: $model, max_tokens: 1024, messages: [{role: "user", content: $prompt}]}')

DRAFT=$(curl -sS https://api.anthropic.com/v1/messages \
  -H "x-api-key: ${ANTHROPIC_API_KEY:?ANTHROPIC_API_KEY 가 필요합니다}" \
  -H "anthropic-version: 2023-06-01" \
  -H "content-type: application/json" \
  -d "$BODY" | jq -r '.content[0].text')

# 3) 이슈 등록 (GitHub Issue 버전 — Jira 팀은 여기만 교체)
TITLE=$(echo "$DRAFT" | sed -n 's/^제목: //p' | head -n 1)
echo "$DRAFT" | gh issue create \
  --title "${TITLE:-[AI] 운영 에러 자동 보고}" \
  --body-file - \
  --label "ai-reported"

echo "이슈 등록 완료. 사람 검수 코멘트(확정/오탐)를 잊지 마세요."
