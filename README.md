# 직업훈련 AI 심사평가시스템 — 샘플 프로토타입

한국산업인력공단(산인공) **직업훈련 AI 심사평가시스템 구축 사업** RFP 기반
jQuery + JSP 샘플 프로토타입 (전자정부표준프레임워크 스타일)

## 개요

RFP(제안요청서)의 23개 기능요구사항(SFR) 중 핵심 심사업무 화면을 프로토타입으로 구현한
샘플입니다. AI 판단결과·근거·신뢰도를 직관적으로 보여주는 UI/UX 패턴과
AI-전문가 협업 체계(AI 보조 + 담당자 최종 판단)를 시각화합니다.

## 기술 스택

- **Frontend**: HTML5/CSS3 (웹표준 W3C), jQuery 3.7.1, 반응형 웹
- **Server**: JSP (전자정부표준프레임워크 호환 구조)
- **웹접근성**: KWCAG 준수 (skip nav, 시맨틱 마크업, 하이라이트)

## 폴더 구조

```
99. 프로토-샘플/
└── src/main/webapp/
    ├── index.jsp              # 로그인 페이지 (공단 SSO 모방)
    ├── main.jsp               # 앱 셸 (헤더 + 사이드바 + 콘텐츠 호스트)
    ├── css/common.css         # 공통 디자인 시스템
    ├── js/common.js           # 공통 JS (AI 고지 팝업, 챗봇 KB, 게이지)
    └── pages/                 # 개별 화면 (jQuery $.load로 동적 로드)
        ├── dashboard.jsp          # 심사 현황 대시보드
        ├── course-basic.jsp       # SFR-003 과정심사 기본정보 확인
        ├── course-classify.jsp    # SFR-004 과정 구분 분류 ★참조 패턴
        ├── trainee.jsp            # SFR-005 훈련대상 적정성 판단
        ├── ncs.jsp                # SFR-006 NCS 직종 분류 (지식그래프 시각화)
        ├── job-relevance.jsp      # SFR-007 해당 직무 관련성 판단
        ├── infra.jsp              # SFR-008 인프라 적정성 (VLM 증빙 뷰어)
        ├── capacity.jsp           # SFR-009 훈련시간·정원 요건
        ├── doc-analysis.jsp       # SFR-010 문서 분석·품질 판별
        ├── report.jsp             # SFR-011 훈련 실시신고 통합
        ├── completion.jsp         # SFR-012 수료보고·비용지급 (서명 탐지)
        ├── attendance.jsp         # SFR-013 출결 관리
        ├── chatbot.jsp            # SFR-002 AI 챗봇 (RAG, 작동 데모)
        ├── ontology.jsp           # SFR-020 온톨로지-LLM 지식추론
        ├── admin-model.jsp        # SFR-015 AI 모델 관리
        ├── admin-api.jsp          # SFR-019 AI API 관리 (Swagger 모방)
        └── admin-log.jsp          # SFR-001 접속·활동 로그
```

## 실행 방법

JSP 컨테이너(Tomcat 등) 없이도 정적 미리보기 가능 — `index.jsp`의 JSP 디렉티브는
첫 줄만 있으므로, 파일명을 `.html`로 변경하거나 Tomcat에 배포하면 됩니다.

### Tomcat 배포 (권장)

1. Tomcat 9 설치
2. `webapps/ROOT` 내용을 본 프로젝트의 `src/main/webapp/` 내용으로 교체
3. Tomcat 기동 후 http://localhost:8080 접속

### 빠른 미리보기 (JSP 디렉티브 무시)

```powershell
# webapp 폴더에서 Python 정적 서버
python -m http.server 8000 --bind 127.0.0.1
# 브라우저에서 http://localhost:8000/index.jsp 열기
# (JSP 디렉티브는 주석으로 보이지만 동작에는 지장 없음)
```

## 주요 UI 패턴

| 패턴 | 설명 | RFP 연계 |
|------|------|----------|
| **AI 신뢰도 게이지** | 0~100점 색상 게이지 (60 미만=적색) | SFR-004 등 공통 |
| **AI 생성 라벨** | `✦ AI 생성` 배지 (모든 AI 결과에 표시) | SFR-022 |
| **AI 고지 팝업** | 최초 사용 시 인공지능 운용 사전 고지 | SFR-021 |
| **XAI 설명 박스** | 판단 요인 + RAG 출처 문서 연결 | SFR-023 |
| **판정 카드** | 적합(녹)/확인필요(황)/부적합(적) verdict | SFR 공통 |
| **하이라이트** | 주의=노랑 / 부적합=빨강 인라인 표시 | SFR-005/008/012 |
| **담당자 최종 확인** | AI 판정 수용/번복 + 의견 입력 | PMR-013 AI 관리감독 |
| **근거 문서 제시** | RAG 출처(규정명/조항/페이지) 표시 | SFR-002/023 |

## 화면 목록 (17개)

### 심사 업무 (12)
1. 대시보드 — 심사 현황 통계
2. 과정심사 기본정보 (SFR-003)
3. 과정 구분 분류 (SFR-004) ★참조 패턴
4. 훈련대상 적정성 (SFR-005)
5. NCS 직종 분류 (SFR-006)
6. 해당 직무 관련성 (SFR-007)
7. 인프라 적정성 (SFR-008)
8. 훈련시간·정원 요건 (SFR-009)
9. 문서 분석·품질 판별 (SFR-010)
10. 훈련 실시신고 통합 (SFR-011)
11. 수료보고·비용지급 (SFR-012)
12. 출결 관리 (SFR-013)

### AI 서비스 (2)
13. AI 챗봇 RAG (SFR-002) — 작동 데모
14. 온톨로지-LLM 지식추론 (SFR-020)

### 관리자 (3)
15. AI 모델 관리 (SFR-015)
16. AI API 관리 (SFR-019)
17. 접속·활동 로그 (SFR-001)

## 비고

- 본 프로토타입은 UI/UX 패턴 검증용 샘플로, 실제 AI 추론·DB 연동은 포함하지 않습니다.
- 모든 데이터는 샘플(Mock) 데이터입니다.
- RFP: `0. 공고/산인공 RFP.pdf`
