#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
VALIDATOR="${ROOT_DIR}/.github/scripts/validate-team-pr-body.sh"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "${TMP_DIR}"' EXIT

write_case() {
  local name="$1"
  shift

  cat > "${TMP_DIR}/${name}.md"
}

run_expect_pass() {
  local name="$1"

  if bash "${VALIDATOR}" "${TMP_DIR}/${name}.md" >/dev/null 2>&1; then
    echo "PASS ${name}"
  else
    echo "FAIL ${name} (expected pass)"
    bash "${VALIDATOR}" "${TMP_DIR}/${name}.md"
    exit 1
  fi
}

run_expect_fail() {
  local name="$1"

  if bash "${VALIDATOR}" "${TMP_DIR}/${name}.md" >/dev/null 2>&1; then
    echo "FAIL ${name} (expected fail)"
    exit 1
  fi

  echo "PASS ${name}"
}

write_case valid-regular <<'EOF'
## PR 유형

- [x] 일반 PR
- [ ] 대표 PAAR PR

## 담당 기능

- 주문 상태 전이 API 의 예외 분기와 테스트를 같이 정리했습니다.
- 주문 취소와 재시도 시나리오를 같은 트랜잭션 경계에서 확인했습니다.
- Redis 이벤트 발행은 후속 PR 로 분리하고, 현재 PR 은 DB 정합성 검증에 집중했습니다.

## 라이프사이클 단계

- [ ] 기획
- [x] 코딩
- [x] 테스트
- [ ] 리뷰
- [ ] 배포·운영

## 팀 내 역할

- 주문 상태 전이 코드 오너, 취소 시나리오 테스트 오너, 결제 팀 PR 과 계약 정합 확인 담당입니다.

## 검증

- `OrderFlowIntegrationTest` 6건 통과, 취소 후 재시도 시 상태 꼬임이 없는지 로컬 DB 에서 확인했습니다.
- Day 3 통합 로그에 취소/재시도 시나리오 재현 절차와 스크린샷 링크를 남겼습니다.

## 대표 PAAR

- 해당 없음. 대표 PAAR PR 아님.

## API 변경

- [x] API 변경 없음
- [ ] API 변경 — `API-CONTRACT.md` 동반 갱신함

## AI 보조 흔적

- [x] AI 보조 사용 안함
- [ ] AI 보조 사용 — 어떤 작업에 어떻게:

## 의존성 / 후속 PR

- 의존: 없음
- 후속: PR #42 에서 이벤트 발행과 알림 전송 추가 예정

## 체크리스트

- [x] 라이프사이클 단계 1개 이상 체크
- [x] 검증 근거 1개 이상 명시
- [x] API 변경 시 `API-CONTRACT.md` 갱신
- [x] 대표 PAAR PR 이 아니면 대표 PAAR 섹션 미검증 확인
EOF

write_case new-template-no-type-selected <<'EOF'
## PR 유형

- [ ] 일반 PR
- [ ] 대표 PAAR PR

## 담당 기능

- 주문 상태 전이 API의 예외 분기와 테스트를 함께 정리했습니다.
- 주문 취소와 재시도 시나리오를 같은 트랜잭션 경계에서 확인했습니다.
- 이벤트 발행은 후속 PR로 분리하고 현재 PR은 DB 정합성 검증에 집중했습니다.

## 라이프사이클 단계

- [ ] 기획
- [x] 코딩
- [x] 테스트
- [ ] 리뷰
- [ ] 배포·운영

## 팀 내 역할

- 주문 상태 전이 코드와 취소 시나리오 테스트를 담당했습니다.

## 검증

- 통합 테스트 6건과 취소 후 재시도 시 상태 전이를 로컬 DB에서 확인했습니다.

## AI 보조 흔적

- AI 보조 없이 작성했고 팀원 리뷰를 받았습니다.
EOF

write_case legacy-no-type <<'EOF'
## 담당 기능

