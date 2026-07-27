# HANDOVER — 하이브리드 3계층 MVP 구축

> 작성일 2026-07-27 | 수신: 구현 담당 AI 에이전트 | 발신: 제안 PM 세션
> 이 문서는 **대화 이력 없이 단독으로 읽고 착수할 수 있도록** 작성되었다. 모르는 배경은 여기서 다 설명한다.

---

## 0. 한 줄 미션

**심사 요청 1건이 TypeScript 화면 → 전자정부 표준프레임워크(Java) → Python 추론 엔진 → 다시 화면으로 실제로 왕복하는, 로컬에서 기동되는 최소 시스템을 만든다.**

기능을 넓히는 일이 아니다. **계층 경계가 실제로 성립하는지 증명하는 일**이다.

### 완료 정의 (Definition of Done)

아래 5개가 전부 참이면 완료다. 하나라도 거짓이면 미완료다.

1. `docker compose up` 한 번으로 3계층 + DB가 전부 기동된다.
2. 브라우저에서 심사 과정 1건을 선택하고 **적격심사 실행**을 누르면, Java 계층을 거쳐 Python 계층이 응답하고 화면에 판정·신뢰도·근거가 렌더된다.
3. **Python 계층을 꺼도** Java 계층이 단독으로 빌드·기동·테스트된다 (스텁 대체).
4. 판정 1건마다 DB `ai_decision_log` 테이블에 모델 버전·프롬프트 해시·인용이 트랜잭션으로 적재된다.
5. `README.md`에 기동 절차와 위 4개의 검증 방법이 적혀 있고, 그대로 따라 하면 재현된다.

---

## 1. 왜 이 일을 하는가 — 배경

한국산업인력공단 **직업훈련 AI 심사평가시스템 구축 사업**(예산 약 9.98억, 사업기간 150일) 제안 준비 중이다. 제안요청서(RFP)에 **서로 충돌하는 두 조항**이 있다.

| 조항 | 요구 | 계열 |
|---|---|---|
| **COR-006** (RFP p.86) | "AI에 적합한 **Python, TypeScript를 기본**으로 하며 해당 언어의 특성과 기능을 완벽하게 지원 필요" | Python / JS |
| **COR-004** (RFP p.85), **SFR-001** (RFP p.16) | "**전자정부 표준프레임워크** 현재 적용 버전과 최신버전의 안정성·호환성 등을 검토하여 기획, 설계, 테스트, 운영 **전 분야에 적용·개발**" | Java / Spring |

전자정부 표준프레임워크는 Java/Spring 기반이다. 한 덩어리로는 두 조항을 동시에 만족할 수 없다.

**채택한 해법(3안, 하이브리드 3계층):**
- 업무 처리 계층 = 전자정부 표준프레임워크 (Java)
- AI 추론·오케스트레이션 계층 = Python
- 프레젠테이션 계층 = TypeScript

이 MVP는 그 해법이 **말이 되는지 실물로 증명**하기 위한 것이다. 제안서 Ⅲ-5(제약사항, 3점)와 Ⅳ-3(인터페이스, 5점)의 근거이자 제안설명회 시연 백본으로 쓴다.

**빠져나갈 근거**: COR-004 본문에 **"개발언어 및 환경에 대하여는 발주자와 협의하여 변경 가능함"**이 명시돼 있다. 계층 분리 제안의 법적 근거가 이 문장이다. 제안서에는 이걸 인용한다.

---

## 2. 지금 있는 자산 (먼저 다 읽어라)

### 2.1 저장소 내 문서

| 경로 | 내용 | 이 작업에서의 용도 |
|---|---|---|
| `0. 공고/산인공 RFP.pdf` | 제안요청서 227p, 요구사항 96개 | **원본 진실**. 판단이 갈리면 여기로 돌아온다 |
| `01_analysis/rfp-task-classification.md` | 요구사항 96개 전수 분류(AI 22/DB 12/SYS 62) + 배점 교차검증 | 어떤 요구사항이 어느 계층인지 |
| `01_analysis/proposal-outline.md` | 제안서 목차 골격 + 배점↔분량 배분 | 이 MVP가 제안서 어디에 쓰이는지 |
| `01_analysis/poc-headpoints.md` | 2025-12 선행 PoC 실측 자산 7종 | 판정 로직·가드레일 설계 근거 |
| `99. 프로토-샘플/README.md` | 기존 jQuery+JSP 프로토타입 27화면 | §7 참조 — 재사용 방침 |
| `99. 프로토-샘플/EXPERT-REVIEW-STRATEGY.md` | 10인 전문가 패널 검증 + P0~P3 우선순위 | **P0 항목은 MVP에서도 반복하지 마라** |
| `PM-PROTOCOL.md` | 제안 사업 전체 상태판 | 이 작업의 상위 맥락 |

