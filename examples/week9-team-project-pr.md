# Week 9 Team Project — PAAR-linked PR sample

> 팀 레포 [`.github/PULL_REQUEST_TEMPLATE.md`](../.github/PULL_REQUEST_TEMPLATE.md) 형식 그대로, 채워진 sample.
> 학생이 본인 팀 PR 작성 시 이 sample 의 톤 / 깊이를 참고. 아래 예시는 일반 PR 본문에 PAAR 링크를 선택적으로 덧붙인 경우다.

---

## 담당 기능

- 재고 조회/차감 API 계약을 팀 기준으로 정리했습니다.
- 담당 영역 코드 1건 + Playwright E2E 시나리오 1건을 같이 추가했습니다.
- `@Lock(PESSIMISTIC_WRITE)` 적용 + 동시 50 요청 시나리오를 같은 seed 데이터로 검증했습니다.

## 라이프사이클 단계

- [x] 코딩
- [x] 테스트
- [ ] 기획
- [ ] 리뷰
- [ ] 배포·운영

## 팀 내 역할

- 내 역할: 코드 오너 — 재고 동시성 + Playwright E2E
- 다른 단계 책임자와 연동: 코딩 단계는 팀 전원 공동, 테스트 단계는 본인 책임 — `week9-team-role-split.md` 참고

## 검증

- Contract test: `src/test/java/.../InventoryContractTest.java` 4건 통과
- E2E test: `tests/e2e/inventory-decrease.spec.ts` naive 버전과 수정 버전을 같은 50 동시 요청으로 각각 3회 실행
- 담당 기능 데모 로그: `INTEGRATION-LOG.md` Day 3 항목

## PAAR 링크 (선택)

- PAAR card: `PAAR-CARDS.md#학생-c--paar-c`
- Problem: 마지막 재고 1개에서 조회 후 차감 방식으로는 50 동시 요청 중 초과 차감이 발생했습니다.
- Analyze option 1: 애플리케이션 레벨 `synchronized` 로 직렬화, 단일 인스턴스에서는 단순하지만 멀티 인스턴스에서 깨집니다.
- Analyze option 2: DB `PESSIMISTIC_WRITE` 락으로 같은 재고 row 를 직렬화, 구현 복잡도는 늘지만 여러 인스턴스에서도 일관성을 유지합니다.
- Decision criteria: 음수 재고 0건, 구현 설명 가능성, 현재 팀의 멀티 인스턴스 대응 필요성, 후속 확장성을 기준으로 결정했습니다.
- Baseline evidence path: `evidence/concurrency/inventory-last-slot-baseline.md`
- Baseline observed result: naive decrease 로 같은 50 동시 요청을 3회 실행했을 때 1회에서 음수 재고 -1, 초과 차감 2건이 발생했습니다.
- Action code paths: `src/main/java/.../InventoryService.java`, `src/test/java/.../InventoryContractTest.java`, `tests/e2e/inventory-decrease.spec.ts`, `.github/workflows/ci.yml`
- Action PR/commit (optional): PR #12
- Result evidence path: `evidence/concurrency/inventory-last-slot-after-lock.md`
- Result (same condition/invariant): 같은 50 동시 요청과 동일 seed 데이터에서 음수 재고 0건, 초과 차감 0건, 성공 47건 + 실패 3건으로 불변식을 지켰습니다.
- Limitation: 단일 DB 인스턴스에서만 확인했고, 락 대기 시간 p95 는 아직 측정하지 못했습니다.
- Next action: 200 동시 요청과 캐시 invalidation 이 섞인 시나리오에서 락 대기 시간까지 측정합니다.

## API 변경

- [ ] API 변경 없음
- [x] API 변경 — `API-CONTRACT.md` Inventory v0.2 → v0.3 (POST /api/inventory/{id}/decrease 추가)

## AI 보조 흔적

- [ ] 본 PR 에서 AI 보조 사용 안함
- [x] AI 보조 사용 — 어떤 작업에 어떻게:
  - Playwright MCP — 시나리오 1.5h → 30m
  - 첫 시나리오에서 셀렉터 hallucination 1건 잡음 → `evidence/failure-cases.md` 추가 + prompt 에 "셀렉터 추측 금지" 제약 추가

## 의존성 / 후속 PR

- 의존: PR #N (티켓 도메인 baseline) — 머지 후 작업
- 후속: PR #M+1 (운영 단계 모니터링) — 별도 PR 로 분리 예정
- 남은 리스크:
  - 락 전략 비교 (현재 pessimistic 만, optimistic 부하 테스트 후속)
  - 캐시 invalidation / 타임아웃 처리

## 체크리스트

- [x] 라이프사이클 단계 1개 이상 체크
- [x] 검증 근거 1개 이상 명시
- [x] PAAR 링크를 적은 내용이 `PAAR-CARDS.md` 와 같은 baseline/action/result 를 가리킴
- [x] Result 를 활동량이 아닌 같은 조건 결과로 작성
- [x] API 변경 → `API-CONTRACT.md` 갱신
- [x] AI 보조 사용 → hallucination 1건 잡힌 사례 evidence 에 누적

---

## 참고

- 역할 분담: [`week9-team-role-split.md`](./week9-team-role-split.md)
- 5 단계 적용 흔적: [`week9-team-lifecycle-coverage.md`](./week9-team-lifecycle-coverage.md)
- 일자별 통합 로그: [`week9-team-integration-log.md`](./week9-team-integration-log.md)