- 기존 열린 PR 본문과 호환되는 legacy 케이스입니다.
- PR 유형 섹션은 없지만 라이프사이클 단계와 검증 근거는 충분히 채워져 있습니다.
- 팀은 이 PR 을 일반 PR 로 간주하고 후속부터 새 템플릿을 사용합니다.

## 라이프사이클 단계

- [ ] 기획
- [x] 코딩
- [x] 테스트
- [ ] 리뷰
- [ ] 배포·운영

## 팀 내 역할

- 학생 A 가 API 예외 처리와 통합 테스트를 맡았고, 학생 B 가 계약 변경 여부를 검토했습니다.

## 검증

- `LegacyOrderFlowTest` 5건 통과, 동일 주문 ID 재시도 시 상태 꼬임이 없는지 로컬에서 다시 확인했습니다.
- Day 2 통합 로그에 재현 방법과 수정 전후 스크린샷 링크를 남겼습니다.

## API 변경

- [x] API 변경 없음
- [ ] API 변경 — `API-CONTRACT.md` 동반 갱신함

## AI 보조 흔적

- [x] AI 보조 사용 안함
- [ ] AI 보조 사용 — 어떤 작업에 어떻게:

## 의존성 / 후속 PR

- 의존: 없음
- 후속: 새 템플릿으로 분리된 PR 에서 대표 PAAR 카드 연결 예정

## 체크리스트

- [x] 라이프사이클 단계 1개 이상 체크
- [x] 검증 근거 1개 이상 명시
- [x] legacy 본문은 일반 PR 로 허용
EOF

write_case valid-representative <<'EOF'
## PR 유형

- [ ] 일반 PR
- [x] 대표 PAAR PR

## 담당 기능

- 마지막 좌석 1개에 100명이 동시에 신청할 때 초과 예약이 나는 문제를 재현하고 수정했습니다.
- naive update 기준선과 conditional update 적용 후 결과를 같은 로컬 시드 데이터에서 비교했습니다.
- 대표 PAAR 카드 `PAAR-CARDS.md#학생-a--paar-a` 와 연결되는 학생 A 의 대표 PR 입니다.

## 라이프사이클 단계

- [ ] 기획
- [x] 코딩
- [x] 테스트
- [ ] 리뷰
- [ ] 배포·운영

## 팀 내 역할

- 학생 A 가 동시성 코드 오너이며, 팀원 B 와 함께 재현 로그를 검수했습니다.

## 검증

- `SeatReservationConcurrencyTest` 100 동시 요청 시나리오를 baseline 과 수정 버전 모두 같은 seed 데이터로 3회 실행했습니다.
- baseline 에서는 초과 예약 2건이 났고, 수정 후에는 성공 1건 + 잔여 좌석 음수 0건을 확인했습니다.

## 대표 PAAR

- PAAR card: `PAAR-CARDS.md#학생-a--paar-a`
- Problem: 마지막 좌석 1개에 동시에 신청이 몰리면 조회 후 증가 방식 때문에 초과 예약이 발생했습니다.
- Analyze option 1: 조회 후 애플리케이션 단에서 count 증가, 구현은 빠르지만 동시성 충돌을 막지 못합니다.
- Analyze option 2: DB 조건부 UPDATE 로 잔여 좌석이 1 이상일 때만 차감, 실패를 즉시 감지할 수 있습니다.
- Decision criteria: 초과 예약 0건, 재현 난이도, 구현 복잡도, 팀이 Week 10 면접에서 설명 가능한 수준인지로 결정했습니다.
- Action owner: 학생 A
- Action PR link: PR #51
- Action evidence link: `evidence/concurrency/seat-last-slot.md`
- Baseline evidence: `SeatReservationConcurrencyTest` naive 버전에서 100 요청 중 초과 예약 2건, 잔여 좌석 -1 로그를 남겼습니다.
- Result (same condition/invariant): 같은 100 동시 요청과 seed 데이터에서 성공 1건, 초과 예약 0건, 잔여 좌석 음수 0건으로 불변식을 지켰습니다.
- Limitation: 단일 DB 인스턴스 기준 결과라 다중 리전 지연까지는 검증하지 못했습니다.
- Next action: 운영 환경과 유사한 DB 연결 수에서 500 동시 요청으로 다시 측정합니다.

