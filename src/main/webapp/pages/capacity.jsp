<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-009 훈련 정원 요건 적정성 : 시간·정원 요건 검증 --%>
<div id="page-content" data-ai-page="true">
  <nav class="breadcrumb" aria-label="breadcrumb"><ol><li>심사 업무</li><li aria-current="page">정원 요건 적정성</li></ol></nav>

  <div class="page-head">
    <div>
      <h2>훈련 정원 요건 적정성 검증 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-009 · 훈련유형별 시간 기준 · 정원 최소/최대 · 시설면적 대비 정원 검증</div>
    </div>
    <div class="actions">
      <button class="btn sm" id="reanalyzeBtn"><span aria-hidden="true">↻</span> 재검증</button>
      <button class="btn primary sm" id="saveBtnTop">검증 결과 저장</button>
    </div>
  </div>

  <div class="ai-notice"><b><span aria-hidden="true">✦</span> AI 검증</b> 시간·정원 요건 검증은 규칙엔진과 AI 추정이 결합된 결과입니다. 최종 판정은 심사 담당자가 수행합니다.</div>

  <!-- 신청 과정 요약 -->
  <div class="panel">
    <div class="p-head"><h3>신청 과정 요약</h3></div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:12px">
        <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B/v1.3</span></span>
        <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
        <span class="mm-item"><span class="mm-label">학습기준</span><span class="mm-value">2026-06-30</span></span>
        <span class="mm-item"><span class="mm-label">지연</span><span class="mm-value">0.9s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,612</span></span>
      </div>
      <div class="grid cols-3">
        <div><div class="txt-muted" style="font-size:12px">과정명</div><div style="font-weight:600;margin-top:2px">스마트제조 PLC운용 자동화 실무</div></div>
        <div><div class="txt-muted" style="font-size:12px">훈련유형</div><div style="margin-top:2px"><span class="badge neutral">집체</span> <span class="badge neutral">자체</span></div></div>
        <div><div class="txt-muted" style="font-size:12px">총 훈련시간</div><div style="margin-top:2px">120시간 (20일)</div></div>
        <div><div class="txt-muted" style="font-size:12px">신청정원</div><div style="margin-top:2px">25명</div></div>
        <div><div class="txt-muted" style="font-size:12px">시설면적</div><div style="margin-top:2px">132㎡ (40평)</div></div>
        <div><div class="txt-muted" style="font-size:12px">훈련기관</div><div style="margin-top:2px">(주)테크엔</div></div>
      </div>
    </div>
  </div>

  <div class="grid cols-2">
    <!-- 시간 요건 검증 -->
    <div class="panel">
      <div class="p-head"><h3>시간 요건 검증</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>훈련 시간 요건 검증 결과</caption>
          <thead><tr><th scope="col">항목</th><th scope="col">신청값</th><th scope="col">기준</th><th scope="col">신뢰도</th><th scope="col">결과</th></tr></thead>
          <tbody>
            <tr><th scope="row">총 훈련시간</th><td class="num">120h</td><td class="num">≥ 30h (직무법정)</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:96%"></i></div><div class="hc-score ok">96</div></div></td><td><span class="badge ok">적합</span></td></tr>
            <tr><th scope="row">일일 훈련시간</th><td class="num"><span class="hl-bad">9h</span></td><td class="num">1~8h</td><td><div class="heat-cell"><div class="hc-bar"><i class="bad" style="width:25%"></i></div><div class="hc-score bad">25</div></div></td><td><span class="badge bad">부적합(초과)</span></td></tr>
            <tr><th scope="row">주간 훈련시간</th><td class="num">45h</td><td class="num">≤ 40h</td><td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:55%"></i></div><div class="hc-score warn">55</div></div></td><td><span class="badge warn">확인필요</span></td></tr>
            <tr><th scope="row">훈련일수</th><td class="num">20일</td><td class="num">≥ 10일</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:95%"></i></div><div class="hc-score ok">95</div></div></td><td><span class="badge ok">적합</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- 정원 요건 검증 -->
    <div class="panel">
      <div class="p-head"><h3>정원 요건 검증</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>훈련 정원 요건 검증 결과</caption>
          <thead><tr><th scope="col">항목</th><th scope="col">신청값</th><th scope="col">기준</th><th scope="col">신뢰도</th><th scope="col">결과</th></tr></thead>
          <tbody>
            <tr><th scope="row">최소 정원</th><td class="num">25명</td><td class="num">≥ 10명</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:97%"></i></div><div class="hc-score ok">97</div></div></td><td><span class="badge ok">적합</span></td></tr>
            <tr><th scope="row">최대 정원</th><td class="num">25명</td><td class="num">≤ 30명</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:94%"></i></div><div class="hc-score ok">94</div></div></td><td><span class="badge ok">적합</span></td></tr>
            <tr><th scope="row">1인당 면적</th><td class="num"><span class="hl-warn">5.28㎡/명</span></td><td class="num">≥ 3.3㎡/명</td><td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:62%"></i></div><div class="hc-score warn">62</div></div></td><td><span class="badge warn">확인필요(초과 의심)</span></td></tr>
            <tr><th scope="row">실습공간 확보</th><td class="num">132㎡</td><td class="num">≥ 82.5㎡ (25×3.3)</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:90%"></i></div><div class="hc-score ok">90</div></div></td><td><span class="badge ok">적합</span></td></tr>
          </tbody>
        </table>
        <div style="padding:10px 12px;font-size:13px">
          <span class="hl-warn">1인당 면적 5.28㎡/명: 시설면적(132㎡) 대비 신청정원(25명) 초과 의심 — 실습 전용 면적 별도 확보 여부 확인 필요</span>
        </div>
      </div>
    </div>
  </div>

  <!-- 종합 판정 -->
  <div class="panel">
    <div class="p-head"><h3>종합 판정</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="verdict bad">
        <div>
          <div class="txt-muted" style="font-size:12px">종합 판정 결과</div>
          <div class="v-label">부적합 — 일일 시간 초과(9h>8h), 정원-면적 초과 의심</div>
        </div>
        <div style="margin-left:auto;text-align:right">
          <div class="txt-muted" style="font-size:12px">검증 항목</div>
          <div style="font-weight:600">6/8 통과 · 부적합 1 · 확인필요 1</div>
        </div>
      </div>
      <div class="tag-list" style="margin-top:12px">
        <span class="kw">총시간 120h ≥ 30h</span>
        <span class="kw" style="background:var(--bad-bg);border-color:#f3c5c6;color:var(--bad)">일일 9h (1~8h 초과)</span>
        <span class="kw">정원 25명 (10~30명)</span>
        <span class="kw" style="background:var(--warn-bg);border-color:#f1e3b3;color:#7a5800">1인당 5.28㎡ (면적 초과 의심)</span>
      </div>
      <div class="xai-feedback" style="margin-top:14px"></div>
    </div>
  </div>

  <!-- 담당자 확인 -->
  <div class="panel">
    <div class="p-head"><h3>담당자 최종 확인</h3></div>
    <div class="p-body">
      <div class="fld">
        <label for="finalVerdict">최종 판정</label>
        <select id="finalVerdict">
          <option id="vOpt1" value="ok">적합 (검증 결과 수용)</option>
          <option id="vOpt2" value="warn">확인필요 (보완 요청)</option>
          <option id="vOpt3" value="bad" selected>부적합</option>
        </select>
      </div>
      <div class="fld" style="align-items:flex-start">
        <label for="opinionText" style="margin-top:6px">심사 의견</label>
        <div class="opinion-pad" style="flex:1;min-width:480px">
          <div class="opinion-chips">
            <button type="button" class="chip">법령인용</button>
            <button type="button" class="chip">보완요청: 서류 재제출</button>
            <button type="button" class="chip">AI 판정 수용</button>
            <button type="button" class="chip">부적합: 직무무관</button>
            <button type="button" class="chip">확인필요: 추가 검증 필요</button>
          </div>
          <textarea id="opinionText" rows="3" placeholder="정원·시간 요건 검증에 대한 담당자 의견을 입력하세요">일일 훈련시간 9h(8h 초과) 부적합. 시간표 조정(일일 8h 이하) 요청. 1인당 면적 초과 의심 건은 실습 전용 면적 증빙 요청 필요.</textarea>
        </div>
      </div>
      <div class="flex">
        <button class="btn primary" id="saveBtn">저장</button>
        <button class="btn">취소</button>
        <span class="txt-muted" style="font-size:12px">검증 결과는 보조 자료이며, 최종 결정은 심사 담당자가 수행합니다.</span>
        <span class="txt-muted" style="font-size:11px;margin-left:auto">단축키: Alt+S 저장 · Alt+→ 다음 건 · Alt+1/2/3 판정</span>
      </div>
    </div>
  </div>
</div>

<script>
(function(){
  $('#page-content').on('click', '.opinion-chips .chip', function(){
    var txt = $(this).text();
    var $ta = $('#opinionText');
    var cur = $ta.val();
    $ta.val((cur ? cur + ' ' : '') + '[' + txt + '] ').focus();
  });
  shortcuts({s:'#saveBtn', right:nextCase, left:prevCase, 1:'#vOpt1', 2:'#vOpt2', 3:'#vOpt3'});
  bindFeedback($('.xai-feedback'));
  window.addEventListener('caseNav', function(e){
    var t = $('<div class="latency-toast" style="background:var(--gov-blue-light);border-color:#c3d6ea;color:var(--gov-blue-dark)"><span>'+(e.detail.dir==='next'?'다음 건':'이전 건')+' #'+(e.detail.index+1)+' 로 이동</span></div>');
    $('body').append(t);
    setTimeout(function(){ t.fadeOut(300, function(){ t.remove(); }); }, 2000);
  });
  $('#saveBtn, #saveBtnTop').on('click', function(){ $(this).css('background','var(--ok)'); });
})();
</script>
