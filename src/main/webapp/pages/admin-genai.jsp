<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-014 생성형 AI 기본 기능 : Playground (요약/번역/자연어생성/질의응답) + 모델선택 + 토큰게이지 + 컨테이너 운영 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>관리자</span><span>생성형 AI Playground</span></div>

  <div class="page-head">
    <div>
      <h2>생성형 AI Playground <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-014 · 요약·번역·자연어생성·질의응답 Playground · 모델 선택 · 파라미터 조정 · 토큰 사용량 모니터링</div>
    </div>
    <div class="actions">
      <div class="cert-badge">
        <span class="cb-icon" aria-hidden="true">✓</span>
        <span class="cb-text"><span class="cb-title">AI 신뢰성 인증</span><span class="cb-sub">유효기간 2026-12-31</span></span>
      </div>
      <button class="btn sm">📋 사용 로그</button>
      <button class="btn primary sm">실행 설정 저장</button>
    </div>
  </div>

  <!-- 모델 선택 + 메타데이터 -->
  <div class="panel">
    <div class="p-head">모델 선택 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="fld">
        <label for="genModelSel">사용 모델</label>
        <select id="genModelSel" style="min-width:280px">
          <option value="0">KR-LLM-70B v1.3 (운영·고성능)</option>
          <option value="1">KR-LLM-13B v2.1 (표준·경량)</option>
          <option value="2">KR-VLM-13B v1.1 (이미지입력)</option>
        </select>
        <span class="txt-muted" style="font-size:12px" id="genModelHint">컨텍스트 32K · 한국어 최적화 · KV Cache 적용</span>
      </div>
      <div id="genModelMeta"></div>
    </div>
  </div>

  <!-- 작업 유형 탭 -->
  <div class="tabs" id="genTabs">
    <a class="active" data-task="sum">요약</a>
    <a data-task="tr">번역</a>
    <a data-task="gen">자연어생성</a>
    <a data-task="qa">질의응답</a>
  </div>

  <!-- 입력 / 출력 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">입력 (Prompt · 파라미터) <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="fld">
          <label for="genPrompt">프롬프트</label>
          <textarea id="genPrompt" rows="6" style="flex:1;min-width:0;font-size:13px;border:1px solid var(--line);border-radius:4px;padding:8px" placeholder="요약할 텍스트·번역할 문장·생성 지시문을 입력하세요"></textarea>
        </div>
        <div class="divider"></div>
        <div class="fld">
          <label for="genTemp">Temperature</label>
          <input type="range" id="genTemp" min="0" max="1" step="0.05" value="0.2" style="flex:1;min-width:0" />
          <span id="genTempVal" style="font-size:12px;font-weight:600;width:42px;text-align:right">0.20</span>
        </div>
        <div class="fld">
          <label for="genTopP">Top-p</label>
          <input type="range" id="genTopP" min="0" max="1" step="0.05" value="0.9" style="flex:1;min-width:0" />
          <span id="genTopPVal" style="font-size:12px;font-weight:600;width:42px;text-align:right">0.90</span>
        </div>
        <div class="fld">
          <label for="genMaxTok">최대 토큰</label>
          <input type="number" id="genMaxTok" min="256" max="4096" step="128" value="1024" style="width:120px" />
          <span class="txt-muted" style="font-size:11px">256 ~ 4,096</span>
        </div>
        <div class="fld">
          <label for="genFew">Few-shot 템플릿</label>
          <select id="genFew" style="min-width:240px">
            <option value="">사용 안 함</option>
            <option value="sum">[요약] 규정 요약 예시</option>
            <option value="tr">[번역] 한↔영 공식문 번역</option>
            <option value="gen">[생성] 심사 의견 작성</option>
            <option value="qa">[질의응답] 근거 포함 답변</option>
          </select>
        </div>
        <div class="flex">
          <button class="btn primary" id="genRun">▶ 실행</button>
          <button class="btn" id="genClear">초기화</button>
          <span class="txt-muted" style="font-size:12px" id="genStatus">대기 중</span>
        </div>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">출력 결과 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div id="genOutput" style="min-height:280px;border:1px solid var(--line);border-radius:6px;background:#fbfcfe;padding:14px;font-size:13px;line-height:1.7;white-space:pre-wrap">
          <span class="txt-muted">실행 버튼을 누르면 생성 결과가 여기에 스트리밍됩니다.</span>
        </div>
        <div class="divider"></div>
        <div id="genFeedback"></div>
      </div>
    </div>
  </div>

  <!-- 토큰 사용량 + 지연 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">토큰 사용량 (오늘)</div>
      <div class="p-body">
        <div id="genTokenGauge"></div>
        <div class="txt-muted" style="font-size:12px;margin-top:8px">일일 한도 50,000 토큰 · 사용량 80% 초과 시 알림 · 관리자 한도 조정 가능</div>
      </div>
    </div>
    <div class="panel">
      <div class="p-head">응답 지연 통계</div>
      <div class="p-body">
        <div class="model-meta" id="genLatencyMeta"></div>
        <div class="divider"></div>
        <div class="grid cols-2" style="gap:10px">
          <div class="stat ok"><div class="label">평균 응답</div><div class="value">1.2<span style="font-size:14px">s</span></div><div class="sub">p50 기준</div></div>
          <div class="stat warn"><div class="label">최대 응답</div><div class="value">2.8<span style="font-size:14px">s</span></div><div class="sub">p99 기준</div></div>
        </div>
      </div>
    </div>
  </div>

  <!-- 컨테이너 운영 정보 -->
  <div class="panel">
    <div class="p-head">컨테이너 운영 정보 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="tag-list">
        <span class="badge neutral">Docker 컨테이너 기반 운영</span>
        <span class="badge ok">오토스케일링</span>
        <span class="badge ok">롤링업데이트</span>
        <span class="badge ok">블루그린 배포</span>
        <span class="badge ai">KV Cache 최적화</span>
        <span class="badge ai">양자화 INT8</span>
        <span class="badge ai">텐서 병렬화 (TP=2)</span>
        <span class="badge neutral">GPU 할당 2×A100</span>
      </div>
      <div class="divider"></div>
      <table class="tbl">
        <caption>컨테이너 운영 설정 요약</caption>
        <tbody>
          <tr><th>컨테이너 이미지</th><td>kr-llm-serve:70b-v1.3</td><th>레플리카</th><td>min 2 / max 8</td></tr>
          <tr><th>스케일링 기준</th><td>GPU 활용률 70% / 요청 큐 길이</td><th>헬스체크</th><td>/health 5s 간격</td></tr>
          <tr><th>배포 전략</th><td>블루그린 (무중단) · 롤백 1-클릭</td><th>캐시</th><td>KV Cache · 프리필 최적화</td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- Few-shot 예시 관리 -->
  <div class="panel">
    <div class="p-head">Few-shot 예시 관리 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>저장된 Few-shot 예시 목록</caption>
        <thead><tr><th>예시명</th><th>작업 유형</th><th>입력 예시</th><th>출력 예시</th><th>작업</th></tr></thead>
        <tbody>
          <tr><td>규정 요약 예시</td><td><span class="badge neutral">요약</span></td><td>직업능력개발사업법 시행규칙 제13조 본문…</td><td>직무법정훈련 요건: 해당 직무·최소시간…</td><td><button class="btn ghost sm">편집</button> <button class="btn ghost sm">삭제</button></td></tr>
          <tr><td>한↔영 공식문 번역</td><td><span class="badge neutral">번역</span></td><td>훈련비 지원 안내문(한글)</td><td>Training cost support notice(English)</td><td><button class="btn ghost sm">편집</button> <button class="btn ghost sm">삭제</button></td></tr>
          <tr><td>심사 의견 작성</td><td><span class="badge neutral">자연어생성</span></td><td>과정명·판정사유 키워드</td><td>적합 사유: 직무관련성 충족…</td><td><button class="btn ghost sm">편집</button> <button class="btn ghost sm">삭제</button></td></tr>
          <tr><td>근거 포함 답변</td><td><span class="badge neutral">질의응답</span></td><td>법정훈련 구분 기준?</td><td>시행규칙 제13조에 따라… (출처 매뉴얼 p.42)</td><td><button class="btn ghost sm">편집</button> <button class="btn ghost sm">삭제</button></td></tr>
        </tbody>
      </table>
      <div class="flex" style="padding:12px 18px"><button class="btn primary sm">＋ 예시 추가</button><span class="txt-muted" style="font-size:12px">총 4건 · 모델별 독립 보관</span></div>
    </div>
  </div>

  <!-- 담당자/관리자 패널 -->
  <div class="panel">
    <div class="p-head">담당자 · 관리자 제어</div>
    <div class="p-body">
      <div class="fld">
        <label for="genModelToggle">모델 활성화</label>
        <select id="genModelToggle" style="min-width:200px">
          <option value="on">활성 (운영 허용)</option>
          <option value="off">비활성 (사용 중지)</option>
        </select>
      </div>
      <div class="fld">
        <label for="genOpinion">관리 의견</label>
        <textarea id="genOpinion" rows="3" style="flex:1;min-width:0" placeholder="Playground 운영에 대한 관리 의견을 입력하세요"></textarea>
      </div>
      <div class="flex">
        <button class="btn primary">저장</button>
        <button class="btn">취소</button>
        <span class="txt-muted" style="font-size:12px">저장 시 감사로그에 기록됩니다.</span>
      </div>
    </div>
  </div>