## API 변경

- [x] API 변경 없음
- [ ] API 변경 — `API-CONTRACT.md` 동반 갱신함

## AI 보조 흔적

- [ ] 본 PR 에서 AI 보조 사용 안함
- [x] AI 보조 사용 — 어떤 작업에 어떻게:
  - 동시성 테스트 초안 생성에 사용했고, 셀프 검증으로 조건부 UPDATE SQL 을 직접 다시 확인했습니다.

## 의존성 / 후속 PR

- 의존: PR #48 baseline 재현 로그
- 후속: PR #54 에서 알림 중복 방지 로직 추가

## 체크리스트

- [x] 라이프사이클 단계 1개 이상 체크
- [x] 검증 근거 1개 이상 명시
- [x] 대표 PAAR 카드와 연결
- [x] Result 를 활동량 대신 동일 조건 결과로 작성
EOF

write_case missing-second-option <<'EOF'
## PR 유형

- [ ] 일반 PR
- [x] 대표 PAAR PR

## 담당 기능

- 검색 캐시 stale 응답 문제를 대표 PAAR 로 정리했습니다.
- baseline 로그와 수정 후 결과를 같은 검색어/TTL 조건으로 비교하려고 했습니다.
- 학생 B 대표 PR 이라 PAAR 카드와 같이 연결했습니다.

## 라이프사이클 단계

- [ ] 기획
- [x] 코딩
- [x] 테스트
- [ ] 리뷰
- [ ] 배포·운영

## 팀 내 역할

- 학생 B 가 캐시 코드 오너이며, 검색 API 계약 정합까지 같이 관리했습니다.

## 검증

- stale 응답이 발생하는 검색어를 20회 반복 호출해 baseline 로그를 확보했습니다.

## 대표 PAAR

- PAAR card: `PAAR-CARDS.md#학생-b--paar-b`
- Problem: 캐시 TTL 이 길어 검색 결과가 수정 후에도 stale 하게 남았습니다.
- Analyze option 1: TTL 을 짧게 줄여 stale 시간을 줄이지만 DB 부하가 늘어납니다.
- Decision criteria: stale 응답 감소와 DB 조회 수 증가 폭을 기준으로 판단했습니다.
- Action owner: 학생 B
- Action PR link: PR #52
- Action evidence link: `evidence/cache/search-stale.md`
- Baseline evidence: 수정 전 동일 검색어 20회 호출에서 stale 응답 6건이 발생했습니다.
- Result (same condition/invariant): 같은 검색어와 TTL 조건에서 stale 응답 1건으로 줄었습니다.
- Limitation: 인기 검색어 편향 데이터셋은 아직 반영하지 못했습니다.
- Next action: 무효화 이벤트를 추가한 버전과 다시 비교합니다.

## API 변경

- [x] API 변경 없음
- [ ] API 변경 — `API-CONTRACT.md` 동반 갱신함

## AI 보조 흔적

- [x] AI 보조 사용 안함
- [ ] AI 보조 사용 — 어떤 작업에 어떻게:
EOF

write_case missing-baseline-result <<'EOF'
## PR 유형

- [ ] 일반 PR
- [x] 대표 PAAR PR

## 담당 기능

- 결제 멱등성 대표 PR 입니다.
- 중복 결제를 막는 조건부 갱신을 넣었습니다.
- 대표 카드와 연결해 면접용 근거를 남기려는 목적입니다.

## 라이프사이클 단계

- [ ] 기획
- [x] 코딩
- [x] 테스트
- [ ] 리뷰
- [ ] 배포·운영

## 팀 내 역할

- 학생 C 가 결제 코드 오너이며, 팀원 D 가 로그 증빙을 리뷰했습니다.

