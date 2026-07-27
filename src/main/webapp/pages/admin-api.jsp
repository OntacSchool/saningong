<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-019 생성형 AI API 기능 : API 조회/키관리/성능모니터링/Swagger/오류로그
     [Track D] AI 감사로그 요약 · 3초 초과 비율 배지 · API 보안 인증 배지 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>시스템 관리</span><span>생성형 AI API</span></div>

  <div class="page-head">
    <div>
      <h2>생성형 AI API 관리 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-019 · API 조회·키 관리·테스트·성능 모니터링·Swagger 문서 포털</div>
    </div>
    <div class="actions">
      <button class="btn sm">API 등록</button>
      <button class="btn sm">API 키 발급</button>
      <button class="btn primary sm">API 문서 포털</button>
    </div>
  </div>

  <!-- API 보안 인증 배지 -->
  <div style="display:flex;gap:10px;flex-wrap:wrap;margin-bottom:14px">
    <div class="cert-badge">
      <span class="cb-icon"><span class="icon icon-check" aria-hidden="true"></span></span>
      <span class="cb-text"><span class="cb-title">API 보안 컴플라이언스 준수</span><span class="cb-sub">mTLS · OAuth2 · Rate-Limit · 감사로그 연동</span></span>
    </div>
  </div>

  <!-- 성능 모니터링 -->
  <div class="grid cols-4">
    <div class="stat ok"><div class="label">평균 응답시간</div><div class="value">842<span style="font-size:14px">ms</span></div><div class="sub">전일 대비 12% 감소</div></div>
    <div class="stat"><div class="label">TPS</div><div class="value">128</div><div class="sub">초당 트랜잭션</div></div>
    <div class="stat warn"><div class="label">오류율</div><div class="value">0.42<span style="font-size:14px">%</span></div><div class="sub">p95 기준 임계 0.5%</div></div>
    <div class="stat"><div class="label">p95 / p99</div><div class="value">1.9 / 3.4<span style="font-size:14px">s</span></div><div class="sub">백분위 응답시간</div></div>
    <div class="stat bad"><div class="label">3초 초과 요청</div><div class="value">1.8<span style="font-size:14px">%</span></div><div class="sub">목표 1% 미만 · 임계 초과</div><div style="margin-top:4px"><span class="badge bad"><span class="icon icon-warn" aria-hidden="true"></span> 임계 초과</span></div></div>
  </div>

  <!-- AI API 호출 감사로그 요약 -->
  <div class="panel" style="margin-top:16px">
    <div class="p-head">AI API 호출 감사로그 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="grid cols-3" style="gap:12px">
        <div class="stat"><div class="label">금일 호출 건수</div><div class="value">8,427</div><div class="sub">2026-07-25 누적</div></div>
        <div class="stat ok"><div class="label">평균 응답시간</div><div class="value">842<span style="font-size:14px">ms</span></div><div class="sub">AI API 전체 평균</div></div>
        <div class="stat bad"><div class="label">오류 건수</div><div class="value">12</div><div class="sub">오류율 0.14% · 전일 18건</div></div>
      </div>
      <div class="flex" style="margin-top:12px;gap:8px">
        <a class="btn primary sm" href="admin-log.jsp">AI 감사로그 상세 보기</a>
        <button class="btn sm">오류 로그 필터</button>
        <span class="txt-muted" style="font-size:12px">민감정보는 해시만 기록 (평문 미저장) · 보관 1년</span>
      </div>
    </div>
  </div>

  <div class="tabs">
    <a class="active" data-tab="list">API 목록</a>
    <a data-tab="keys">API 키 관리</a>
    <a data-tab="swagger">Swagger (Try it out)</a>
    <a data-tab="errlog">오류 로그</a>
  </div>

  <!-- API 목록 -->
  <div class="panel" data-panel="list">
    <div class="p-head">API 목록 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>등록된 AI API 목록 — API명, 버전, 엔드포인트, 카테고리, 상태, 작업</caption>
        <thead><tr><th scope="col">API명</th><th scope="col">버전</th><th scope="col">엔드포인트</th><th scope="col">카테고리</th><th scope="col">상태</th><th scope="col">작업</th></tr></thead>
        <tbody>
          <tr><td><b>RAG 질의응답</b></td><td>v1</td><td class="nowrap">POST /api/v1/rag/query</td><td><span class="tag">LLM</span></td><td><span class="badge ok">운영</span></td><td><button class="btn ghost sm">테스트</button> <button class="btn sm">문서</button></td></tr>
          <tr><td><b>과정 분류 추천</b></td><td>v1</td><td class="nowrap">POST /api/v1/classify/course</td><td><span class="tag">LLM</span></td><td><span class="badge ok">운영</span></td><td><button class="btn ghost sm">테스트</button> <button class="btn sm">문서</button></td></tr>
          <tr><td><b>출석부 서명 검증</b></td><td>v1</td><td class="nowrap">POST /api/v1/vlm/attendance</td><td><span class="tag">VLM</span></td><td><span class="badge ok">운영</span></td><td><button class="btn ghost sm">테스트</button> <button class="btn sm">문서</button></td></tr>
          <tr><td><b>임베딩 생성</b></td><td>v2</td><td class="nowrap">POST /api/v1/embed</td><td><span class="tag">Embedding</span></td><td><span class="badge ok">운영</span></td><td><button class="btn ghost sm">테스트</button> <button class="btn sm">문서</button></td></tr>
          <tr><td><b>온톨로지 추론</b></td><td>v0.9-beta</td><td class="nowrap">POST /api/v1/ontology/reason</td><td><span class="tag">LLM+KG</span></td><td><span class="badge warn">베타</span></td><td><button class="btn ghost sm">테스트</button> <button class="btn sm">문서</button></td></tr>
          <tr><td><b>문서 요약</b></td><td>v1</td><td class="nowrap">POST /api/v1/summarize</td><td><span class="tag">LLM</span></td><td><span class="badge bad">장애</span></td><td><button class="btn ghost sm">테스트</button> <button class="btn sm">문서</button></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- API 키 관리 -->
  <div class="panel" data-panel="keys" style="display:none">
      <div class="p-head">API 키 관리</div>
      <div class="p-body">
        <div class="flex between" style="margin-bottom:10px">
          <span class="txt-muted" style="font-size:12px">활성 키 4건</span>
          <div class="flex"><button class="btn primary sm">생성</button><button class="btn sm">갱신</button></div>
        </div>
        <table class="tbl">
          <caption>발급된 API 키 목록</caption>
          <thead><tr><th scope="col">키 이름</th><th scope="col">권한</th><th scope="col">사용량 제한</th><th scope="col">상태</th><th scope="col"></th></tr></thead>
          <tbody>
            <tr><td class="nowrap">prod-rag-key</td><td><span class="tag">rag:query</span></td><td class="num">10,000/day</td><td><span class="badge ok">활성</span></td><td><button class="btn ghost sm">삭제</button></td></tr>
            <tr><td class="nowrap">prod-classify-key</td><td><span class="tag">classify:*</span></td><td class="num">5,000/day</td><td><span class="badge ok">활성</span></td><td><button class="btn ghost sm">삭제</button></td></tr>
            <tr><td class="nowrap">dev-test-key</td><td><span class="tag">*:*</span></td><td class="num">1,000/day</td><td><span class="badge warn">제한</span></td><td><button class="btn ghost sm">삭제</button></td></tr>
            <tr><td class="nowrap">partner-readonly</td><td><span class="tag">embed:read</span></td><td class="num">50,000/day</td><td><span class="badge ok">활성</span></td><td><button class="btn ghost sm">삭제</button></td></tr>
          </tbody>
        </table>
      </div>
    </div>

  <!-- Swagger 모방 -->
  <div class="panel" data-panel="swagger" style="display:none">
      <div class="p-head">Swagger · Try it out <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="flex" style="margin-bottom:8px">
          <span class="badge ok">POST</span>
          <code style="font-size:12px;background:#eef1f5;padding:3px 8px;border-radius:4px">/api/v1/rag/query</code>
        </div>
        <div class="txt-muted" style="font-size:12px;margin-bottom:4px">파라미터</div>
        <div class="fld"><label for="tryQ">question</label><input type="text" id="tryQ" value="법정훈련 구분 기준?" /></div>
        <div class="fld"><label for="tryK">top_k</label><input type="text" id="tryK" value="3" /></div>
        <div class="flex"><button class="btn primary sm" id="tryBtn">Try it out</button><button class="btn sm">초기화</button></div>
        <div id="tryResp" style="display:none;margin-top:10px">
          <div class="txt-muted" style="font-size:12px;margin-bottom:4px">응답 (200 OK · 842ms)</div>
