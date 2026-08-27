# Dev Camp Team Submission Sample

> 딩코딩코 부트캠프 Week 9~10 팀 프로젝트 제출 형식 sample · 라이프사이클 5 단계 팀 분담 안내
> 이 레포는 코호트 시작 시 자동으로 팀 레포로 복제됩니다 (`bootcamp-admin` 이 Git clone). 팀이 아래 템플릿을 채워가는 흐름.

## 이 레포에서 시작하는 법

레포 루트에 비어 있는 템플릿이 깔려 있습니다. 팀이 채워야 할 순서:

1. **`PRD.md`** — 쉬운 한 줄 소개 / 학생별 PAAR 카드 주제 / 백엔드 필수 기능 6개의 문제·구현·검증 매핑
2. **`PAAR-CARDS.md`** — 활성 학생 1명당 깊게 설명할 PAAR 카드 1개를 고정하는 카드
3. **`DECISIONS.md`** — 첫 의사결정 D-001 부터 누적
4. **`CLAUDE.md`** — 팀 헌법 (도메인 + 코딩 규칙 + 작업 경계). 모든 prompt 에 자동 포함
5. **`API-CONTRACT.md`** — API endpoint + 변경 이력
6. **`LIFECYCLE-COVERAGE.md`** — 5 단계 누가 무엇을 했는지 매트릭스
7. **`AI-EVIDENCE.md`** — **AI Native 레인 미션의 전부.** 레인별 빈칸 이력서 문장 + 증거 링크 + 20건 눈 채점 표
8. **`REVIEW-VERDICT.md`** — 리뷰 레인 담당자의 딩코리뷰 판정표 (지적별 확인 근거 필수, 반려 0건 가능)
9. **`INTEGRATION-LOG.md`** — Day 1~5 일자별 진행 + 회고 통계

나머지는 **선택/W10 준비물**입니다 (필수 아님):

- `MONITORING.md` — 운영 도구 시나리오 (배포·운영 레인 증거로 갈음 가능)
- `RETROSPECTIVE.md`, `presentation/SLIDE-OUTLINE.md` + `DEMO-SCRIPT.md`, `INTERVIEW-ANSWERS.md` — Week 10에 채움

PR 본문 표준은 [`.github/PULL_REQUEST_TEMPLATE.md`](./.github/PULL_REQUEST_TEMPLATE.md). 모든 PR 은 라이프사이클 단계 + 검증 + AI 보조 흔적을 명시해야 하며, `PAAR-CARDS.md` 링크는 관련 PR 에서만 선택적으로 남깁니다. [`team-pr-guard`](./.github/workflows/team-pr-guard.yml) 는 일반 PR 핵심 검사(라이프사이클 단계 + 검증 + 본문 밀도)만 차단합니다.

