<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-018 문서 분석 및 RAG (구축·관리) : 파이프라인 시각화 · 코퍼스 · 청킹 · 임베딩 · 벡터DB · 검색평가 · 비식별화 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>데이터·품질</span><span>RAG 지식베이스 관리</span></div>

  <div class="page-head">
    <div>
      <h2>RAG 지식베이스 구축·관리 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-018 · 문서 수집→전처리→임베딩→벡터DB 적재→검색/재순위→LLM 응답 · 검색 품질 평가 · 비식별화</div>
    </div>
    <div class="actions">
      <div class="cert-badge">
        <span class="cb-icon" aria-hidden="true">✓</span>
        <span class="cb-text"><span class="cb-title">AI 신뢰성 인증</span><span class="cb-sub">유효기간 2026-12-31</span></span>
      </div>
      <button class="btn sm">＋ 문서 등록</button>
      <button class="btn primary sm">전체 재인덱싱</button>
    </div>
  </div>

  <!-- RAG 파이프라인 시각화 -->
  <div class="panel">
    <div class="p-head">RAG 파이프라인 시각화 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="flow-pipe">
        <div class="flow-node"><div class="fn-ico">📥</div><div class="fn-t">문서 수집</div><div class="fn-d">문서 247건</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">✂️</div><div class="fn-t">전처리/청킹</div><div class="fn-d">청크 3,842</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">🔢</div><div class="fn-t">임베딩</div><div class="fn-d">1024차원</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">🗃️</div><div class="fn-t">벡터DB 적재</div><div class="fn-d">3,842건</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">🔎</div><div class="fn-t">검색/재순위</div><div class="fn-d">Top-K=5</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node ai"><div class="fn-ico">🤖</div><div class="fn-t">LLM 응답</div><div class="fn-d">신뢰도 0.92</div></div>
      </div>
    </div>
  </div>

  <!-- 지식베이스 코퍼스 목록 -->
  <div class="panel">
    <div class="p-head">지식베이스 코퍼스 목록 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>RAG 지식베이스 등록 문서 목록</caption>
        <thead><tr><th>문서명</th><th>유형</th><th>페이지</th><th>청크수</th><th>임베딩 상태</th><th>마지막 인덱싱일</th><th>작업</th></tr></thead>
        <tbody>
          <tr><td>직업능력개발사업법 시행규칙</td><td><span class="badge neutral">규정</span></td><td class="num">48</td><td class="num">312</td><td><span class="badge ok">완료</span></td><td>2026-07-24</td><td><button class="btn sm">재인덱싱</button> <button class="btn ghost sm">삭제</button></td></tr>
          <tr><td>과정심사 매뉴얼</td><td><span class="badge neutral">매뉴얼</span></td><td class="num">124</td><td class="num">860</td><td><span class="badge ok">완료</span></td><td>2026-07-22</td><td><button class="btn sm">재인덱싱</button> <button class="btn ghost sm">삭제</button></td></tr>
          <tr><td>훈련실시신고 운영지침</td><td><span class="badge neutral">지침</span></td><td class="num">86</td><td class="num">540</td><td><span class="badge warn">진행중</span></td><td>2026-07-25</td><td><button class="btn sm">재인덱싱</button> <button class="btn ghost sm">삭제</button></td></tr>
          <tr><td>과정심사 FAQ</td><td><span class="badge neutral">FAQ</span></td><td class="num">22</td><td class="num">168</td><td><span class="badge ok">완료</span></td><td>2026-07-20</td><td><button class="btn sm">재인덱싱</button> <button class="btn ghost sm">삭제</button></td></tr>
          <tr><td>행정심판 판례집(2024)</td><td><span class="badge neutral">판례</span></td><td class="num">60</td><td class="num">420</td><td><span class="badge neutral">대기</span></td><td>—</td><td><button class="btn sm">재인덱싱</button> <button class="btn ghost sm">삭제</button></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <div class="grid cols-2">
    <!-- 청킹 설정 -->
    <div class="panel">
      <div class="p-head">청킹 설정</div>
      <div class="p-body">
        <div class="fld">
          <label for="chunkSize">청크 크기</label>
          <input type="number" id="chunkSize" value="512" style="width:120px" /> <span class="txt-muted" style="font-size:12px">tokens</span>
        </div>
        <div class="fld">
          <label for="chunkOverlap">오버랩</label>
          <input type="number" id="chunkOverlap" value="50" style="width:120px" /> <span class="txt-muted" style="font-size:12px">tokens</span>
        </div>
        <div class="fld">
          <label>청킹 방식</label>
          <label style="width:auto;font-size:13px;color:var(--text);font-weight:400"><input type="radio" name="chunkMethod" value="fixed" checked /> 고정크기</label>
          <label style="width:auto;font-size:13px;color:var(--text);font-weight:400"><input type="radio" name="chunkMethod" value="semantic" /> 의미단위</label>
          <label style="width:auto;font-size:13px;color:var(--text);font-weight:400"><input type="radio" name="chunkMethod" value="recursive" /> 재귀적</label>
        </div>
        <div class="fld">
          <label>메타데이터 필드</label>
          <span class="tag-list">
            <span class="kw">문서ID</span><span class="kw">페이지</span><span class="kw">섹션</span><span class="kw">순서</span>
          </span>
        </div>
        <div class="flex"><button class="btn primary sm">설정 저장</button><span class="txt-muted" style="font-size:12px">변경 시 전체 재청킹 필요</span></div>
      </div>
    </div>

    <!-- 임베딩 모델 정보 -->
    <div class="panel">
      <div class="p-head">임베딩 모델 정보 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div id="ragEmbedMeta"></div>
        <div class="divider"></div>
        <table class="tbl">
          <caption>임베딩 모델 상세 정보</caption>
          <tbody>
            <tr><th>모델명</th><td>HRD-Embed-1B v2.0</td></tr>
            <tr><th>차원</th><td>1,024</td></tr>
            <tr><th>컨텍스트</th><td>32K tokens</td></tr>
            <tr><th>사전학습</th><td>한국어 코퍼스 (법령·행정문서 특화)</td></tr>
            <tr><th>라이선스</th><td><span class="badge ok">상용가능</span></td></tr>
            <tr><th>KR-STS 점수</th><td class="ok">77.3</td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 벡터DB 컬렉션 뷰 -->
  <div class="panel">
    <div class="p-head">벡터DB 컬렉션 뷰</div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>벡터DB 컬렉션 목록</caption>
        <thead><tr><th>컬렉션명</th><th>청크수</th><th>차원</th><th>인덱스 타입</th><th>마지막 갱신일</th><th>작업</th></tr></thead>
        <tbody>
          <tr><td>규정DB</td><td class="num">312</td><td class="num">1024</td><td>HNSW (M=16, efC=200)</td><td>2026-07-24</td><td><button class="btn sm">재인덱싱</button></td></tr>
          <tr><td>매뉴얼DB</td><td class="num">860</td><td class="num">1024</td><td>HNSW (M=16, efC=200)</td><td>2026-07-22</td><td><button class="btn sm">재인덱싱</button></td></tr>
          <tr><td>지침DB</td><td class="num">540</td><td class="num">1024</td><td>HNSW (M=16, efC=200)</td><td>2026-07-25</td><td><button class="btn sm">재인덱싱</button></td></tr>
          <tr><td>FAQ</td><td class="num">168</td><td class="num">1024</td><td>HNSW (M=16, efC=200)</td><td>2026-07-20</td><td><button class="btn sm">재인덱싱</button></td></tr>
          <tr><td>판례</td><td class="num">420</td><td class="num">1024</td><td>HNSW (M=16, efC=200)</td><td>—</td><td><button class="btn sm">재인덱싱</button></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- 검색 품질 평가 -->
  <div class="panel">
    <div class="p-head">검색 품질 평가 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="grid cols-4">
        <div class="stat ok"><div class="label">Recall@5</div><div class="value">0.92</div><div class="sub">상위5 검색 적중률</div></div>
        <div class="stat ok"><div class="label">Precision@5</div><div class="value">0.87</div><div class="sub">상위5 정밀도</div></div>
        <div class="stat ok"><div class="label">MRR</div><div class="value">0.84</div><div class="sub">평균 역순위</div></div>
        <div class="stat ok"><div class="label">nDCG@10</div><div class="value">0.89</div><div class="sub">정규화 누적이득</div></div>
      </div>
      <div class="divider"></div>
      <div class="flex between">
        <span class="txt-muted" style="font-size:12px">평가 데이터셋: <b>HRD-QA-bench v1.2</b> · 평가일 2026-07-23 · 평가문항 320건</span>
        <button class="btn sm">📊 평가 재실행</button>
      </div>
    </div>
  </div>

  <!-- Top-K 검색 테스트 -->
  <div class="panel">
    <div class="p-head">Top-K 검색 테스트 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="fld">
        <label for="ragQuery">질의</label>
        <input type="text" id="ragQuery" value="법정훈련 구분 기준은?" style="flex:1;min-width:0" />
        <button class="btn primary sm" id="ragSearchBtn">🔎 검색 테스트</button>
      </div>
      <div id="ragMetaWidget"></div>
      <div class="divider"></div>
      <table class="tbl" id="ragResults" style="display:none">
        <caption>Top-5 검색 결과</caption>
        <thead><tr><th>청크ID</th><th>문서명</th><th>페이지</th><th>유사도</th><th>스니펫</th></tr></thead>
        <tbody></tbody>
      </table>
      <div id="ragResultHint" class="txt-muted" style="font-size:12px">검색 버튼을 누르면 Top-5 결과가 표시됩니다.</div>
    </div>
  </div>

  <!-- Advanced RAG 기법 + 비식별화 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">Advanced RAG 기법</div>
      <div class="p-body">
        <div class="tag-list">
          <span class="badge ok">Multi-Query ✓</span>
          <span class="badge ok">Long Context Reorder ✓</span>
          <span class="badge ok">Modular RAG ✓</span>
          <span class="badge ai">Hybrid Search</span>
          <span class="badge ai">Re-ranker (bge-rer)</span>
          <span class="badge neutral">HyDE</span>
        </div>
        <div class="divider"></div>
        <ul style="font-size:13px;line-height:1.9;padding-left:18px">
          <li><b>Multi-Query</b>: 사용자 질의를 LLM으로 다수 관점 질의로 확장 후 병합 검색</li>
          <li><b>Long Context Reorder</b>: 긴 컨텍스트에서 중요 청크를 앞쪽 재배치 (lost-in-the-middle 완화)</li>
          <li><b>Modular RAG</b>: 검색·재순위·압축 모듈을 독립 구성해 단계별 튜닝 가능</li>
        </ul>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">개인정보 비식별화 처리 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="ai-notice"><b>자동 비식별화</b> · RAG 적재 전 민감정보 자동 마스킹 처리됨</div>
        <table class="tbl">
          <caption>비식별화 처리 항목</caption>
          <thead><tr><th>정보 유형</th><th>처리 방식</th><th>탐지 건수</th></tr></thead>
          <tbody>
            <tr><td>주민등록번호</td><td>앞 6자리 마스킹 (••••••-•••••••)</td><td class="num">42</td></tr>
            <tr><td>운전면허번호</td><td>전체 마스킹</td><td class="num">8</td></tr>
            <tr><td>여권번호</td><td>전체 마스킹</td><td class="num">3</td></tr>
            <tr><td>외국인등록번호</td><td>앞 6자리 마스킹</td><td class="num">5</td></tr>
            <tr><td>계좌번호</td><td>계좌 자릿수 외 마스킹</td><td class="num">12</td></tr>
            <tr><td>카드번호</td><td>뒤 4자리만 노출</td><td class="num">7</td></tr>
          </tbody>
        </table>
        <div class="txt-muted" style="font-size:12px;margin-top:8px">최근 인덱싱 시 탐지·마스킹된 민감정보 77건 · 비식별화 로그는 감사로그에 보관</div>
      </div>
    </div>
  </div>