### 2.2 설계 참조 (배포된 명세)

| 자료 | URL | 내용 |
|---|---|---|
| 아키텍처 추적 | https://claude.ai/code/artifact/2980decf-5807-4649-a74a-a46391bdc2be | 요청 1건의 계층 간 홉·페이로드·경계, 계층별 코드 스케치, 3안 비교 |
| 심사 화면 샘플 | https://claude.ai/code/artifact/46f7df9f-154a-48af-b8d3-00e1a2c567d3 | 3분할 심사 화면 UI/인터랙션 (근거↔원문 대조, HITL 확정) |

> 두 페이지 모두 **시뮬레이션**이다. 실제 통신도 모델 추론도 없다. 이 MVP가 그걸 실물로 만드는 작업이다.
> 화면 구조와 API 페이로드는 저 두 페이지를 **그대로 따라간다**. 새로 설계하지 마라.

---

## 3. 절대 제약 (어기면 제안이 깨진다)

RFP 원문 요구다. 협상 대상이 아니다.

| # | 제약 | 근거 | MVP에서의 의미 |
|---|---|---|---|
| C1 | **외부 인터넷 연결 없이 완전 독립 운영, 외부 API 호출 차단** | SFR-002 | 외부 LLM API(OpenAI/Anthropic 등) 직접 호출 금지. 로컬 모델 또는 목(mock)으로 처리 |
| C2 | **외부 CDN 금지** | SER-012, 전문가검증 P0-7 | jQuery·폰트·아이콘 전부 로컬 번들. `<script src="https://…">` 금지 |
| C3 | **전자정부 표준프레임워크 개발용 서버에서 테스트 가능** | COR-004 | Java 계층은 Python 없이 단독 빌드·테스트되어야 함 (스텁 필수) |
| C4 | **웹 접근성 KWCAG AA** | SIR-001, 장애인차별금지법 | 색 대비 4.5:1 이상, `label for` 연결, 포커스 가시성, `aria-live` |
| C5 | **범정부 UI/UX 공통가이드 준수** | SIR-001 | 디자인 자유도 제한. 화려한 UI 금지 |
| C6 | **크로스브라우징 3종 이상**(엣지·크롬·웨일), 최근 3년 내 모든 버전 | SIR-001 | 최신 문법 과용 금지, 빌드 타깃 보수적으로 |
| C7 | **AI는 최종 판정을 하지 않는다** | PMR-013, SFR-023 | 화면에 반드시 심사관 확정 액션이 있어야 함 (HITL) |
| C8 | **개인정보 원본은 AI 계층으로 넘기지 않는다** | DAR-010, SER-013 | 이름은 마스킹, 문서는 참조 키로 전달 |
| C9 | **지식그래프 쿼리는 Cypher 또는 SparQL** | COR-006 | 그래프 조회를 SQL로 대체하지 마라 |
| C10 | **판정 이력은 감사로그로 남는다** (개인정보 조회 로그 3년 보관) | SFR-001, PMR-013 | 모델 버전·프롬프트 해시 포함 |

---

## 4. 스코프

### 4.1 반드시 한다 (IN)

- **세로로 1건만 관통**: 심사 업무 중 **교강사 자격 적정성 판정** 한 건만. 화면 → Java → Python → DB → 화면 왕복 완주.
- 3계층 각각의 최소 구현 + Docker Compose 기동
- Java 계층의 **규칙기반 선판정** (AI 호출 전 차단 경로) — §6.3 참조
- Java 계층의 **InferenceStub** (Python 없이 단독 기동)
- 감사로그 테이블 + 적재
- Python 계층의 판정 엔드포인트 (모델은 목 또는 로컬 소형모델)
- TypeScript 화면 1개 (샘플 아티팩트의 3분할 구조)
- `README.md` — 기동 절차 + 검증 방법

### 4.2 하지 않는다 (OUT)

명시적으로 범위 밖이다. 시간 쓰지 마라.