</div>

<style>
.gen-cursor{display:inline-block;width:8px;height:16px;background:var(--ai);margin-left:2px;vertical-align:middle;animation:genblink 1s steps(2) infinite}
@keyframes genblink{50%{opacity:0}}
</style>

<script>
(function(){
  var models = [
    {name:'KR-LLM-70B', ver:'v1.3', embedding:'—', cutoff:'2026-06', latency:1200, tokens:'32K'},
    {name:'KR-LLM-13B', ver:'v2.1', embedding:'—', cutoff:'2026-05', latency:640, tokens:'16K'},
    {name:'KR-VLM-13B', ver:'v1.1', embedding:'HRD-Embed-1B', cutoff:'2026-07', latency:980, tokens:'8K'}
  ];
  var hints = ['컨텍스트 32K · 한국어 최적화 · KV Cache 적용','컨텍스트 16K · 경량·표준 · 2×T4','이미지 입력 지원 · 8K · OCR+추론'];
  function renderMeta(i){
    var m = models[i];
    $('#genModelMeta').html(modelMetaBar({model:m.name, version:m.ver, embedding:m.embedding, cutoff:m.cutoff, latency:m.latency, tokens:m.tokens}));
    $('#genModelHint').text(hints[i]);
  }
  renderMeta(0);
  $('#genModelSel').on('change', function(){ renderMeta($(this).val()); });

  $('#genTokenGauge').html(tokenGauge(12340, 50000));
  $('#genLatencyMeta').html(modelMetaBar({model:'KR-LLM-70B/v1.3', latency:'평균 1.2s · 최대 2.8s', tokens:'KV Cache ON'}));

  // 슬라이더 값 표시
  $('#genTemp').on('input', function(){ $('#genTempVal').text(parseFloat($(this).val()).toFixed(2)); });
  $('#genTopP').on('input', function(){ $('#genTopPVal').text(parseFloat($(this).val()).toFixed(2)); });

  // 피드백 바
  bindFeedback($('#genFeedback'));

  // 작업별 가짜 출력
  var outputs = {
    sum: '【요약 결과】\n직업능력개발훈련은 법정훈련과 법정외훈련으로 구분되며, 직무법정훈련은 직업능력개발사업법 시행규칙 제13조 요건(해당 직무, 최소 훈련시간 30시간 이상)을 충족해야 합니다. 본 과정은 PLC·자동화 직무 관련성이 확인되어 적격으로 판단됩니다.\n\n(출처: 시행규칙 제13조 · 매뉴얼 p.42)',
    tr: '【번역 결과 (EN→KR)】\n직업훈련 AI 심사평가시스템은 생성형 AI·VLM·RAG를 활용하여 과정 심사, 출석 검증, 수료 보고의 정확성과 신뢰성을 향상시키는 시스템입니다.',
    gen: '【자연어생성 결과】\n심사 의견: 본 과정은 "스마트제조 PLC운용 자동화 실무"로, 직업능력개발사업법 시행규칙 제13조상 직무법정훈련 요건을 충족합니다. 훈련시간(120h)은 최소 요건(30h)을 상회하고, 직무관련성 및 NCS 매칭이 확인되어 적합 판정을 제안합니다.',
    qa: '【질의응답 결과】\n법정훈련 구분은 직업능력개발사업법 시행규칙 제13조에 따라 직무법정훈련(해당 직무·최소시간 요건 충족)과 법정외훈련으로 구분됩니다.\n\n출처: 직업능력개발사업법 시행규칙 제13조 · 과정심사 매뉴얼 p.42'
  };

  function runGen(){
    var task = $('#genTabs a.active').data('task');
    var $out = $('#genOutput');
    $('#genStatus').text('생성 중…');
    $out.html('<span class="txt-muted">⏳ 모델 추론 중</span>');
    setTimeout(function(){
      var text = outputs[task] || outputs.sum;
      $out.html('<span class="ai-tag">AI 생성</span><div style="margin-top:8px" id="genTyped"></div>');
      var i = 0;
      (function type(){
        if(i <= text.length){
          $('#genTyped').html(text.slice(0,i).replace(/\n/g,'<br>') + '<span class="gen-cursor"></span>');
          i += 3;
          setTimeout(type, 12);
        } else {
          $('#genTyped').html(text.replace(/\n/g,'<br>'));
          $('#genStatus').text('완료 (1.2s · 842 토큰)');
        }
      })();
    }, 1200);
  }

  $('#genRun').on('click', runGen);
  $('#genClear').on('click', function(){
    $('#genOutput').html('<span class="txt-muted">실행 버튼을 누르면 생성 결과가 여기에 스트리밍됩니다.</span>');
    $('#genStatus').text('대기 중');
  });
  $('#genTabs a').on('click', function(e){
    e.preventDefault();
    $('#genTabs a').removeClass('active');
    $(this).addClass('active');
  });
})();
</script>