<pre style="background:#1e293b;color:#e2e8f0;padding:12px;border-radius:6px;font-size:12px;overflow:auto;max-height:260px">{
  "answer": "직업능력개발훈련은 법정훈련과 법정외훈련으로 구분됩니다...",
  "sources": [
    { "doc": "직업능력개발사업법 시행규칙 제13조", "page": 13 },
    { "doc": "과정심사 매뉴얼", "page": 42 }
  ],
  "confidence": 0.92,
  "model": "HRD-LLM-70B-v1.2",
  "latency_ms": 842
}</pre>
        </div>
      </div>
    </div>

  <!-- 오류 로그 -->
  <div class="panel" data-panel="errlog" style="display:none">
    <div class="p-head">API 오류 로그 (최근)</div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>최근 API 오류 이력</caption>
        <thead><tr><th scope="col">일시</th><th scope="col">API</th><th scope="col">상태코드</th><th scope="col">오류 메시지</th><th scope="col">클라이언트</th></tr></thead>
        <tbody>
          <tr><td class="nowrap">2026-07-25 14:21:08</td><td>/api/v1/summarize</td><td class="bad">500</td><td>모델 타임아웃 (30s 초과)</td><td>10.20.3.4</td></tr>
          <tr><td class="nowrap">2026-07-25 13:55:41</td><td>/api/v1/rag/query</td><td class="warn">429</td><td>사용량 제한 초과 (dev-test-key)</td><td>10.20.3.18</td></tr>
          <tr><td class="nowrap">2026-07-25 11:02:19</td><td>/api/v1/vlm/attendance</td><td class="bad">502</td><td>VLM 추론 서버 응답 없음</td><td>10.20.3.4</td></tr>
          <tr><td class="nowrap">2026-07-25 09:30:55</td><td>/api/v1/embed</td><td class="warn">400</td><td>입력 텍스트 길이 초과 (8,192 token)</td><td>10.20.3.22</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<script>
(function(){
  $('#tryBtn').on('click', function(){
    var $r = $('#tryResp');
    if($r.is(':visible')){ $r.slideUp(120); $(this).text('Try it out'); }
    else { $r.slideDown(120); $(this).text('응답 숨기기'); }
  });
})();
</script>