- 기존 프로토타입 27개 화면의 TypeScript 포팅 (§7 참조)
- 실제 LLM 파인튜닝·모델 학습
- 실제 벡터DB 대규모 인덱싱 (샘플 문서 5건 수준이면 충분)
- SSO 실연동 (세션 목으로 대체, 인터페이스만 맞춰둘 것)
- 운영 배포·CI/CD·모니터링
- 심사 업무 중 교강사 자격 외 나머지 판정 로직
- 디자인 리뉴얼 (샘플 아티팩트 구조를 따른다)

### 4.3 판단이 필요하면

작업 중 스코프 경계가 애매하면 **"이게 계층 경계 검증에 필요한가?"**를 물어라. 아니면 OUT이다.

---

## 5. 목표 저장소 구조

```
hrdk-ai-review/
├── docker-compose.yml            3계층 + PostgreSQL + Neo4j + 벡터DB
├── README.md                     기동 절차 + DoD 5개 검증 방법
│
├── web/                          TypeScript · React + Vite
│   ├── src/
│   │   ├── features/review/
│   │   │   ├── ReviewQueue.tsx        좌: 심사 대기 목록
│   │   │   ├── ReviewDetail.tsx       중: 상세 + AI 판정 + 근거
│   │   │   ├── EvidenceViewer.tsx     우: 증빙 원문 뷰어 (근거 클릭 → 하이라이트)
│   │   │   └── api.ts                 업무 계층 호출 (AI 직접 호출 금지)
│   │   └── types/review.ts            §6.1 스키마와 1:1
│   └── vite.config.ts            build outDir → ../egov/src/main/webapp/static
│
├── egov/                         Java 17 · 전자정부 표준프레임워크 4.x
│   └── src/main/java/kr/or/hrdk/review/
│       ├── EligibilityController.java   REST 진입점 · CSRF · 인증
│       ├── EligibilityServiceImpl.java  규칙엔진 → AI 호출 → 감사로그
│       ├── rule/RuleEngine.java         정원·시수·기한 규칙 판정
│       ├── client/InferenceClient.java  Python 호출 (타임아웃·서킷브레이커)
│       ├── client/InferenceStub.java    ★ Python 없이 단독 기동용
│       └── mapper/AuditMapper.java      ai_decision_log 적재
│
├── ai/                           Python 3.12 · FastAPI
│   ├── app/routers/eligibility.py       판정 엔드포인트
│   ├── app/rag/{retriever,reranker}.py  임베딩 + Reranking
│   ├── app/kg/query.py                  Cypher 질의
│   ├── app/guard/critic.py              2단계 환각 검증
│   └── app/models/schema.py             §6.1 스키마와 1:1
│
└── db/
    ├── init.sql                  스키마 + 시드 데이터
    └── seed/                     샘플 과정 5건 · 규정 문서 5건
```

---

## 6. 계층 간 계약 (가장 중요 — 여기가 흔들리면 전부 흔들린다)

### 6.1 Java → Python 요청

```
POST https://ai:8443/v1/eligibility
Content-Type: application/json
```

```json
{
  "request_id": "req-8f2c91",
  "course_id": "HRD-2026-04417",
  "ncs_code": "2001010105",
  "course_name": "생성형 AI 활용 업무자동화 실무",
  "training_hours": 120,
  "capacity": 25,
  "instructors": [
    { "ref": "INS-88213", "name_masked": "김OO" }
  ],
  "attachments": [
    { "doc_id": "DOC-4417-01", "kind": "career_cert", "uri": "s3://hrdk/…/career_88213.pdf" }
  ]
}
```

**C8 준수**: 실명·주민번호·연락처는 절대 넣지 않는다. `ref` 키와 마스킹된 이름만 넘긴다.

### 6.2 Python → Java 응답

```json
{
  "request_id": "req-8f2c91",
  "verdict": "보완요구",
  "confidence": 0.81,
  "citations": [
    {
      "n": 1,
      "quote": "정보기술개발 직종 경력 1년 4개월",
      "doc_id": "DOC-4417-01",
      "page": 3,
      "locator": "표2",
      "kind": "evidence"
    },
    {
      "n": 2,
      "quote": "해당 직종에 2년 이상의 실무경력",
      "doc_id": "REG-지원규정",
      "page": 12,
      "locator": "제12조 제2항",
      "kind": "regulation"
    }
  ],
  "model_version": "sllm-hrdk-2026.07",
  "prompt_hash": "9f2c4a1e…",
  "elapsed_ms": 1635
}
```

