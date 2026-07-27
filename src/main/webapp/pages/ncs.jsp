<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-006 NCS 직종 분류 : NLP/LLM 핵심용어 추출·벡터유사도 NCS 추천·온톨로지 지식그래프 시각화·정합성 분석 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>심사 업무</span><span>NCS 직종 분류</span></div>

  <div class="page-head">
    <div>
      <h2>NCS 직종 분류 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-006 · 훈련목표/내용/교과목 핵심용어 추출(NLP+LLM) → NCS 벡터 DB 유사도 분석 → 최적 NCS 세분류 추천·지식그래프 시각화</div>
    </div>
    <div class="actions">
      <button class="btn sm reanalyze">↻ AI 재분석</button>
      <button class="btn sm">📄 리포트 PDF</button>
      <button class="btn primary sm">심사 의견 저장</button>
    </div>
  </div>

  <div class="ai-notice"><b>✦ AI NCS 매칭</b> NCS 분류체계 벡터 DB와 훈련내용을 유사도 분석한 추천 결과입니다. 최종 NCS 분류는 심사 담당자가 확인합니다.</div>

  <!-- 심사 대상 요약 -->
  <div class="panel">
    <div class="p-head">심사 대상 과정</div>
    <div class="p-body">
      <div class="grid cols-3">
        <div><div class="txt-muted xs">과정명</div><div style="font-weight:600;margin-top:2px">스마트제조 PLC운용 자동화 실무</div></div>
        <div><div class="txt-muted xs">훈련기관</div><div style="font-weight:600;margin-top:2px">(주)테크엔 직업훈련원</div></div>
        <div><div class="txt-muted xs">기관 입력 NCS</div><div style="margin-top:2px"><span class="badge neutral">20.0101.01 스마트제조 운용</span></div></div>
        <div><div class="txt-muted xs">총 훈련시간</div><div style="margin-top:2px">120시간 (20일)</div></div>
        <div><div class="txt-muted xs">교과목 수</div><div style="margin-top:2px">6과목</div></div>
        <div><div class="txt-muted xs">접수일</div><div style="margin-top:2px">2026-07-21</div></div>
      </div>
    </div>
  </div>

  <!-- 추출 키워드 + AI 추천 NCS -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">추출 핵심 키워드 (NLP·LLM) <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="model-meta" style="margin-bottom:12px">
          <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
          <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
          <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
          <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.1s</span></span>
          <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,512</span></span>
        </div>
        <div class="txt-muted xs" style="margin-bottom:6px">훈련목표·내용·교과목에서 추출</div>
        <div class="tag-list" style="margin-bottom:14px">
          <span class="kw">PLC</span><span class="kw">자동화</span><span class="kw">스마트제조</span>
          <span class="kw">제어시스템</span><span class="kw">산업용통신</span><span class="kw">FA</span>
          <span class="kw">센서</span><span class="kw">프로그래밍</span><span class="kw">HMI</span>
          <span class="kw">공정제어</span><span class="kw">데이터수집</span>
        </div>
        <div class="divider"></div>
        <div class="txt-muted xs" style="margin-bottom:6px">교과목별 키워드 매핑</div>
        <ul style="font-size:13px;line-height:1.9;padding-left:18px">
          <li>PLC 프로그래밍 실무 → PLC, 프로그래밍, 제어시스템</li>
          <li>스마트팩토리 개론 → 스마트제조, 데이터수집, HMI</li>
          <li>산업용통신 네트워크 → 산업용통신, FA, 센서</li>
          <li>자동화 시스템 설계 → 자동화, 공정제어</li>
        </ul>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">AI 추천 NCS 세분류 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="model-meta" style="margin-bottom:12px">
          <span class="mm-item"><span class="mm-label">검색 청크</span><span class="mm-value">5개</span></span>
          <span class="mm-item"><span class="mm-label">상위 유사도</span><span class="mm-value">0.88</span></span>
          <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
          <span class="mm-item"><span class="mm-label">컨텍스트</span><span class="mm-value">1,820 토큰</span></span>
        </div>
        <div class="verdict ok" style="margin-bottom:14px">
          <div>
            <div class="txt-muted xs">1순위 추천 NCS</div>
            <div class="v-label">20.0101.01 스마트제조 운용</div>
            <div style="font-size:12px;color:var(--muted);margin-top:2px">대분류: 기계 · 중분류: 스마트제조 · 소분류: 스마트팩토리운용</div>
          </div>
          <div style="margin-left:auto"><span class="badge ok">적합</span></div>
        </div>

        <div class="gauge">
          <div class="txt-muted xs" style="margin-bottom:4px">NCS 매칭 점수 (일치율)</div>
          <div class="bar"><i style="width:88%"></i></div>
          <div class="score"><span>0%</span><b>88%</b><span>100%</span></div>
        </div>

        <div class="divider"></div>
        <div class="txt-muted xs" style="margin-bottom:6px">추천 후보 (Top 3)</div>
        <table class="tbl">
          <caption>NCS 추천 후보 순위·코드·명·점수 표</caption>
          <thead><tr><th>순위</th><th>NCS 코드·명</th><th>점수</th></tr></thead>
          <tbody>
            <tr><td>1</td><td>20.0101.01 스마트제조 운용</td><td class="num ok">88%</td></tr>
            <tr><td>2</td><td>20.0101.02 스마트제조 시스템 구축</td><td class="num">81%</td></tr>
            <tr><td>3</td><td>17.0202.01 PLC 프로그래밍</td><td class="num">76%</td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 근거: 키워드/능력단위 매핑 -->
  <div class="panel">
    <div class="p-head">추천 근거 — 키워드·능력단위 매핑 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>추출 키워드와 NCS 능력단위 매핑 및 매칭점수 표</caption>
        <thead><tr><th>추출 키워드</th><th>NCS 능력단위</th><th>능력단위명</th><th>매칭점수</th></tr></thead>
        <tbody>
          <tr><td>스마트제조, 데이터수집</td><td>20.0101.01-1</td><td>스마트제조 시스템 운용</td><td class="num ok">0.94</td></tr>
          <tr><td>PLC, 제어시스템</td><td>20.0101.01-2</td><td>공정 자동화 제어</td><td class="num ok">0.91</td></tr>
          <tr><td>HMI, 프로그래밍</td><td>20.0101.01-3</td><td>제어 프로그램 작성</td><td class="num">0.85</td></tr>
          <tr><td>산업용통신, 센서</td><td>20.0101.01-4</td><td>산업용 통신망 구축</td><td class="num">0.83</td></tr>
          <tr><td>자동화, 공정제어</td><td>20.0101.01-5</td><td>공정 데이터 분석</td><td class="num">0.79</td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- 온톨로지 지식그래프 시각화 -->
  <div class="panel">
    <div class="p-head">온톨로지 지식그래프 — 관련 직종 관계 시각화 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <style>
        .ncs-graph{font-size:12px}
        .ncs-graph .lvl{display:flex;gap:10px;flex-wrap:wrap;margin-bottom:6px}
        .ncs-graph .node{border:1px solid var(--line);border-radius:5px;padding:6px 10px;background:#fff;min-width:120px;cursor:pointer;transition:box-shadow .15s,transform .1s}
        .ncs-graph .node:hover{box-shadow:0 0 0 2px var(--ai);transform:translateY(-1px)}
        .ncs-graph .node.dim{color:var(--muted);background:#f7f9fc}
        .ncs-graph .node.hit{border-color:var(--gov-blue);background:var(--gov-blue-light);font-weight:600;color:var(--gov-blue)}
        .ncs-graph .node.rec{border-color:var(--ok);background:var(--ok-bg);color:var(--ok);font-weight:700;box-shadow:0 0 0 2px #bfe6cf}
        .ncs-graph .branch{border-left:2px dashed var(--line);margin:4px 0 4px 12px;padding-left:14px}
        .ncs-graph .rel{display:inline-block;font-size:11px;color:var(--ai);background:var(--ai-bg);border:1px solid #cdb8f5;border-radius:10px;padding:1px 7px;margin-left:6px}
        .ncs-graph .legend{font-size:11px;color:var(--muted);margin-top:10px}
        .ncs-graph .related{display:flex;gap:8px;flex-wrap:wrap;margin-top:10px}
        .ncs-graph .related .node{border-style:dashed}
      </style>
      <div class="ncs-graph">
        <!-- 대분류 -->
        <div class="lvl">
          <div class="node dim">14 자연·생명</div>
          <div class="node dim">17 공학</div>
          <div class="node hit">20 기계<span class="rel">현재 직군</span></div>
          <div class="node dim">22 보건·의료</div>
        </div>

        <!-- 중분류 (기계 진행) -->
        <div class="branch">
          <div class="txt-muted" style="font-size:11px;margin-bottom:4px">기계 > 중분류</div>
          <div class="lvl">
            <div class="node dim">기계가공</div>
            <div class="node hit">스마트제조<span class="rel">추천 경로</span></div>
            <div class="node dim">기계설계</div>
          </div>

          <!-- 소분류 -->
          <div class="branch">
            <div class="txt-muted" style="font-size:11px;margin-bottom:4px">스마트제조 > 소분류</div>
            <div class="lvl">
              <div class="node dim">스마트팩토리구축</div>
              <div class="node hit">스마트팩토리운용</div>
            </div>

            <!-- 세분류 -->
            <div class="branch">
              <div class="txt-muted" style="font-size:11px;margin-bottom:4px">스마트팩토리운용 > 세분류</div>
              <div class="lvl">
                <div class="node rec">20.0101.01 스마트제조 운용<span class="rel" style="color:var(--ok);background:var(--ok-bg);border-color:#bfe6cf">추천</span></div>
                <div class="node dim">20.0101.02 스마트제조 시스템 구축</div>
              </div>
            </div>
          </div>
        </div>

        <div class="divider" style="margin:14px 0"></div>
        <div class="txt-muted xs" style="margin-bottom:6px">관련 직종 (온톨로지 관계 엣지)</div>
        <div class="related">
          <div class="node">17.0202.01 PLC 프로그래밍<span class="rel">유사</span></div>
          <div class="node">20.0101.02 스마트제조 시스템 구축<span class="rel">상위</span></div>
          <div class="node">20.0102.01 스마트팩토리 데이터 분석<span class="rel">인접</span></div>
          <div class="node">17.0201.01 자동화설비 운용<span class="rel">유사</span></div>
        </div>
        <div class="legend">범례: <span style="color:var(--gov-blue)">파란색</span>=추천 경로 · <span style="color:var(--ok)">초록강조</span>=최종 추천 세분류 · 점선=관련 직종 엣지</div>
      </div>
    </div>
  </div>

  <!-- 입력 NCS vs AI 추천 비교 -->
  <div class="panel">
    <div class="p-head">입력 NCS vs AI 추천 NCS 정합성 분석 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>기관 입력 NCS와 AI 추천 NCS 항목별 정합성 분석 표</caption>
        <thead><tr><th>항목</th><th>기관 입력</th><th>AI 추천</th><th>정합성</th></tr></thead>
        <tbody>
          <tr><td>NCS 세분류 코드</td><td>20.0101.01</td><td>20.0101.01</td><td><span class="badge ok">일치</span></td></tr>
          <tr><td>NCS 명</td><td>스마트제조 운용</td><td>스마트제조 운용</td><td><span class="badge ok">일치</span></td></tr>
          <tr><td>대분류</td><td>기계</td><td>기계</td><td><span class="badge ok">일치</span></td></tr>
          <tr><td>중분류</td><td>스마트제조</td><td>스마트제조</td><td><span class="badge ok">일치</span></td></tr>
          <tr><td>키워드 커버율</td><td>—</td><td>9/11 (82%)</td><td><span class="badge ok">양호</span></td></tr>
          <tr><td>능력단위 매칭</td><td>3개</td><td>5개</td><td><span class="badge warn">확인필요</span></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- 사례 비교 스플릿 뷰 (P1-5) -->
  <div class="panel">
    <div class="p-head">사례 비교 스플릿 뷰 — 현재 건 vs 유사 NCS 사례 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:12px">
        <span class="mm-item"><span class="mm-label">검색 청크</span><span class="mm-value">5개</span></span>
        <span class="mm-item"><span class="mm-label">상위 유사도</span><span class="mm-value">0.91</span></span>
        <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
        <span class="mm-item"><span class="mm-label">컨텍스트</span><span class="mm-value">2,048 토큰</span></span>
      </div>
      <div class="case-split">
        <div class="case-card current">
          <div class="cc-head">스마트제조 PLC운용 자동화 실무</div>
          <div class="cc-meta"><span class="kw">PLC</span><span class="kw">스마트제조</span><span class="kw">자동화</span></div>
          <div class="cc-stat">NCS <b>20.0101.01</b> · 매칭 <b>88%</b></div>
          <div class="cc-stat">판정 <b style="color:var(--ok)">적합</b></div>
          <div class="cc-diff">현재 심사 대상 건 (기준 케이스)</div>
        </div>
        <div class="case-card">
          <div class="cc-head">스마트팩토리 제어기술</div>
          <div class="cc-meta"><span class="kw">스마트제조</span><span class="kw">제어</span></div>
          <div class="cc-stat">NCS <b>20.0101.01</b> · 매칭 <b>0.91</b></div>
          <div class="cc-stat">판정 <b style="color:var(--ok)">적합</b></div>
          <div class="cc-diff">동일 세분류, 능력단위 5개 일치</div>
        </div>
        <div class="case-card">
          <div class="cc-head">PLC 프로그래밍 기초</div>
          <div class="cc-meta"><span class="kw">PLC</span><span class="kw">프로그래밍</span></div>
          <div class="cc-stat">NCS <b>17.0202.01</b> · 매칭 <b>0.76</b></div>
          <div class="cc-stat">판정 <b style="color:#a07a00">확인필요</b></div>
          <div class="cc-diff">인접 직종, 소분류 상이 → 분류 확인필요</div>
        </div>
        <div class="case-card">
          <div class="cc-head">사무자동화 오피스 실무</div>
          <div class="cc-meta"><span class="kw">오피스</span><span class="kw">문서</span></div>
          <div class="cc-stat">NCS <b>—</b> · 매칭 <b>0.42</b></div>
          <div class="cc-stat">판정 <b style="color:var(--bad)">부적합</b></div>
          <div class="cc-diff">NCS 매칭 낮음 → 기계 계열 아님</div>
        </div>
      </div>
    </div>
  </div>

  <!-- 적정성 판단 -->
  <div class="panel">
    <div class="p-head">NCS 분류 적정성 판단 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="verdict ok" style="margin-bottom:14px">
        <div>
          <div class="txt-muted xs">AI 종합 판정</div>
          <div class="v-label">적합 — 입력 NCS 분류 정확, 능력단위 매핑 보완 권장</div>
        </div>
        <div style="margin-left:auto"><span class="badge ok">적합</span></div>
      </div>
      <ul style="font-size:13px;line-height:1.9;padding-left:18px">
        <li>기관 입력 NCS(20.0101.01)와 AI 추천 NCS가 완전 일치</li>
        <li>매칭 점수 88%로 NCS 분류 적정성 높음</li>
        <li>입력 능력단위 3개보다 AI 매핑 5개가 훈련내용 더 정확 반영 — 능력단위 추가 권장</li>
      </ul>
    </div>
  </div>

  <!-- XAI 설명 -->
  <div class="panel">
    <div class="p-head">AI 결과 설명 (XAI) <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:10px">
        <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
        <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
        <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
        <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.1s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,512</span></span>
      </div>
      <div class="xai">
        <div class="x-title">왜 이 결과가 도출되었나요? <span class="ai-tag">AI 생성</span></div>
        <div class="xai-toggle" style="margin:6px 0">
          <button data-level="summary" aria-pressed="false">요약</button>
          <button data-level="detail" class="active" aria-pressed="true">상세</button>
          <button data-level="expert" aria-pressed="false">전문가</button>
        </div>
        <div class="xai-summary" style="display:none">
          <p style="font-size:13px;margin:6px 0">추출 키워드 9/11개가 NCS 20.0101.01(스마트제조 운용) 능력단위와 매핑되어 1순위로 추천되었습니다.</p>
        </div>
        <div class="xai-detail">
          <div class="factors">
            <div class="f">키워드 일치율<b>82%</b></div>
            <div class="f">능력단위 매칭<b>5/5</b></div>
            <div class="f">벡터유사도<b>0.88</b></div>
            <div class="f">온톨로지 깊이<b>4단계</b></div>
          </div>
          <p style="font-size:13px;margin:8px 0">훈련내용에서 추출된 핵심 키워드 11개 중 9개가 NCS 20.0101.01(스마트제조 운용)의 능력단위와 매핑되며, 벡터 유사도 0.88로 1순위 추천되었습니다. 온톨로지 지식그래프상 기계 > 스마트제조 경로와 일치합니다.</p>
          <div class="txt-muted xs" style="margin-bottom:4px">참조 규정·문서 (RAG 출처)</div>
          <ul class="src-list">
            <li>NCS 분류체계 DB (2024 개정, 직업능력개발원)</li>
            <li>NCS 능력단위 20.0101.01 (스마트제조 운용)</li>
            <li>과정심사 매뉴얼 p.74 (NCS 직종 분류 기준)</li>
          </ul>
        </div>
        <div class="xai-expert" style="display:none">
          <div class="txt-muted xs" style="margin-bottom:4px">어텐션 가중치 (Top 토큰)</div>
          <div class="tag-list" style="margin-bottom:10px">
            <span class="kw">스마트제조 0.22</span><span class="kw">PLC 0.17</span><span class="kw">자동화 0.14</span><span class="kw">제어 0.10</span>
          </div>
          <div class="txt-muted xs" style="margin-bottom:4px">프롬프트 발췌</div>
          <pre style="font-size:11px;background:#fff;border:1px solid var(--line);border-radius:4px;padding:8px;margin:0 0 10px;white-space:pre-wrap">[키워드] {추출키워드} → NCS 벡터DB 코사인 유사도 Top-K 검색. 온톨로지 경로(대/중/소/세) 검증.</pre>
          <div class="txt-muted xs" style="margin-bottom:4px">검색 점수 (RAG Top-3)</div>
          <ul class="src-list">
            <li>NCS 20.0101.01 청크 — 유사도 0.88 · 랭크 1</li>
            <li>NCS 20.0101.02 청크 — 유사도 0.81 · 랭크 2</li>
            <li>NCS 17.0202.01 청크 — 유사도 0.76 · 랭크 3</li>
          </ul>
        </div>
      </div>
      <div class="fb-wrap" style="margin-top:10px"></div>
    </div>
  </div>

  <!-- 담당자 최종 확인 -->
  <div class="panel">
    <div class="p-head">담당자 최종 확인</div>
    <div class="p-body">
      <div class="fld">
        <label for="finalVerdict">최종 판정</label>
        <div class="flex">
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictOk" value="ok" checked> 적합 (AI 판정 수용)</label>
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictWarn" value="warn"> 확인필요 (보완 요청)</label>
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictBad" value="bad"> 부적합</label>
        </div>
      </div>
      <div class="fld" style="align-items:flex-start">
        <label for="opinion" style="margin-top:4px">심사 의견</label>
        <div class="opinion-pad" style="flex:1">
          <div class="opinion-chips">
            <button type="button" class="chip" data-text="NCS 분류체계(2024 개정)에 의거">법령인용</button>
            <button type="button" class="chip" data-text="보완요청: 능력단위 매핑 보완">보완요청: 능력단위 매핑 보완</button>
            <button type="button" class="chip" data-text="AI 판정 수용">AI 판정 수용</button>
            <button type="button" class="chip" data-text="부적합: NCS 불일치">부적합: NCS 불일치</button>
          </div>
          <textarea id="opinion" rows="3" placeholder="AI 판정에 대한 담당자 의견을 입력하세요 (또는 위 칩을 클릭해 삽입)">입력 NCS와 AI 추천 일치. 능력단위 2개 추가 매핑 권장 안내.</textarea>
        </div>
      </div>
      <div class="flex">
        <button class="btn primary" id="saveBtn">저장</button>
        <button class="btn">취소</button>
        <span class="txt-muted xs">단축키: Alt+S 저장 · Alt+→ 다음 건 · Alt+1/2/3 판정</span>
        <span class="txt-muted xs" style="margin-left:auto">AI 판정은 보조 자료이며, 최종 결정은 심사 담당자가 수행합니다.</span>
      </div>
    </div>
  </div>
</div>

<script>
(function(){
  $('.xai').each(function(){ bindXaiToggle($(this)); });
  $('.fb-wrap').each(function(){ bindFeedback($(this)); });
  $('.opinion-chips .chip').on('click', function(){
    var t = $(this).data('text');
    var $ta = $($(this).closest('.opinion-pad').find('textarea'));
    var v = $ta.val();
    $ta.val(v ? v + ' ' + t : t).focus();
  });
  $('.reanalyze').on('click', function(){ var tm = latencyTimer(); tm.start(); setTimeout(tm.done, 1200); });
  // 지식그래프 노드 클릭 → 상세 토스트 (.node 는 DISPLAY/WIRED 에 없어 글로벌 레이어가 잡지 못함)
  $('.ncs-graph').on('click', '.node', function(e){
    var $n = $(this);
    var own = $.trim($n.clone().children().remove().end().text());
    var rel = $.trim($n.find('.rel').first().text());
    var $branch = $n.closest('.branch');
    var $related = $n.closest('.related');
    var lvl, kind;
    if($related.length){ lvl='관련 직종(온톨로지 엣지)'; kind = rel || '관련'; rel=''; }
    else if($branch.length){ lvl = $.trim($branch.find('.txt-muted').first().text()) || '분류'; kind = $n.hasClass('rec') ? '최종 추천 세분류' : $n.hasClass('hit') ? '추천 경로' : '참고'; }
    else { lvl = '대분류'; kind = $n.hasClass('hit') ? '현재 직군' : '참고'; }
    window.demoToast(own + ' · ' + lvl + (rel ? ' — ' + rel : '') + ' [' + kind + ']', $n.hasClass('rec') ? 'ok' : 'info');
  });
  shortcuts({
    s: function(){ $('#saveBtn').click(); },
    right: nextCase, left: prevCase,
    1: function(){ $('#verdictOk').prop('checked', true).trigger('change'); },
    2: function(){ $('#verdictWarn').prop('checked', true).trigger('change'); },
    3: function(){ $('#verdictBad').prop('checked', true).trigger('change'); }
  });
})();
</script>