채워진 정답 sample 은 [`GaeChwiRpg/devcamp-team-project-showcase`](https://github.com/GaeChwiRpg/devcamp-team-project-showcase) 참고 — 단, **본인 팀 진행 중에는 정답을 보지 않는 것이 학습 효과 큽니다.**



## Week 9의 위치

| | Week 8 | **Week 9 (이 레포)** | Week 10 |
| --- | --- | --- | --- |
| 단위 | 개인 | **팀** | 팀 + 개인 |
| 목표 | 코딩 단계 6 요소 + 라이프사이클 **2 단계** 손에 익히기 | **5 단계 모두 팀이 분담**해서 적용 | 통합 + 발표 + 면접 전환 |
| 산출물 | 본인 미션 1개 재구현 + 6 요소 evidence | 팀 프로젝트 코드 + 라이프사이클 분담 evidence + 개인 PR 2개+ | 최종 발표 + 이력서 |

Week 8에서 개인이 6 요소(claude.md / Commands / Hooks / 페목형제 / Context / Needle)와 라이프사이클 2 단계를 손에 익혔다면, Week 9는 팀이 **라이프사이클 5 단계 모두 분담**해서 실제 서비스 한 사이클을 굴려보는 미션입니다.

## 미션의 3 축

### 축 1. 추천 프로젝트 5개 중 1택 (또는 자율 주제)

같은 난이도 조건을 만족하면 자율 주제도 가능:

- 운영 티켓 / 작업 관리 시스템
- 커머스 주문 후처리 / 클레임 운영 시스템
- 채용 / 과제 / 면접 파이프라인 운영 시스템
- 협업형 콘텐츠 검수 / 승인 시스템
- 의료 / 상담 / 예약 운영 보조 시스템

### 축 2. 공통 필수 기능 6개 (모두 포함)

도메인 무관 반드시:

- 권한 또는 역할 구분 1개 이상
- 핵심 트랜잭션 1개 이상
- 검색/필터 리스트 1개 이상
- 캐시 적용 포인트 1개 이상
- 비동기 또는 이벤트 흐름 1개 이상
- AI 보조 기능 1개 이상 (요약/분류/우선순위 추천/답변 초안 등)

### 축 3. 라이프사이클 5 레인 = 1인 1미션 (AI Native 영역)

각 레인은 **미션 한 문장 + 빈칸 이력서 문장 + 증거 1개**로 끝납니다. 전문은 [`AI-EVIDENCE.md`](./AI-EVIDENCE.md) — 채운 문장은 W10에서 본인 이력서에 그대로 이식합니다.

| 단계 | 미션 (한 문장) | 증거 1개 |
| --- | --- | --- |
| **1. 기획** | AI로 PRD 초안을 만들고 팀 리뷰에서 걸러낸 허구/과장 항목을 기록해라 | PRD diff + 제거 목록 |
| **2. 코딩** (전원) | 기존 PR 템플릿 그대로 — AI 보조 흔적 + hallucination 잡은 사례 (신규 요구 없음) | PR 본문 + `evidence/failure-cases.md` |
| **3. 테스트** | 핵심 트랜잭션 API에 같은 자원으로 동시 요청 50개를 날려 데이터가 꼬이는 걸 재현하고, 락 또는 조건부 UPDATE로 고쳐서 증명해라 | 꼬임 캡처 → 수정 커밋 → 정상 캡처 + **본인 설명 3줄** |
| **4. 리뷰** | 딩코리뷰 지적을 채택/반려 판정해라 — 판단 없이 전부 반영하지 마라 | [`REVIEW-VERDICT.md`](./REVIEW-VERDICT.md) |
| **5. 배포·운영** | 서버 에러가 나면 AI가 이슈를 자동으로 따게 만들어라 (트래커는 팀 자유) + 사람이 확정/오탐 검수 | 자동 생성 이슈 + 검수 코멘트 (골격: [`scripts/ai-issue-report.sh`](./scripts/ai-issue-report.sh)) |

5 레인 모두 `AI-EVIDENCE.md` 에 채워져야 통과. 인원이 적은 팀은 겸임 레인만 수행하고 빈 레인은 `LIFECYCLE-COVERAGE.md` 에 사유를 적습니다.

## 산출물

### 팀 공통 (필수 6종 + AI-EVIDENCE)

- `PRD.md` — 제품 요구사항 (기획 단계)
- `CLAUDE.md` — 팀 헌법 (도메인 + 코딩 규칙 + 작업 경계)
- `API-CONTRACT.md` — API 계약 + 변경 이력 (코딩 단계)
- `LIFECYCLE-COVERAGE.md` — 5 단계 누가 무엇을 적용했는지
- `INTEGRATION-LOG.md` — 팀 통합 진행 로그
- `AI-EVIDENCE.md` — **레인별 이력서 문장 + 증거 + 20건 눈 채점 표** (AI Native 영역의 SoT)
- `REVIEW-VERDICT.md` — 리뷰 레인 판정표 (AI-EVIDENCE 레인 4의 증거)

### 선택 (팀 사정에 맞게)

- `PAAR-CARDS.md`, `MONITORING.md`, `DECISIONS.md` — 쓰면 평가에 유리하지만 없어도 차단 안 됨
- `tests/e2e/` (Playwright) — **프론트 화면이 있는 팀만.** 백엔드만 있는 팀도 테스트 레인은 동시성 깨짐 재현 → 수정 → 재실행 증거와 본인 설명 3줄로 평가
- `.github/workflows/ai-review.yml` — **선택.** 중앙 딩코리뷰가 이미 모든 PR에 붙으므로 없어도 됨 (자기 API 키 필요)

### 개인

- 핵심 기능 PR 1개 이상
- 통합/리뷰 반영 PR 1개 이상
- 본인이 담당한 라이프사이클 단계의 evidence 기여

## 역할 분담

기술 영역(인증·조회·동시성·캐시 등)과 라이프사이클 단계(기획·코딩·테스트·리뷰·운영)를 **2축으로 결합**합니다. 자세한 매트릭스는 [examples/week9-team-role-split.md](./examples/week9-team-role-split.md).

## 핵심 원칙

- Week 9는 개인 레포 미션 디렉토리 제출이 아닙니다 (팀 레포 PR 기준 집계).
- PRD는 어려운 용어를 많이 적는 문서가 아닙니다. 비개발자도 이해할 문제 설명 뒤에 필요한 백엔드 기술만 붙입니다.
- 권한·트랜잭션·검색·캐시·비동기·AI 보조 각각을 `문제 → 필요성 → 구현 → 검증`으로 설명합니다.
- AI가 프로젝트 아이디어에 없던 기술이나 측정하지 않은 결과를 추가하지 못하게 `CLAUDE.md`의 PRD 작성 규칙을 유지합니다.
- PR 본문에는 **담당 기능 + 검증 범위 + 라이프사이클 단계 + 팀 내 역할**이 모두 드러나야 합니다.
- 활성 학생마다 **PAAR 카드 1개**를 유지하고, 관련 PR 에서만 `PAAR-CARDS.md` 링크를 선택적으로 남깁니다.
- PAAR 카드의 `Result` 는 같은 조건의 전후 변화 또는 불변식이어야 합니다. `CI 통과`, `PR 수`, `테스트 개수`만 적으면 안 됩니다.
- 코드보다 "**내가 어디를 어떤 도구로 어떻게 검증했는지**"가 설명 가능해야 합니다.
- AI를 써서 구현 속도는 올리되 품질 통제는 사람이 유지합니다 (Week 8 검증 루프 4단계 그대로).

## 포함 examples

- [week9-team-project-pr.md](./examples/week9-team-project-pr.md) — PR 본문 sample (선택 PAAR 링크 포함)
- [week9-team-project-evidence-checklist.md](./examples/week9-team-project-evidence-checklist.md) — 팀 산출물 체크리스트
- [week9-team-role-split.md](./examples/week9-team-role-split.md) — 라이프사이클 × 기술 영역 매트릭스
- [week9-team-lifecycle-coverage.md](./examples/week9-team-lifecycle-coverage.md) — 5 단계 적용 흔적 sample
- [week9-team-integration-log.md](./examples/week9-team-integration-log.md) — 팀 통합 진행 로그 sample

## 평가 기준 요약

- 추천 프로젝트 또는 자율 주제 1택 + 공통 필수 기능 6개 모두 포함
- **`AI-EVIDENCE.md` 의 레인별 이력서 문장이 채워졌는가 + 증거와 숫자가 일치하는가** (AI Native 영역은 이것만 본다)
- `REVIEW-VERDICT.md` 에 지적별 확인 근거가 있는가 (판단 없이 전부 반영하면 감점, 반려 0건 자체는 무방)
- AI 보조 기능(제품 기능)의 20건 눈 채점 표 + 오답 3건 분석
- 개인 PR 2개 이상 + PR마다 라이프사이클 단계 명시
- API 계약 변경 이력 추적 가능
- 팀 통합 로그에 단계별 담당자 + 진행 상태