**규칙**
- `verdict` ∈ `{"적격", "보완요구", "부적격 의심"}` — **"부적격 확정"은 AI가 낼 수 없다** (C7)
- `citations`는 **비어 있을 수 없다**. 근거 없는 판정은 계약 위반으로 Java 계층에서 거부한다.
- 각 인용은 반드시 `doc_id` + `page` + `locator`를 가진다 (원문 되짚기용, SFR-023)
- `confidence`는 0.0~1.0 실수. **0~100 스케일과 섞지 마라** (전문가검증 #2 지적사항)

### 6.3 Java 계층 내부 순서 (반드시 이 순서)

```
1) 인증 — 세션에서 심사관 신원 확인 (MVP는 목)
2) 규칙기반 선판정 — RuleEngine.check(course)
   → 정원 초과 / 시수 미달 / 신고기한 경과 → 여기서 반환. AI 호출 안 함.
   → 법정 의무교육 → 자동 적격. AI 호출 안 함.
3) AI 계층 호출 — InferenceClient (타임아웃 8000ms, 실패 시 서킷 오픈)
4) 응답 검증 — citations 비었으면 거부, verdict 화이트리스트 검사
5) 감사로그 적재 — @Transactional 안에서
6) 병합 반환 — 규칙 결과 + AI 결과
```

**2번이 중요하다.** AI를 안 부르는 경로가 실제로 존재해야 한다. 샘플 아티팩트의 `HRD-2026-04433`(산업안전보건 법정교육)이 그 케이스다. 화면에도 "규칙 기반 판정만으로 확인되어 AI 추론을 수행하지 않았습니다"가 표시되어야 한다.

### 6.4 감사로그 스키마

```sql
CREATE TABLE ai_decision_log (
  id              BIGSERIAL PRIMARY KEY,
  request_id      VARCHAR(64)  NOT NULL,
  course_id       VARCHAR(32)  NOT NULL,
  reviewer_id     VARCHAR(32)  NOT NULL,
  ai_verdict      VARCHAR(16),              -- AI 제안 (NULL = 규칙판정만)
  ai_confidence   NUMERIC(4,3),
  model_version   VARCHAR(64),
  prompt_hash     VARCHAR(64),
  citations       JSONB,
  final_verdict   VARCHAR(16),              -- 심사관 확정 (초기 NULL)
  decided_by      VARCHAR(32),
  decided_at      TIMESTAMPTZ,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

`ai_verdict`와 `final_verdict`를 **분리해서** 저장한다. 둘이 다른 건이 몇 %인지가 나중에 AI 품질 지표(QUR-011)가 된다.

---

## 7. 기존 프로토타입(jQuery+JSP 27화면) 처리 방침

`99. 프로토-샘플/src/main/webapp/`에 이미 27개 화면의 jQuery+JSP 프로토타입이 있고, 10인 전문가 패널 검증까지 끝나 있다.

### 결론: 포팅하지 않는다. 병행 유지한다.

| 자산 | 역할 | 이번 작업에서 |
|---|---|---|
| 기존 27화면 (jQuery/JSP) | **범위(breadth) 증명** — SFR 23개를 다 커버한다는 것을 보여줌 | 손대지 않음 |
| 신규 MVP 1화면 (TS 3계층) | **실체(depth) 증명** — 아키텍처가 실제로 돈다는 것을 보여줌 | 이번 작업 |

**근거**: MVP의 목적은 계층 경계 검증이지 화면 재생산이 아니다. 27개를 포팅하면 몇 주가 들고, 얻는 건 같은 화면의 다른 문법뿐이다. 제안설명회에서는 두 자산이 역할을 나눠 맡는 게 더 강하다.

**단, 두 가지는 기존 프로토타입에서 가져온다:**
1. `css/common.css`의 디자인 토큰 (전문가검증 #8에서 ★★★★☆ 평가) — 단 **P0-5 색 대비 보정값 적용본**으로. 기존 `#1f9d55`(2.84:1), `#d6363a`(4.24:1)는 KWCAG AA 미달이다. `#0f7a3e` / `#b3261e` / `#5a6573`을 쓴다.
2. UI 패턴 8종 (신뢰도 게이지, AI 생성 라벨, XAI 설명 박스, 판정 카드, 근거 하이라이트, 담당자 최종 확인 등) — `99. 프로토-샘플/README.md` §주요 UI 패턴 표 참조

**기존 프로토타입의 P0 오류를 MVP에서 반복하지 마라** (`EXPERT-REVIEW-STRATEGY.md` §P0):
- P0-2: 최소 훈련시간은 **80h가 아니라 30h**
- P0-4: 인원 수치 일관성 (18명으로 통일)
- P0-5: 색 대비 AA 충족
- P0-6: 모든 폼에 `label for` 연결
- P0-7: 외부 CDN 금지, 로컬 번들
- P0-9: `<style scoped>` 금지 (크로스브라우징 위반)

---

## 8. 작업 순서 (각 단계 끝에 검증 게이트)

### Step 1 — 뼈대와 계약 (선행)
저장소 구조 생성, `docker-compose.yml`, DB 스키마 + 시드 5건, §6.1/6.2 스키마를 세 언어 각각의 타입으로 정의.
> **게이트**: `docker compose up`으로 DB가 뜨고 시드가 들어간다.

### Step 2 — Java 계층 + 스텁 (C3 충족)
Controller / Service / RuleEngine / InferenceStub / AuditMapper. **Python 없이** 동작.
> **게이트**: Python 컨테이너를 내린 상태에서 `curl -X POST localhost:8080/api/reviews/HRD-2026-04417/eligibility`가 스텁 응답을 반환하고 `ai_decision_log`에 행이 쌓인다. 이게 **DoD 3번**이다.

### Step 3 — Python 계층
FastAPI 엔드포인트, RAG(임베딩+Reranking), Cypher 질의, Critic 검증. 모델은 목 또는 로컬 소형모델(C1 — 외부 API 금지).
> **게이트**: `curl -X POST localhost:8443/v1/eligibility` 직접 호출이 §6.2 스키마에 맞는 응답을 낸다. citations가 비어 있지 않다.

### Step 4 — 계층 결선
`InferenceClient`를 스텁에서 실제 클라이언트로 전환. 타임아웃·서킷브레이커·응답 검증.
> **게이트**: Java → Python 왕복이 성공하고, Python을 죽이면 서킷이 열려 Java가 graceful degradation한다(에러 500이 아니라 "AI 일시 불가" 응답).

### Step 5 — TypeScript 화면
3분할 화면. 근거 클릭 → 증빙 원문 하이라이트. 심사관 확정 액션. Vite 빌드 산출물이 `egov/src/main/webapp/static`으로 들어감.
> **게이트**: 브라우저에서 전 과정 왕복 완주. **DoD 2번**. 그리고 Java WAR 하나로 화면까지 서빙된다.

### Step 6 — README + 검증
DoD 5개 각각의 재현 절차를 문서화.

---

## 9. 수용 기준 체크리스트

제출 전 스스로 검사하라. 각 항목에 **어떻게 확인했는지** 한 줄씩 적어서 보고하라.

**기능**
- [ ] `docker compose up` 단일 명령으로 전체 기동
- [ ] 심사 1건 화면 왕복 완주 (판정·신뢰도·근거 렌더)
- [ ] 근거 클릭 시 증빙 원문의 해당 위치가 하이라이트됨
- [ ] 심사관 확정 3버튼(적격/보완요구/부적격) 동작, AI 제안과 다른 선택 가능
- [ ] 규칙기반 선판정 경로가 AI를 호출하지 않고 반환 (법정교육 케이스)
- [ ] 화면에 "AI 추론 미수행" 상태가 구분 표시됨

**아키텍처**
- [ ] Python 계층 down 상태에서 Java 계층 단독 빌드·기동·테스트 성공 **(C3)**
- [ ] Python 계층 down 시 서킷 오픈 → graceful degradation
- [ ] Vite 산출물이 eGov WAR에 편입되어 배포 단위가 1개
- [ ] 화면 코드가 Python 계층을 직접 호출하지 않음 (항상 Java 경유)

**컴플라이언스**
- [ ] 외부 네트워크 호출 0건 — `docker compose` 네트워크를 internal로 두고 검증 **(C1, C2)**
- [ ] AI 계층 요청 페이로드에 실명·주민번호·연락처 없음 **(C8)**
- [ ] `verdict`에 "부적격 확정"이 AI 응답으로 나오지 않음 **(C7)**
- [ ] `ai_decision_log`에 model_version·prompt_hash·citations 적재 **(C10)**
- [ ] 지식그래프 조회가 Cypher로 작성됨 **(C9)**

**접근성 (C4)**
- [ ] 색 대비 4.5:1 이상 (판정 색 3종 전부 측정값 기재)
- [ ] 모든 폼 요소에 `label for` 연결
- [ ] 판정 결과 영역에 `aria-live="polite"`
- [ ] 키보드만으로 목록 선택 → 판정 실행 → 확정까지 도달 가능
- [ ] 포커스 가시성 있음 (`outline: none` 없음)

---

## 10. 알려진 함정

1. **전자정부 표준프레임워크 버전 함정** — 4.x는 Spring 5 기반, Java 8/11 전제인 경우가 많다. Java 17로 갈 거면 표준프레임워크 4.2 이상인지 먼저 확인하고, 안 되면 Java 11로 낮춰라. **버전을 낮추는 건 허용, 표준프레임워크를 빼는 건 불가.**

2. **`$.load` 방식 SPA의 재현 금지** — 기존 프로토타입은 jQuery `$.load`로 화면을 갈아끼우는데, 히스토리·북마크·접근성이 전부 깨진다(전문가검증 #8). 신규 화면은 정상적인 라우팅을 쓴다.

3. **신뢰도 스케일 혼용** — 0~1과 0~100을 섞으면 반드시 사고 난다. **API·DB는 0~1 고정**, 화면 표시할 때만 백분율로 변환.

4. **AI 응답을 그대로 신뢰하지 마라** — Java 계층에서 `citations` 비어있음 / `verdict` 화이트리스트 위반 / 스키마 불일치를 반드시 검증하고 거부한다. 이게 프롬프트 인젝션 방어선이기도 하다(SER-011).

5. **"AI가 판정했다"는 UI 표현 금지** — 화면 문구는 "AI 심사 결과", "AI 제안"이다. 확정 주체는 항상 심사관. 공공기관 심사위원이 가장 민감하게 보는 지점이다(C7).

6. **폐쇄망 제약을 개발 편의로 깨지 마라** — `pip install`, `npm install`은 빌드 타임이라 괜찮지만, **런타임에 외부를 때리는 코드**(모델 API, 폰트 CDN, 텔레메트리)는 전부 금지. Docker 네트워크를 `internal: true`로 두고 개발하면 실수로 새는 걸 막을 수 있다.

7. **시드 데이터는 실제처럼, 그러나 가짜로** — 기관명은 `○○테크놀로지(주)`, 인명은 `김○○` 형태. 실존 기관·실명 사용 금지.

---

## 11. 보고 형식

작업 완료 시 아래를 제출하라.

1. **DoD 5개 각각의 통과 여부** + 재현 명령어
2. **§9 체크리스트 전 항목** + 확인 방법 한 줄씩
3. **깨진 것 / 못 한 것** — 숨기지 말고 명시. 부분 완성이 조용한 실패보다 낫다.
4. **설계 변경 사항** — 이 문서와 다르게 구현한 부분이 있으면 무엇을 왜 바꿨는지
5. **후속 권장** — MVP 이후 제안설명회까지 보강하면 좋을 것

### 에스컬레이션 기준 (멈추고 물어라)

- §3 절대 제약(C1~C10) 중 하나를 지킬 수 없는 상황이 발생했을 때
- 전자정부 표준프레임워크 도입 자체가 기술적으로 막혔을 때
- §6 계층 간 계약을 바꿔야 한다고 판단될 때
- 작업량이 스코프 대비 3배 이상으로 보일 때

그 외에는 판단해서 진행하고 §11-4에 기록하라.

---

## 12. 이 MVP가 최종적으로 쓰이는 곳

동기부여용으로 적어둔다. 이건 습작이 아니다.

| 용도 | 배점 | 비고 |
|---|---|---|
| 제안서 Ⅱ-1 목표시스템 구성도 | 4점 | 사업 이해도 |
| 제안서 Ⅲ-5 제약사항 대응 | **3점** | 조항 충돌 인지 → 대응. 경쟁사 대부분이 놓칠 지점 |
| 제안서 Ⅳ-3 인터페이스 요구사항 | **5점** | 시스템 I/F 장단점 분석 + 사용자 I/F |
| 제안설명회 시연 | **10점 항목의 백본** | Ⅳ-2 언어모델 성능·품질 — 유일하게 실물 시연이 걸린 항목 |

기술평가 90점 중 협상적격 커트라인은 **76.5점(85%)**이다. 위 항목들이 그 안에 들어 있다.
