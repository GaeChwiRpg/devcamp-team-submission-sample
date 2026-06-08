# Dev Camp Team Submission Sample

> 딩코딩코 부트캠프 Week 9~10 팀 프로젝트 제출 형식 sample · 라이프사이클 5 단계 팀 분담 안내
> 이 레포는 코호트 시작 시 자동으로 팀 레포로 복제됩니다 (`bootcamp-admin` 이 Git clone). 팀이 아래 템플릿을 채워가는 흐름.

## 0. 처음 5분 — 지금 뭐 하면 되는가

> 친절한 풀버전(따라하기 형식, Day 0~5 step-by-step, 막힘 표 포함): **[🤝 W9 팀 프로젝트 — 첫걸음 가이드](https://www.notion.so/W9-5-379ade118e3681fcb83cd85ae4fee3da)**
>
> 아래는 그 가이드의 핵심 5줄 요약입니다.

1. **레포 clone** → `git checkout -b feat/day0-setup` (팀 PR #1 용 브랜치)
2. **`CLAUDE.md` 골격 작성** — 팀 도메인 + 코딩 규칙 3개 + 작업 경계 (가장 먼저, 30분). 이후 모든 AI prompt 에 자동 포함
3. **`DECISIONS.md D-001` 기록** — "우리 팀 도메인 선택 이유" (왜 5개 중 X 골랐는지 + 후보 비교 → 본 README "용어 사전" 의 [도메인 선택 4축 점수표](#도메인--기능-결정-1시간-안에) 참고)
4. **`PRD.md v0.1`** — 페르소나 1명 + User Story 3개 (Must/Should/Could 각 1개) + 6 공통 필수 기능 매핑 (Day 1 안에)
5. **Spring Initializr (`https://start.spring.io`) 로 base scaffold 생성** → 레포 루트에 풀고 commit → **팀 PR #1** (PR 본문 작성법: [.github/PULL_REQUEST_TEMPLATE.md](./.github/PULL_REQUEST_TEMPLATE.md))

용어가 헷갈리면 → 본 README 의 [`## 용어 사전`](#용어-사전) 섹션. 막혔으면 본인 기수 #질문 채널에 시도/결과/막힌 지점 1줄씩.

## 이 레포에서 시작하는 법

레포 루트에 비어 있는 템플릿이 깔려 있습니다. 팀이 채워야 할 순서:

1. **`PRD.md`** — 기획 단계 책임자가 페르소나 / User Story / 6 공통 필수 기능 매핑
2. **`DECISIONS.md`** — 첫 의사결정 D-001 부터 누적
3. **`CLAUDE.md`** — 팀 헌법 (도메인 + 코딩 규칙 + 작업 경계). 모든 prompt 에 자동 포함
4. **`API-CONTRACT.md`** — API endpoint + 변경 이력
5. **`LIFECYCLE-COVERAGE.md`** — 5 단계 누가 무엇을 했는지 매트릭스
6. **`INTEGRATION-LOG.md`** — Day 1~5 일자별 진행 + 회고 통계
7. **`MONITORING.md`** — 운영 단계 책임자가 도구 선택 + 시나리오
8. **`RETROSPECTIVE.md`** — Phase 2 종료 시 KPT + Phase 3 우선순위
9. **`presentation/SLIDE-OUTLINE.md`** + **`presentation/DEMO-SCRIPT.md`** — Week 10 발표 골격
10. **`INTERVIEW-ANSWERS.md`** — Week 10 면접 답변 5장 흐름 6개

PR 본문 표준은 [`.github/PULL_REQUEST_TEMPLATE.md`](./.github/PULL_REQUEST_TEMPLATE.md). PR 마다 라이프사이클 단계 + 검증 + AI 보조 흔적을 명시해야 [`team-pr-guard`](./.github/workflows/team-pr-guard.yml) CI 통과.

채워진 정답 sample 은 [`GaeChwiRpg/devcamp-team-project-showcase`](https://github.com/GaeChwiRpg/devcamp-team-project-showcase) 참고 — 단, **본인 팀 진행 중에는 정답을 보지 않는 것이 학습 효과 큽니다.**

## 용어 사전

> 학생이 가장 자주 막히는 용어 정의 모음. 한 번 훑고 본문으로.

### 라이프사이클 5 단계

| 단계 | 1줄 정의 | 산출물 (이 레포) |
|---|---|---|
| 1. 기획 | 페르소나·User Story·6 필수 기능 정의 | `PRD.md` |
| 2. 코딩 | 팀 헌법·계약·실제 구현 | `CLAUDE.md`, `API-CONTRACT.md`, 소스 |
| 3. 테스트 | 단위·통합·E2E 시나리오 | `E2E-TESTS.md` 또는 `tests/` |
| 4. 리뷰 | AI/사람 코드 리뷰 | `.github/workflows/ai-review.yml` |
| 5. 배포·운영 | 컨테이너·모니터링·관측 | `MONITORING.md`, Docker / IaC |

### 코딩 6 요소 (W8 강의 복습)

- **claude.md**: 팀 헌법 — 도메인 컨텍스트 + 코딩 규칙 + 작업 경계
- **Commands**: Claude Code 의 슬래시 명령 (`/pr-create` 등 자동화)
- **Hooks**: 파일 저장·커밋 등 이벤트에 자동 실행되는 스크립트
- **페목형제**: 페어 + 목격자 + 형(senior) + 제(junior) — 4 역할 분담 prompt 전략
- **Context**: prompt 에 넣을 최소·필수 정보
- **Needle**: prompt 의 "정확한 1줄 요청"

### 도메인 · 기능 결정 (1시간 안에)

5개 추천 프로젝트(운영 티켓 / 커머스 클레임 / 채용 파이프라인 / 콘텐츠 검수 / 의료 예약) 또는 자율 주제를 다음 4축으로 점수화. 합산 9점+이 안전:

| 축 | 좋은 신호 | 나쁜 신호 |
|---|---|---|
| **익숙함** | 팀원 1명+가 실무·알바·일상에서 본 적 있음 | 전원 처음, 페르소나 상상 어려움 |
| **데이터 그림** | 어떤 row 가 있을지 머릿속에 그려짐 | "뭐가 들어가는지" 막연 |
| **6 필수 자연스러움** | 권한·트랜잭션·검색·캐시·비동기·AI 가 도메인 안에 자연스럽게 등장 | 억지로 끼워 맞춰야 함 |
| **면접 설명력** | "왜 이걸 만들었나" 한 문장으로 설명 가능 | 면접관에 "그래서 뭐가 어렵나" 받을 시 막힘 |

**피해야 할 후보**: 외부 결제·실시간 시세·법규 강한 분야(의료 진단 등) — 5일 안에 인증·데이터 의존성 부담.

**기능 결정**: 6 공통 필수 (권한·트랜잭션·검색·캐시·비동기·AI 보조) 를 본인 도메인에 자연스럽게 매핑. 매핑 표 작성법 + 다른 도메인 예시는 [`examples/week9-team-domain-selection.md`](./examples/week9-team-domain-selection.md).

**User Story 3개**: Must (Day 1~2 심장 기능) / Should (Day 3~4 부가) / Could (Day 5 보너스) 1개씩. INVEST 축약: Independent + Testable + Small.

### PR 가드 자동 검증

`team-pr-guard` workflow 가 PR 본문에 다음을 자동 검증 — 어기면 ❌:
- 라이프사이클 단계 체크박스 ≥ 1개 체크
- 검증 섹션 본문 ≥ 10자
- 전체 본문 ≥ 200자

### MCP 도구 (W8 강의에서 셋업 가정)

라이프사이클 단계별 권장 MCP: Jira MCP (기획) / Playwright MCP (테스트) / Sentry MCP (운영) / Browser MCP. **Claude Code 에 안 잡혀 있어도 진행 가능** — Jira 는 GitHub Issues, Playwright 는 단위/통합 테스트, Sentry 는 Docker Compose 로그 + 헬스체크 endpoint 로 대체.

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

### 축 3. 라이프사이클 5 단계 팀 분담 (모든 단계 적용)

책 `books/05-week8-10x-ai-native-developer.md` 9·10주차 도구를 팀이 분담해서 운영:

| 단계 | 책 챕터 | 권장 도구 | 팀 산출물 |
| --- | --- | --- | --- |
| **1. 기획** | 9주차 03 | Jira MCP, AI PRD 자동 생성 | `PRD.md`, 티켓 분해 |
| **2. 코딩** | 7주차 04~07, 9주차 02·04·05 | claude.md 헌법, Commands, Hooks, gh CLI, Sub-agents, claude-squad | `CLAUDE.md`, `API-CONTRACT.md` |
| **3. 테스트** | 9주차 06 | Playwright MCP, Browser MCP | `E2E-TESTS.md` + 시나리오 |
| **4. 리뷰** | 10주차 01 | Claude GitHub Actions Review, CodeRabbit | `.github/workflows/ai-review.yml` + 리뷰 메모 |
| **5. 배포·운영** | 10주차 06, 02~05 | Sentry MCP, Docker, Terraform | `MONITORING.md`, IaC 또는 Docker Compose |

5 단계 모두 적용 흔적이 evidence에 있어야 통과. 단 도구 깊이는 팀 사정에 맞게 조정 (예: 배포 단계는 Docker Compose로만 끝내도 OK).

## 산출물

### 팀 공통

- `PRD.md` — 제품 요구사항 (기획 단계)
- `CLAUDE.md` — 팀 헌법 (도메인 + 코딩 규칙 + 작업 경계)
- `API-CONTRACT.md` — API 계약 + 변경 이력 (코딩 단계)
- `E2E-TESTS.md` 또는 `tests/e2e/` — Playwright 시나리오 (테스트 단계)
- `.github/workflows/ai-review.yml` — Claude Actions 또는 CodeRabbit 설정 (리뷰 단계)
- `MONITORING.md` — Sentry 또는 운영 도구 설정 (운영 단계)
- `INTEGRATION-LOG.md` — 팀 통합 진행 로그
- `LIFECYCLE-COVERAGE.md` — 5 단계 누가 무엇을 적용했는지

### 개인

- 핵심 기능 PR 1개 이상
- 통합/리뷰 반영 PR 1개 이상
- 본인이 담당한 라이프사이클 단계의 evidence 기여

## 역할 분담

기술 영역(인증·조회·동시성·캐시 등)과 라이프사이클 단계(기획·코딩·테스트·리뷰·운영)를 **2축으로 결합**합니다. 자세한 매트릭스는 [examples/week9-team-role-split.md](./examples/week9-team-role-split.md).

## 핵심 원칙

- Week 9는 개인 레포 미션 디렉토리 제출이 아닙니다 (팀 레포 PR 기준 집계).
- PR 본문에는 **담당 기능 + 검증 범위 + 라이프사이클 단계 + 팀 내 역할**이 모두 드러나야 합니다.
- 코드보다 "**내가 어디를 어떤 도구로 어떻게 검증했는지**"가 설명 가능해야 합니다.
- AI를 써서 구현 속도는 올리되 품질 통제는 사람이 유지합니다 (Week 8 검증 루프 4단계 그대로).

## 포함 examples

- [week9-team-project-pr.md](./examples/week9-team-project-pr.md) — PR 본문 sample (라이프사이클 단계 표시)
- [week9-team-project-evidence-checklist.md](./examples/week9-team-project-evidence-checklist.md) — 팀 산출물 체크리스트
- [week9-team-role-split.md](./examples/week9-team-role-split.md) — 라이프사이클 × 기술 영역 매트릭스
- [week9-team-lifecycle-coverage.md](./examples/week9-team-lifecycle-coverage.md) — 5 단계 적용 흔적 sample
- [week9-team-integration-log.md](./examples/week9-team-integration-log.md) — 팀 통합 진행 로그 sample

## 평가 기준 요약

- 추천 프로젝트 또는 자율 주제 1택 + 공통 필수 기능 6개 모두 포함
- 라이프사이클 **5 단계 모두**에 도구 적용 흔적 (단계별 산출물 ≥ 1)
- 개인 PR 2개 이상 + PR마다 라이프사이클 단계 명시
- API 계약 변경 이력 추적 가능
- AI 보조 기능 검증 메모 포함
- 팀 통합 로그에 단계별 담당자 + 진행 상태
