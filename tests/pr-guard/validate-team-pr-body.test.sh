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

write_case valid-core <<'EOF'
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

## PAAR 링크 (선택)

- 해당 없음. 이번 PR 은 공통 정합성 보강이 목적이라 특정 카드에 묶지 않았습니다.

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
EOF

write_case valid-with-optional-paar <<'EOF'
## 담당 기능

- 마지막 좌석 1개에 100명이 동시에 신청할 때 초과 예약이 나는 문제를 재현하고 수정했습니다.
- naive update 기준선과 conditional update 적용 후 결과를 같은 로컬 seed 데이터에서 비교했습니다.
- 이 PR 이 학생 A 카드의 baseline/action/result 증거를 직접 만들었기 때문에 PAAR 링크를 같이 남깁니다.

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

## PAAR 링크 (선택)

- PAAR card: `PAAR-CARDS.md#학생-a--paar-a`
- Problem: 마지막 좌석 1개에 동시에 신청이 몰리면 조회 후 증가 방식 때문에 초과 예약이 발생했습니다.
- Analyze option 1: 조회 후 애플리케이션 단에서 count 증가, 구현은 빠르지만 동시성 충돌을 막지 못합니다.
- Analyze option 2: DB 조건부 UPDATE 로 잔여 좌석이 1 이상일 때만 차감, 실패를 즉시 감지할 수 있습니다.
- Decision criteria: 초과 예약 0건, 재현 난이도, 구현 복잡도, 팀이 Week 10 면접에서 설명 가능한 수준인지로 결정했습니다.
- Baseline evidence path: `evidence/concurrency/seat-last-slot-baseline.md`
- Baseline observed result: `SeatReservationConcurrencyTest` naive 버전에서 100 요청 중 초과 예약 2건, 잔여 좌석 -1 로그를 남겼습니다.
- Action code paths: `src/main/java/.../SeatService.java`, `src/test/java/.../SeatReservationConcurrencyTest.java`, `.github/workflows/ci.yml`
- Action PR/commit (optional): PR #51
- Result evidence path: `evidence/concurrency/seat-last-slot.md`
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
EOF

write_case legacy-pr-type-still-pass <<'EOF'
## PR 유형

- [ ] 일반 PR
- [x] 대표 PAAR PR

## 담당 기능

- 기존 열린 PR 본문과 호환되는 legacy 케이스입니다.
- PR 유형 섹션은 남아 있지만 지금 guard 는 핵심 본문 요건만 보고 통과시킵니다.
- 팀은 후속 PR 부터 새 템플릿을 사용하고, 이 본문은 수정 없이도 검증을 통과해야 합니다.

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

## 대표 PAAR

- PAAR card: `PAAR-CARDS.md#학생-a--paar-a`
- Problem: 예전 템플릿 본문도 새 guard 에서 막지 말아야 합니다.

## API 변경

- [x] API 변경 없음
- [ ] API 변경 — `API-CONTRACT.md` 동반 갱신함

## AI 보조 흔적

- [x] AI 보조 사용 안함
- [ ] AI 보조 사용 — 어떤 작업에 어떻게:

## 의존성 / 후속 PR

- 의존: 없음
- 후속: 새 템플릿으로 정리된 PR 에서 PAAR 카드 링크 형식만 맞춥니다.
EOF

write_case partial-optional-paar-still-pass <<'EOF'
## 담당 기능

- 검색 캐시 stale 응답 문제를 정리하면서 기본 PR 본문 요건과 선택 PAAR 링크가 함께 있는지 확인합니다.
- baseline 로그와 수정 후 결과를 같은 검색어/TTL 조건으로 비교하려고 했지만, 이 PR 에서는 카드 요약까지만 남겼습니다.
- guard 가 선택 섹션의 미완성 상태를 차단하지 않는지 검증하는 회귀 케이스입니다.

## 라이프사이클 단계

- [ ] 기획
- [x] 코딩
- [x] 테스트
- [ ] 리뷰
- [ ] 배포·운영

## 팀 내 역할

- 학생 B 가 캐시 코드 오너이며, 검색 API 계약 정합까지 같이 관리했습니다.

## 검증

- stale 응답이 발생하는 검색어를 20회 반복 호출해 baseline 로그를 확보했고, TTL 단축 후 동일 호출을 다시 기록했습니다.

## PAAR 링크 (선택)

- PAAR card: `PAAR-CARDS.md#학생-b--paar-b`
- Problem: 캐시 TTL 이 길어 검색 결과가 수정 후에도 stale 하게 남았습니다.
- Analyze option 1: TTL 을 짧게 줄여 stale 시간을 줄이지만 DB 부하가 늘어납니다.

## API 변경

- [x] API 변경 없음
- [ ] API 변경 — `API-CONTRACT.md` 동반 갱신함

## AI 보조 흔적

- [x] AI 보조 사용 안함
- [ ] AI 보조 사용 — 어떤 작업에 어떻게:
EOF

write_case missing-stage <<'EOF'
## 담당 기능

- 주문 API 재시도 처리와 테스트를 같이 정리했습니다.
- 검증 로그와 후속 PR 관계도 함께 적었습니다.
- 설명 분량은 충분하지만 라이프사이클 단계 체크를 일부러 비워둔 실패 케이스입니다.

## 라이프사이클 단계

- [ ] 기획
- [ ] 코딩
- [ ] 테스트
- [ ] 리뷰
- [ ] 배포·운영

## 팀 내 역할

- 주문 상태 전이 코드와 통합 테스트를 담당했습니다.

## 검증

- 통합 테스트 6건과 취소 후 재시도 시 상태 전이를 로컬 DB에서 확인했습니다.

## AI 보조 흔적

- AI 보조 없이 작성했고 팀원 리뷰를 받았습니다.
EOF

write_case missing-verification <<'EOF'
## 담당 기능

- 주문 API 재시도 처리와 테스트를 같이 정리했습니다.
- 검증 로그와 후속 PR 관계도 함께 적었습니다.
- 설명 분량은 충분하지만 검증 섹션 내용을 비워둔 실패 케이스입니다.

## 라이프사이클 단계

- [ ] 기획
- [x] 코딩
- [x] 테스트
- [ ] 리뷰
- [ ] 배포·운영

## 팀 내 역할

- 주문 상태 전이 코드와 통합 테스트를 담당했습니다.

## 검증

## AI 보조 흔적

- AI 보조 없이 작성했고 팀원 리뷰를 받았습니다.
EOF

write_case short-body <<'EOF'
## 담당 기능

- 짧은 본문입니다.

## 라이프사이클 단계

- [x] 코딩

## 팀 내 역할

- 나

## 검증

- 테스트 통과
EOF

run_expect_pass valid-core
run_expect_pass valid-with-optional-paar
run_expect_pass legacy-pr-type-still-pass
run_expect_pass partial-optional-paar-still-pass
run_expect_fail missing-stage
run_expect_fail missing-verification
run_expect_fail short-body

echo "All PR body validator regression tests passed."