</div>

<style>
.flow-pipe{display:flex;align-items:stretch;gap:0;flex-wrap:wrap}
.flow-node{flex:1;min-width:120px;background:#fff;border:1px solid var(--line);border-radius:8px;padding:12px 10px;text-align:center;font-size:12px}
.flow-node.ai{background:var(--ai-bg);border-color:#cdb8f5}
.flow-node .fn-ico{font-size:22px}
.flow-node .fn-t{font-weight:600;margin-top:4px;color:var(--gov-blue-dark)}
.flow-node.ai .fn-t{color:var(--ai)}
.flow-node .fn-d{color:var(--muted);font-size:11px;margin-top:3px}
.flow-arrow{display:flex;align-items:center;justify-content:center;padding:0 6px;font-size:20px;color:var(--accent);font-weight:700}
</style>

<script>
(function(){
  // RAG 파이프라인 단계 메타 — flow-node 클릭 시 상세 토스트
  var ragStage = [
    {t:'문서 수집', m:'등록 문서 247건 · 코퍼스 자동 수집'},
    {t:'전처리/청킹', m:'청크 3,842 · 512 tokens / overlap 50'},
    {t:'임베딩', m:'HRD-Embed-1B v2.0 · 1024차원 벡터화'},
    {t:'벡터DB 적재', m:'HNSW(M=16,efC=200) · 3,842건'},
    {t:'검색/재순위', m:'Top-K=5 · Hybrid+Re-ranker(bge-rer)'},
    {t:'LLM 응답', m:'신뢰도 0.92 · 컨텍스트 2048토큰 (AI 단계)'}
  ];
  $('.flow-node').on('click', function(){
    var s = ragStage[$('.flow-node').index(this)] || {};
    window.demoToast('[' + (s.t||'단계') + '] ' + (s.m||'RAG 파이프라인'), 'info');
  });

  // 코퍼스·벡터DB 행 클릭 → 의미 토스트 (글로벌 DISPLAY 일반 토스트 대신 구체화)
  var corpusRows = [
    {n:'직업능력개발사업법 시행규칙', t:'규정', ck:312, st:'완료'},
    {n:'과정심사 매뉴얼', t:'매뉴얼', ck:860, st:'완료'},
    {n:'훈련실시신고 운영지침', t:'지침', ck:540, st:'진행중'},
    {n:'과정심사 FAQ', t:'FAQ', ck:168, st:'완료'},
    {n:'행정심판 판례집(2024)', t:'판례', ck:420, st:'대기'}
  ];
  $('.panel').eq(1).find('tbody tr').on('click', function(e){
    if($(e.target).closest('.btn').length) return;
    e.stopPropagation(); // 글로벌 DISPLAY 일반 토스트 중복 방지
    var r = corpusRows[$(this).index()] || {};
    window.demoToast(r.n + ' · ' + (r.t||'') + ' · ' + r.ck + '청크 · ' + (r.st||''), r.st==='진행중'?'info':(r.st==='대기'?'warn':'info'));
  });

  $('#ragEmbedMeta').html(modelMetaBar({model:'HRD-Embed-1B', version:'v2.0', embedding:'1024차원', cutoff:'32K ctx', latency:18, tokens:'KR-STS 77.3'}));

  var results = [
    {id:'DOC-REG-013-c42', doc:'직업능력개발사업법 시행규칙', page:13, score:0.94, snip:'제13조(직무법정훈련 요건) 법정훈련은 해당 직무와 최소 훈련시간을 충족해야…'},
    {id:'DOC-MAN-003-c88', doc:'과정심사 매뉴얼', page:42, score:0.91, snip:'법정훈련 구분 기준: 직무관련성·최소시간·대상 요건을 종합 검토…'},
    {id:'DOC-GUI-007-c12', doc:'훈련실시신고 운영지침', page:8, score:0.86, snip:'법정훈련과 법정외훈련 구분 신고 시 제출서류 및 요건…'},
    {id:'DOC-FAQ-002-c05', doc:'과정심사 FAQ', page:3, score:0.82, snip:'Q. 법정훈련 구분은 어떻게 정하나요? A. 시행규칙 제13조 기준…'},
    {id:'DOC-PRE-2024-c31', doc:'행정심판 판례집(2024)', page:14, score:0.74, snip:'법정훈련 요건 미충족 사건에서 구분 판단의 기준이 된 규정…'}
  ];

  $('#ragSearchBtn').on('click', function(){
    var $tb = $('#ragResults tbody').empty();
    results.forEach(function(r){
      $tb.append('<tr><td class="nowrap">'+r.id+'</td><td>'+r.doc+'</td><td class="num">'+r.page+'</td><td class="num ok">'+r.score.toFixed(2)+'</td><td style="font-size:12px">'+r.snip+'</td></tr>');
    });
    $('#ragResults').show();
    $('#ragResultHint').hide();
    $('#ragMetaWidget').html(ragMetaWidget({chunks:5, topScore:0.94, embedding:'HRD-Embed-1B', contextTokens:2048}));
  });
})();
</script>