# LIFECYCLE-COVERAGE — 라이프사이클 5 단계 적용 흔적 (template)

> 5 단계 누가 무엇을 적용했는지 매트릭스 + 단계별 산출물 추적.
> 채워진 sample: [`examples/week9-team-lifecycle-coverage.md`](./examples/week9-team-lifecycle-coverage.md).

## 매트릭스

| 단계 | 책임자 | 미션 (AI-EVIDENCE.md 레인) | 산출물 | 상태 |
| --- | --- | --- | --- | --- |
| 1. 기획 | (팀원 A) | AI PRD 초안 → 허구 걸러내기 | `PRD.md` diff + 제거 목록 | (Phase 2 ✅ / Phase 3 ⏳) |
| 2. 코딩 | 팀 전원 | PR마다 AI 보조 흔적 + hallucination 사례 | `CLAUDE.md`, `API-CONTRACT.md`, `src/`, `evidence/failure-cases.md` | |
| 3. 테스트 | (팀원 B) | AI 엣지케이스 30개로 API 부수기 (프론트 팀만 Playwright) | 500→400 before/after 로그 (`tests/e2e/`는 선택) | |
| 4. 리뷰 | (팀원 C) | 딩코리뷰 판정 (반려 ≥ 1건) | `REVIEW-VERDICT.md` | |
| 5. 배포·운영 | (팀원 D) | 에러 → AI 자동 이슈 + 사람 검수 | 이슈 링크 + 검수 코멘트 (`scripts/ai-issue-report.sh`) | |

## 단계별 적용 흐름

### 1. 기획

- 산출물: `PRD.md`, `DECISIONS.md`
- 도구: (예: Jira MCP — PRD 분해 시 사용한 prompt + AI 보조 흔적)
- 한계: (예: Phase 2 단계라 Jira 시연은 dry-run, 실 Jira 통합은 Phase 3)

### 2. 코딩

- 산출물: `src/`, `CLAUDE.md`, `API-CONTRACT.md`, `.claude/` (commands / hooks)
- 도구:
  - claude.md 헌법 — 모든 prompt 자동 포함
  - Commands — `.claude/commands/draft-pr.md` 등
  - Hooks — `.claude/hooks/pre-tool-use.sh` (비밀 정보 / 미션 외 수정 차단)
- 한계: (예: Phase 3 진입 시 JWT 본격 통합)

### 3. 테스트

- 산출물: AI 엣지케이스 before/after 로그 (`AI-EVIDENCE.md` 레인 3) — 프론트 팀만 `tests/e2e/*.spec.ts` 추가
- 도구: Claude Code — 컨트롤러 기반 "깨질 요청 30개" curl 생성
- 한계: (예: 인증 필요한 엔드포인트는 토큰 발급 후 재실행 예정)

### 4. 리뷰

- 산출물: `REVIEW-VERDICT.md` — 딩코리뷰 지적 판정표 (반려 ≥ 1건)
- 도구: 중앙 딩코리뷰 (자동, 설정 불필요). `ai-review.yml` 은 선택
- 한계: (예: Day 4 PR 부터 판정표 누적 시작. 초반 PR 은 사람 리뷰만)

### 5. 배포·운영

- 산출물: AI 자동 생성 이슈 링크 + 사람 검수 코멘트 (`AI-EVIDENCE.md` 레인 5)
- 도구: `scripts/ai-issue-report.sh` (또는 @ControllerAdvice 훅 / Sentry webhook) + 팀 이슈 트래커
- 한계: (예: Phase 2 단계라 실 트래픽 부재 → 의도적 NPE 시나리오로 에러 유발 후 검증)

## Phase 진행 상태

- ✅ **Phase 1** — 기획 골격 (README, PRD, DECISIONS 초안)
- 🔄 **Phase 2** — 코드 baseline + 5 단계 도구 설정
- ⏳ **Phase 3** — 가상 4명 팀 PR 시연 (feature 브랜치별 PR + INTEGRATION-LOG)
- ⏳ **Phase 4** — Week 10 마무리 (발표 자료, 회고, 면접 답변)

## Phase 2 통과 검증 체크리스트

| 단계 | 산출물 존재 | AI-EVIDENCE 레인 채움 | 통과 |
| --- | --- | --- | --- |
| 기획 | PRD.md + 제거 목록 | 레인 1 이력서 문장 + 증거 | ⏳ |
| 코딩 | src/, CLAUDE.md, API-CONTRACT.md, evidence/failure-cases.md | 레인 2 이력서 문장 + 증거 | ⏳ |
| 테스트 | before/after 로그 (프론트 팀: tests/e2e/) | 레인 3 이력서 문장 + 증거 | ⏳ |
| 리뷰 | REVIEW-VERDICT.md (반려 ≥ 1건) | 레인 4 이력서 문장 + 증거 | ⏳ |
| 운영 | AI 자동 이슈 + 검수 코멘트 | 레인 5 이력서 문장 + 증거 | ⏳ |
