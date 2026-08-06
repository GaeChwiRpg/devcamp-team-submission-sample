# PAAR Cards — active student card template

> 활성 학생 1명당 **깊게 설명할 PAAR 카드 1개**를 유지합니다.
> 특정 PR 유형에 묶는 문서가 아니라, 면접과 이력서에 바로 연결할 문제·분석·행동·결과를 미리 고정하는 카드입니다.
> 관련 PR 이 있으면 PR 본문에서 이 카드 링크를 **선택적으로** 남기세요.

## 운영 규칙

- 활성 학생마다 카드 1개를 유지하고, 카드 자체는 PR 없이도 먼저 갱신할 수 있습니다.
- baseline/result 는 반드시 **같은 조건**에서 관찰한 전후 변화 또는 불변식이어야 합니다.
- `Action code paths` 에는 실제 소스/테스트/워크플로우 경로를 적고, PR 번호나 커밋 SHA 는 있으면 추가합니다.
- `CI 통과`, `PR 수`, `테스트 개수` 같은 활동량만으로는 `Result` 로 인정하지 않습니다.
- 부트캠프 bootstrap 은 아래 멤버 블록을 `<!-- PAAR:MEMBERS:START -->` 와 `<!-- PAAR:MEMBERS:END -->` 사이 문자열 치환으로 교체합니다.

## 팀 현황

| 학생 | 카드 ID | 다루는 문제 | 관련 PR/commit (선택) | 상태 |
| --- | --- | --- | --- | --- |
| 학생 이름 | `PAAR-ID` | (예: 마지막 1개 동시 차감) | PR # / `abc1234` | [ ] 초안 [ ] 진행 [ ] 완료 |

## Card Template

카드 heading contract 는 정확히 `### 학생 이름 — \`PAAR-ID\`` 입니다.
bootstrap/audit 는 이 패턴을 기준으로 멤버 블록을 치환·검사하고, PR 템플릿 예시 링크 `PAAR-CARDS.md#학생-이름--paar-id` 도 이 heading 에 맞춰 둡니다.

<!-- PAAR:MEMBERS:START -->
### 학생 이름 — `PAAR-ID`

- Problem:
- Analyze option 1:
- Analyze option 2:
- Decision criteria:
- Baseline evidence path:
- Baseline observed result:
- Action code paths:
- Action PR/commit (optional):
- Result evidence path:
- Result (same condition/invariant):
- Limitation:
- Next action:
<!-- PAAR:MEMBERS:END -->