## 검증

- `PaymentIdempotencyTest` 를 추가했고, 로컬에서 50 동시 요청을 실행했습니다.

## 대표 PAAR

- PAAR card: `PAAR-CARDS.md#학생-c--paar-c`
- Problem: 같은 결제 키로 동시에 요청이 들어오면 승인 2건이 날 수 있었습니다.
- Analyze option 1: 애플리케이션 락으로 직렬화합니다.
- Analyze option 2: UNIQUE 키와 조건부 UPDATE 로 DB 에서 한 번만 승인되게 합니다.
- Decision criteria: 승인 중복 0건, 구현 복잡도, API 장애 시 복구 경로를 기준으로 판단했습니다.
- Action owner: 학생 C
- Action PR link: PR #53
- Action evidence link: `evidence/payment/idempotency.md`
- Limitation: 외부 PG 장애 재시도는 아직 분리하지 못했습니다.
- Next action: 승인 실패 후 보상 트랜잭션까지 묶어서 다시 검증합니다.

## API 변경

- [x] API 변경 없음
- [ ] API 변경 — `API-CONTRACT.md` 동반 갱신함

## AI 보조 흔적

- [x] 본 PR 에서 AI 보조 사용 안함
- [ ] AI 보조 사용 — 어떤 작업에 어떻게:
EOF

write_case activity-count-only-result <<'EOF'
## PR 유형

- [ ] 일반 PR
- [x] 대표 PAAR PR

## 담당 기능

- AI 문의 분류 감사 로직을 대표 PAAR 로 잡았습니다.
- 전수 대조 대신 샘플 감사만으로 충분한지 확인하려는 목적입니다.
- 학생 D 의 대표 PR 이며 PAAR 카드와 연결합니다.

## 라이프사이클 단계

- [x] 기획
- [x] 코딩
- [x] 테스트
- [ ] 리뷰
- [ ] 배포·운영

## 팀 내 역할

- 학생 D 가 분류 파이프라인 오너이고 학생 A 가 감사 표본 검토를 도왔습니다.

## 검증

- baseline 과 수정 후 모두 같은 50건 문의 세트로 감사 시나리오를 실행했습니다.

## 대표 PAAR

- PAAR card: `PAAR-CARDS.md#학생-d--paar-d`
- Problem: AI 분류가 자신 있게 틀려도 샘플 감사가 너무 작아 누락될 수 있었습니다.
- Analyze option 1: 5% 샘플 감사만 유지해 구현 복잡도를 낮춥니다.
- Analyze option 2: 50건 전수 대조를 먼저 만들고 샘플 감사 포착률을 비교합니다.
- Decision criteria: 오분류 누락 0건, 학생이 직접 설명 가능한 검증 흐름, 운영 비용으로 결정했습니다.
- Action owner: 학생 D
- Action PR link: PR #57
- Action evidence link: `evidence/ai-audit/classification-audit.md`
- Baseline evidence: 같은 50건 세트에서 샘플 감사만으로는 오분류 3건 중 2건을 놓쳤습니다.
- Result (same condition/invariant): CI 통과, PR 3개 머지, 테스트 12개 통과.
- Limitation: 실제 운영 문의 데이터의 편향은 아직 반영하지 못했습니다.
- Next action: 전수 대조 라벨셋을 200건까지 늘려 감사 포착률을 다시 계산합니다.

## API 변경

- [x] API 변경 없음
- [ ] API 변경 — `API-CONTRACT.md` 동반 갱신함

## AI 보조 흔적

- [x] 본 PR 에서 AI 보조 사용 안함
- [ ] AI 보조 사용 — 어떤 작업에 어떻게:
EOF

run_expect_pass valid-regular
run_expect_fail new-template-no-type-selected
run_expect_pass legacy-no-type
run_expect_pass valid-representative
run_expect_fail missing-second-option
run_expect_fail missing-baseline-result
run_expect_fail activity-count-only-result

echo "All PR body validator regression tests passed."
