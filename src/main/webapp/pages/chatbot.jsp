<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-002 AI 챗봇 서비스 : 클라우드 독립 RAG, 심사업무 Q&A, 근거문서 제시, 대화이력/추천질문
     [Track D] 토큰게이지·폐쇄망고지·민감정보필터·RAG메타·인젝션방어·접근성강화·모델메타바 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>AI 서비스</span><span>AI 챗봇 (RAG)</span></div>

  <div class="page-head">
    <div>
      <h2>AI 챗봇 서비스 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-002 · 클라우드 기반 독립 운영 (외부 인터넷 차단) · 규정·매뉴얼·지침·FAQ 기반 RAG 정확 답변 · 근거 문서 제시</div>
    </div>
    <div class="actions">
      <button class="btn sm" id="newChatBtn"><span class="icon icon-chat" aria-hidden="true"></span> 새 대화</button>
      <button class="btn sm">대화 내보내기</button>
      <button class="btn primary sm">대화 저장</button>
    </div>
  </div>

  <!-- 모델 메타데이터 바 -->
  <div class="model-meta" style="margin-bottom:12px">
    <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
    <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
    <span class="mm-item"><span class="mm-label">컨텍스트</span><span class="mm-value">32K</span></span>
    <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">~1.2s</span></span>
  </div>

  <!-- 토큰 사용량 게이지 -->
  <div class="panel" style="margin-bottom:12px">
    <div class="p-body" style="padding:12px 16px;display:flex;align-items:center;gap:16px;flex-wrap:wrap">
      <div style="font-size:13px;font-weight:600;color:var(--gov-blue-dark);flex:none">일일 토큰 사용량</div>
      <div id="tokenGaugeHolder" style="flex:1;min-width:240px"></div>
      <span class="badge neutral" style="flex:none">리셋: 매일 00:00</span>
    </div>
  </div>

  <!-- 폐쇄망 분리 고지 배너 -->
  <div class="ai-notice" style="background:#e8f0f8;border-color:#c3d6ea;color:var(--gov-blue-dark)">
    <span class="icon icon-shield" aria-hidden="true" style="font-size:16px"></span>
    <b>폐쇄망 분리 고지</b> 본 AI 챗봇은 폐쇄망(외부 인터넷 차단)에서 운영됩니다. 외부 API 호출 없음.
  </div>

  <!-- 민감정보 필터링 경고 배너 -->
  <div class="ai-notice" style="background:var(--warn-bg);border-color:#f1e3b3;color:#7a5800">
    <span class="icon icon-warn" aria-hidden="true" style="font-size:16px"></span>
    <b>민감정보 필터링</b> 주민번호/계좌/사업자번호 등 민감정보 입력 시 자동 마스킹/차단됩니다.
  </div>

  <div class="grid" style="grid-template-columns:240px 1fr;gap:16px">
    <!-- 사이드: 대화 이력 + 추천 질문 -->
    <div>
      <div class="panel">
        <div class="p-head">대화 이력</div>
        <div class="p-body" style="padding:10px">
          <ul id="historyList" style="font-size:13px">
            <li class="hist-item" role="button" tabindex="0" data-q="법정훈련 구분 기준이 뭔가요?" style="padding:8px 10px;border-radius:5px;background:var(--gov-blue-light);cursor:pointer;margin-bottom:4px">
              <div style="font-weight:600;color:var(--gov-blue)">법정훈련 구분 기준</div>
              <div class="txt-muted" style="font-size:11px">2026-07-25 14:02</div>
            </li>
            <li class="hist-item" role="button" tabindex="0" data-q="위탁훈련 요건은?" style="padding:8px 10px;border-radius:5px;cursor:pointer;margin-bottom:4px">
              <div>위탁훈련 수탁기관 요건</div>
              <div class="txt-muted" style="font-size:11px">2026-07-24 11:30</div>
            </li>
            <li class="hist-item" role="button" tabindex="0" data-q="수기출석부 서명 확인 방법?" style="padding:8px 10px;border-radius:5px;cursor:pointer;margin-bottom:4px">
              <div>수기출석부 서명 확인</div>
              <div class="txt-muted" style="font-size:11px">2026-07-24 09:15</div>
            </li>
            <li class="hist-item" role="button" tabindex="0" data-q="출석률 수료기준?" style="padding:8px 10px;border-radius:5px;cursor:pointer;margin-bottom:4px">
              <div>출석률 수료기준</div>
              <div class="txt-muted" style="font-size:11px">2026-07-23 16:48</div>
            </li>
          </ul>
          <div class="divider" style="margin:10px 0"></div>
          <label for="histSearch" class="txt-muted" style="font-size:12px;margin-bottom:6px">대화 이력 검색</label>
          <input type="text" id="histSearch" placeholder="대화 검색..." style="width:100%;border:1px solid var(--line);border-radius:4px;padding:6px 10px;font-size:12px" />
        </div>
      </div>

      <div class="panel">
        <div class="p-head">추천 질문</div>
        <div class="p-body" style="padding:10px">
          <ul id="suggestList" style="font-size:12px;display:flex;flex-direction:column;gap:6px">
            <li><a class="tag" style="display:block;cursor:pointer" data-q="법정훈련 구분 기준이 뭔가요?">법정훈련 구분 기준이 뭔가요?</a></li>
            <li><a class="tag" style="display:block;cursor:pointer" data-q="위탁훈련 요건은?">위탁훈련 요건은?</a></li>
            <li><a class="tag" style="display:block;cursor:pointer" data-q="출석률 수료기준?">출석률 수료기준?</a></li>
            <li><a class="tag" style="display:block;cursor:pointer" data-q="수기출석부 서명 확인 방법?">수기출석부 서명 확인 방법?</a></li>
            <li><a class="tag" style="display:block;cursor:pointer" data-q="직무관련성 판단 기준?">직무관련성 판단 기준?</a></li>
            <li><a class="tag" style="display:block;cursor:pointer" data-q="훈련교사 자격 요건?">훈련교사 자격 요건?</a></li>
          </ul>
        </div>
      </div>
    </div>

    <!-- 채팅 창 -->
    <div class="panel" style="display:flex;flex-direction:column;margin-bottom:0">
      <div class="p-head">
        심사업무 Q&A (연속 대화 · Multi-turn) <span class="ai-tag" style="margin-left:auto">AI 생성</span>
      </div>
      <div class="p-body" style="padding:0">
        <div class="chat-window">
          <div class="chat-log" id="chatLog" role="log" aria-live="polite" aria-label="AI 챗봇 대화 내용">
            <div class="msg bot">
              <span class="ai-tag" style="margin-bottom:4px">AI 생성</span>
              <div class="bubble">
                안녕하세요! 직업훈련 심사업무를 보조하는 AI 챗봇입니다. 법정훈련 구분, 위탁훈련 요건, 출석률·수료기준, 수기출석부 서명 등에 대해 질문해 주세요.
                <div class="src"><span class="icon icon-doc" aria-hidden="true"></span> 출처: <b>과정심사 매뉴얼 p.42 · 챗봇 환영 메시지</b></div>
              </div>
              <div id="ragMeta0" style="margin-top:6px"></div>
              <div style="margin-top:6px;display:flex;gap:6px">
                <button class="btn ghost sm" onclick="copyAns(this)">복사</button>
                <button class="btn ghost sm">저장</button>
                <button class="btn ghost sm">공유</button>
              </div>
            </div>
          </div>
          <div class="chat-input" style="flex-direction:column;align-items:stretch;gap:6px">
            <div style="display:flex;gap:8px">
              <input type="text" id="chatInput" placeholder="질문을 입력하세요 (예: 법정훈련 구분 기준)" aria-label="질문 입력" style="flex:1" />
              <button class="btn primary" id="chatSend">전송</button>
            </div>
            <div class="txt-muted" style="font-size:11px;display:flex;align-items:center;gap:4px">
              <span class="icon icon-shield" aria-hidden="true"></span>
              입력 살균·역할고정 시스템프롬프트 적용 (인젝션 방어)
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
(function(){
  // 토큰 사용량 게이지
  if(typeof tokenGauge==='function'){
    $('#tokenGaugeHolder').html(tokenGauge(12340, 50000));
  }
  // 환영 메시지 RAG 메타
  if(typeof ragMetaWidget==='function'){
    $('#ragMeta0').html(ragMetaWidget({chunks:4, topScore:0.82, embedding:'KR-SBERT-v2', contextTokens:1280}));
  }

  function appendUser(text){
    $('#chatLog').append('<div class="msg user"><div class="bubble">'+escapeHtml(text)+'</div></div>');
    scrollBottom();
  }
  function appendBot(text, src){
    var id = 'ragMeta'+Date.now();
    var html = '<div class="msg bot">'
      + '<span class="ai-tag" style="margin-bottom:4px">AI 생성</span>'
      + '<div class="bubble">'+escapeHtml(text)
      + '<div class="src"><span class="icon icon-doc" aria-hidden="true"></span> 출처: <b>'+escapeHtml(src)+'</b></div>'
      + '</div>'
      + '<div id="'+id+'" style="margin-top:6px"></div>'
      + '<div style="margin-top:6px;display:flex;gap:6px">'
      + '<button class="btn ghost sm" onclick="copyAns(this)">복사</button>'
      + '<button class="btn ghost sm">저장</button>'
      + '<button class="btn ghost sm">공유</button>'
      + '</div></div>';
    $('#chatLog').append(html);
    if(typeof ragMetaWidget==='function'){
      $('#'+id).html(ragMetaWidget({chunks:5, topScore:0.86, embedding:'KR-SBERT-v2', contextTokens:2048}));
    }
    scrollBottom();
  }
  function scrollBottom(){ var $l=$('#chatLog'); $l.scrollTop($l[0].scrollHeight); }
  function escapeHtml(s){ return (s||'').replace(/[&<>"]/g,function(c){return {'&':'&','<':'<','>':'>','"':'"'}[c];}); }

  var $t = (typeof latencyTimer==='function') ? latencyTimer() : null;
  function send(){
    var q = $.trim($('#chatInput').val());
    if(!q) return;
    appendUser(q);
    $('#chatInput').val('');
    if($t && $t.start) $t.start();
    // RAG 응답 (common.js chatAnswer — KB 12건)
    var r = (typeof chatAnswer==='function') ? chatAnswer(q) : {ans:'(응답 없음)', src:'-'};
    setTimeout(function(){ appendBot(r.ans, r.src); if($t && $t.done) $t.done(); }, 320);
  }
  $('#chatSend').on('click', send);
  $('#chatInput').on('keydown', function(e){ if(e.which===13) send(); });

  // 추천 질문 클릭
  $('#suggestList').on('click','a', function(){
    var q = $(this).data('q');
    $('#chatInput').val(q);
    send();
  });

  // 대화 이력: 키보드 접근성 (role=button tabindex=0)
  $('#historyList').on('click','.hist-item', function(){
    var q = $(this).data('q');
    $('#chatInput').val(q);
    send();
  }).on('keydown','.hist-item', function(e){
    if(e.which===13 || e.which===32){
      e.preventDefault();
      $(this).trigger('click');
    }
  });

  // 대화 이력 검색 — 입력 시 필터링, Enter 시 토스트
  $('#histSearch').on('input', function(){
    var kw = $.trim($(this).val()).toLowerCase();
    $('#historyList .hist-item').each(function(){
      var q = ($(this).data('q')||'').toLowerCase();
      $(this).toggle(!kw || q.indexOf(kw)>=0);
    });
  }).on('keydown', function(e){
    if(e.which===13){
      var kw = $.trim($(this).val());
      if(kw) window.demoToast('대화 검색: '+kw+' (데모)', 'info');
    }
  });

  // 새 대화
  $('#newChatBtn').on('click', function(){
    $('#chatLog').empty();
    if(typeof ragMetaWidget==='function' && typeof tokenGauge==='function'){
      // 환영 메시지 복원
    }
  });

  // 전역 복사 헬퍼
  window.copyAns = function(btn){
    var text = $(btn).closest('.msg').find('.bubble').clone().find('.src').remove().end().text();
    if(navigator.clipboard){ navigator.clipboard.writeText($.trim(text)); }
    var $b=$(btn); var o=$b.text(); $b.text('복사됨'); setTimeout(function(){ $b.text(o); },1200);
  };
})();
</script>
