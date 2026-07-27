/* =========================================================
   공통 JS (jQuery 기반)
   직업훈련 AI 심사평가시스템 샘플 프로토타입
   Round 1 Foundation — 공통 헬퍼 (다른 트랙이 호출)
   ========================================================= */

/* ---- AI 고지 팝업 (SFR-021) 최초 사용 시 1회 노출 ---- */
function showAiNoticeOnce(){
  if(sessionStorage.getItem('aiNoticeAck')) return;
  var html =
    '<div class="ai-modal-overlay" style="position:fixed;inset:0;background:rgba(0,0,0,.45);z-index:1000;display:flex;align-items:center;justify-content:center">'
    + '<div style="background:#fff;border-radius:10px;max-width:460px;padding:26px;box-shadow:0 10px 40px rgba(0,0,0,.2)">'
    + '<div style="display:flex;gap:12px;align-items:flex-start">'
    + '<div style="font-size:30px">🤖</div>'
    + '<div>'
    + '<h3 style="margin:0 0 10px;font-size:17px;color:#7a3fe0">인공지능 운용 사전 고지</h3>'
    + '<p style="font-size:13px;color:#444;line-height:1.6;margin:0 0 14px">'
    + '본 시스템은 인공지능에 기반하여 운용됩니다. AI의 심사 의견·자동 생성 결과는 '
    + '<b>보조 자료</b>이며, 최종 판단은 심사 담당자가 수행합니다. '
    + '(인공지능 기본법 시행령 제23조제1항 준수)</p>'
    + '</div></div>'
    + '<button class="btn primary" style="width:100%" onclick="ackAiNotice()">확인했습니다</button>'
    + '</div></div>';
  $('body').append(html);
}
function ackAiNotice(){
  sessionStorage.setItem('aiNoticeAck','1');
  $('.ai-modal-overlay').remove();
}

/* ---- 사이드바 메뉴 활성화 (현재 파일명 기준) ---- */
function activeMenu(key){
  $('.sidebar a[data-key="'+key+'"]').addClass('active').attr('aria-current','page');
}

/* ---- 모바일 사이드바 토글 + 파이프라인 스크롤 동기화 ---- */
$(function(){
  $('.menu-toggle').on('click', function(){ $('.sidebar').toggleClass('open'); });
  // 고지 배너: AI 기능 페이지 진입 시 (body 또는 #page-content 어느 쪽에도 대응)
  if($('body').data('ai-page') || $('[data-ai-page="true"]').length){ showAiNoticeOnce(); }
  // 심사 진행 파이프라인: 활성 단계가 보이도록 스크롤
  var $rp = $('.review-pipeline');
  if($rp.length){
    var $active = $rp.find('.rp-step.active');
    if($active.length){
      try{ $active[0].scrollIntoView({block:'nearest',inline:'center'}); }catch(e){}
    }
  }
});

/* ---- 신뢰도 게이지 렌더 ---- */
function renderGauge($el, score){
  var cls = score < 60 ? 'low' : '';
  $el.find('.bar > i').css('width', score+'%').addClass(cls);
  $el.find('.score b').text(score);
}

/* ---- 챗봇 데모 응답 (SFR-002 RAG 흉내) ----
   CHAT_KB 확장 (4→12건): 법정훈련구분/위탁/자체/출석률수료/서명자필/
   NCS/직무관련성/취미재테크/강사자격/시설면적/훈련비/재수강 */
var CHAT_KB = [
  {kw:['법정훈련','구분','직무법정'], ans:'직업능력개발훈련은 법정훈련과 법정외훈련으로 구분됩니다. 직업능력개발사업법 시행규칙 제13조에 따라 직무법정훈련 요건(해당 직무, 최소 시간 등)을 충족해야 법정훈련으로 인정됩니다.', src:'직업능력개발사업법 시행규칙 제13조 · 과정심사 매뉴얼 p.42'},
  {kw:['위탁','수탁','훈련대상'], ans:'위탁훈련은 훈련생을 직접 훈련시키지 않고 타 기관에 위탁하는 경우로, 사업주 직업훈련에서는 위탁기관 요건과 수탁기관 등록이 필요합니다. 자체훈련은 사업장 내 자체 인력·시설로 훈련을 실시합니다.', src:'과정심사 매뉴얼 p.58 · 위탁훈련 운영지침'},
  {kw:['자체','사내','사업장훈련'], ans:'자체훈련은 사업주가 자기 사업장 내 인력·시설·장비를 활용해 직접 훈련을 실시하는 형태입니다. 별도 수탁기관 없이 운영되며, 훈련교사 자격과 시설면적 요건은 동일하게 적용됩니다.', src:'과정심사 매뉴얼 p.60 · 직업능력개발사업법 시행규칙 제14조'},
  {kw:['출석률','수료','요건'], ans:'수료요건은 과정별로 상이하나 일반적으로 출석률 80% 이상이 기준입니다. 원격훈련의 경우 LMS 학습 진도율과 평가 점수가 추가됩니다.', src:'훈련실시신고 운영지침 p.121'},
  {kw:['서명','자필','수기출석부'], ans:'수기출석부의 서명은 VLM이 자필 여부를 탐지합니다. 서명 영역이 공란이거나 이미지를 붙여넣은 것으로 의심되는 경우 "주의"로 분류되어 담당자 재확인이 필요합니다.', src:'수료보고 심사 매뉴얼 p.88'},
  {kw:['ncs','직종','국가직무능력표준'], ans:'NCS(국가직무능력표준)는 직업 세계의 직무를 체계화한 표준입니다. 과정심사 시 훈련과정의 NCS 직종 분류가 적정한지, 직무단위가 실제 훈련내용과 일치하는지 검증합니다.', src:'NCS 분류체계 · 과정심사 매뉴얼 p.34'},
  {kw:['직무관련성','관련성','해당직무'], ans:'직무관련성은 훈련내용이 훈련대상자의 실제 직무와 연관되는지 평가합니다. 직업능력향상훈련의 경우 해당 직무 수행에 직접 필요한 지식·기술이어야 하며, 단순 일반교양은 제외됩니다.', src:'직업능력개발사업법 시행규칙 제13조제2항 · 과정심사 매뉴얼 p.46'},
  {kw:['취미','재테크','자기계발','일반교양'], ans:'취미·재테크·자기계발 목적의 과정은 직업훈련으로 인정되지 않습니다. 법정훈련 요건(직무관련성, 직업수행 필수성)을 충족하지 못하므로 훈련비 지원 대상에서 제외됩니다.', src:'과정심사 매뉴얼 p.50 · 부적격 훈련과정 예시'},
  {kw:['강사','훈련교사','자격'], ans:'훈련교사는 관련 직종의 자격증 또는 해당 분야 실무경력(일반적으로 3년 이상)을 갖추어야 합니다. 직업능력개발훈련 규정 상 훈련교사 자격 요건 미충족 시 과정 승인이 제한됩니다.', src:'직업능력개발사업법 시행규칙 제15조 · 훈련교사 자격기준'},
  {kw:['시설','면적','훈련장비','인프라'], ans:'훈련시설은 훈련과정별로 규정된 최소 면적(1인당, 전체)과 장비를 갖추어야 합니다. 실습 위주 과정의 경우 1인당 실습면적 기준이 엄격하며, 면적 미달 시 정원 조정 또는 시설 보완이 필요합니다.', src:'훈련시설 기준 · 과정심사 매뉴얼 p.72'},
  {kw:['훈련비','비용','지원금','단가'], ans:'훈련비는 과정별 표준단가와 훈련시간·인원을 곱해 산정됩니다. 법정훈련의 경우 지원한도 내에서 실비 정산되며, 위탁훈련은 수탁기관 단가를 적용합니다. 부적격 항목은 지급 제외됩니다.', src:'훈련비 산정지침 · 직업능력개발사업법 시행규칙 제23조'},
  {kw:['재수강','재교육','반복수강'], ans:'재수강은 동일 과정 반복 수강을 말하며, 직업능력향상훈련에서는 규정상 제한됩니다. 단, 자격 취득 후 유효기간 경과·직무변경 등 합리적 사유가 있는 경우 예외적으로 허용될 수 있습니다.', src:'직업능력개발사업법 시행규칙 제20조 · 재수강 제한 기준'}
];
function chatAnswer(q){
  q = (q||'').toLowerCase();
  for(var i=0;i<CHAT_KB.length;i++){
    var hit = CHAT_KB[i].kw.some(function(k){ return q.indexOf(k)>=0; });
    if(hit) return {ans:CHAT_KB[i].ans, src:CHAT_KB[i].src};
  }
  return {ans:'질문하신 내용에 대해 내부 규정·매뉴얼·지침을 기반으로 답변을 검색 중입니다. 보다 정확한 답변을 위해 키워드(법정훈련, 위탁, 출석률, 서명 등)를 포함해 주세요.', src:'검색 결과 없음 — 담당자에게 문의 권장'};
}

/* ---- AI 결과 라벨 (SFR-022) 삽입 헬퍼 ---- */
function aiLabel(){ return '<span class="ai-tag">AI 생성</span>'; }

/* =========================================================
   ★ 신규 공통 헬퍼 (Round 1 Foundation — 다른 트랙이 호출)
   함수명 변경 금지.
   ========================================================= */

/* ---- 키보드 단축키 (Alt+key) ----
   bindings 예: {s:save, right:next, left:prev, 1:verdictOk, 2:verdictWarn, 3:verdictBad, r:reanalyze}
   함수는 미제공 시 stub. 페이지 로드 후 1회 호출. */
function shortcuts(bindings){
  bindings = bindings || {};
  $(document).on('keydown.shortcuts', function(e){
    if(!e.altKey) return;
    var k = e.key.toLowerCase();
    if(k === 'arrowright') k = 'right';
    if(k === 'arrowleft') k = 'left';
    var b = bindings[k];
    if(b == null) return;
    e.preventDefault();
    if(typeof b === 'function'){ b(); return; }
    // 문자열 선택자 지원: 옵션/라디오/체크박스는 값 설정+change, 그 외는 click
    var $el = $(b);
    if(!$el.length) return;
    if($el.is('option')){ $el.closest('select').val($el.val()).trigger('change'); }
    else if($el.is('input[type=radio],input[type=checkbox]')){ $el.prop('checked',true).trigger('change'); }
    else { $el.first().trigger('click'); }
  });
  // 단축키 힌트 (최초 1회)
  if(!sessionStorage.getItem('shortcutHint')){
    var hint = $('<div class="latency-toast" style="background:var(--gov-blue-light);border-color:#c3d6ea;color:var(--gov-blue-dark)"><span>단축키: Alt+S 저장, Alt+→ 다음 건, Alt+1/2/3 판정</span></div>');
    $('body').append(hint);
    setTimeout(function(){ hint.fadeOut(300, function(){ hint.remove(); }); }, 4000);
    sessionStorage.setItem('shortcutHint','1');
  }
}

/* ---- 다음/이전 심사 건 내비게이션 (caseNav 이벤트 dispatch) ----
   currentCaseIndex 를 sessionStorage 로 유지. */
function nextCase(){
  var idx = parseInt(sessionStorage.getItem('currentCaseIndex')||'0',10);
  idx = idx + 1;
  sessionStorage.setItem('currentCaseIndex', String(idx));
  window.dispatchEvent(new CustomEvent('caseNav', {detail:{dir:'next', index:idx}}));
}
function prevCase(){
  var idx = parseInt(sessionStorage.getItem('currentCaseIndex')||'0',10);
  idx = Math.max(0, idx - 1);
  sessionStorage.setItem('currentCaseIndex', String(idx));
  window.dispatchEvent(new CustomEvent('caseNav', {detail:{dir:'prev', index:idx}}));
}

/* ---- 응답 지연 타이머 ----
   var t = latencyTimer(); t.start(); ... t.done();
   3초+ → .latency-toast, 10초+ → .timeout-modal. done() 시 자동 제거. */
function latencyTimer(){
  var t0=null, toastEl=null, modalEl=null, toastTimer=null, modalTimer=null;
  function clearToast(){ if(toastEl){ toastEl.remove(); toastEl=null; } if(toastTimer){ clearTimeout(toastTimer); toastTimer=null; } }
  function clearModal(){ if(modalEl){ modalEl.remove(); modalEl=null; } if(modalTimer){ clearTimeout(modalTimer); modalTimer=null; } }
  return {
    start: function(){
      t0 = Date.now();
      clearToast(); clearModal();
      toastTimer = setTimeout(function(){
        var secs = Math.round((Date.now()-t0)/1000);
        toastEl = $('<div class="latency-toast"><span>AI 응답이 지연되고 있습니다… '+secs+'초</span><button class="lt-close" aria-label="닫기">×</button></div>');
        toastEl.find('.lt-close').on('click', function(){ clearToast(); });
        $('body').append(toastEl);
      }, 3000);
      modalTimer = setTimeout(function(){
        clearToast();
        modalEl = $('<div class="timeout-modal"><div class="tm-card"><h3>AI 응답 시간 초과</h3>'
          + '<p>10초 이상 응답이 지연되고 있습니다. 네트워크 상태 또는 모델 부하를 확인해 주세요.</p>'
          + '<div class="tm-actions"><button class="btn">대기</button><button class="btn primary">재시도</button></div></div></div>');
        modalEl.find('.btn').eq(0).on('click', function(){ clearModal(); });
        modalEl.find('.btn').eq(1).on('click', function(){ clearModal(); window.dispatchEvent(new Event('latencyRetry')); });
        $('body').append(modalEl);
      }, 10000);
    },
    done: function(){
      clearToast(); clearModal();
      t0 = null;
    }
  };
}

/* ---- AI 피드백 바 바인딩 ----
   $container 에 .feedback-bar 주입. 클릭 시 콘솔 기록(stub) + 체크 표시. */
function bindFeedback($container){
  var html = '<div class="feedback-bar">'
    + '<button class="fb-btn fb-help" data-fb="help"><span class="icon icon-check"></span> 도움됨</button>'
    + '<button class="fb-btn fb-err" data-fb="err"><span class="icon icon-bad"></span> 오류</button>'
    + '<button class="fb-btn fb-hallu" data-fb="hallu"><span class="icon icon-warn"></span> 환각의심</button>'
    + '</div>';
  $container.append(html);
  $container.find('.fb-btn').on('click', function(){
    var v = $(this).data('fb');
    $container.find('.fb-btn').removeClass('fb-on');
    $(this).addClass('fb-on');
    try{ console.log('[AI feedback]', {type:v, ts:new Date().toISOString(), page:location.pathname}); }catch(e){}
  });
}

/* ---- XAI 상세수준 토글 바인딩 ----
   .xai-toggle 버튼 → .xai-detail / .xai-expert 섹션 토글. 기본 상세. */
function bindXaiToggle($xaiBox){
  var $toggle = $xaiBox.find('.xai-toggle');
  var $detail = $xaiBox.find('.xai-detail');
  var $expert = $xaiBox.find('.xai-expert');
  var $summary = $xaiBox.find('.xai-summary');
  function show(level){
    $toggle.find('button').removeClass('active');
    $toggle.find('button[data-level="'+level+'"]').addClass('active');
    if($summary.length) $summary.toggle(level==='summary');
    if($detail.length) $detail.toggle(level!=='summary');
    if($expert.length) $expert.toggle(level==='expert');
  }
  $toggle.find('button').on('click', function(){
    show($(this).data('level'));
  });
  show('detail'); // 기본 상세
}

/* ---- 개인정보 조회 사유 입력 모달 ----
   reasonModal(function(result){ ... });  result = {reason, category}
   미입력 확인 시 콜백 미호출. */
function reasonModal(callback){
  if($('.reason-modal').length){ $('.reason-modal').remove(); }
  var html = '<div class="reason-modal"><div class="rm-card">'
    + '<h3>개인정보 조회 사유 입력</h3>'
    + '<p class="rm-desc">민감정보 열람 시 사유와 구분을 선택해 주세요. 조회 이력은 감사로그에 기록됩니다.</p>'
    + '<label for="rm-cat">조회 구분</label>'
    + '<select id="rm-cat">'
    + '<option value="completion">수료심사 본인확인</option>'
    + '<option value="signature">서명 대조</option>'
    + '<option value="objection">이의제기 처리</option>'
    + '<option value="etc">기타</option>'
    + '</select>'
    + '<label for="rm-reason">사유 상세</label>'
    + '<textarea id="rm-reason" placeholder="조회 사유를 구체적으로 입력하세요"></textarea>'
    + '<div class="rm-actions"><button class="btn rm-cancel">취소</button><button class="btn primary rm-ok">확인</button></div>'
    + '</div></div>';
  var $m = $(html);
  $('body').append($m);
  $m.find('.rm-cancel').on('click', function(){ $m.remove(); });
  $m.find('.rm-ok').on('click', function(){
    var reason = $.trim($m.find('#rm-reason').val());
    var category = $m.find('#rm-cat').val();
    if(!reason){ $m.find('#rm-reason').css('border-color','var(--bad)').focus(); return; }
    $m.remove();
    if(typeof callback === 'function'){ callback({reason:reason, category:category}); }
  });
}

/* ---- RAG 메타데이터 위젯 HTML 반환 ----
   meta = {chunks, topScore, embedding, contextTokens} */
function ragMetaWidget(meta){
  meta = meta || {};
  var chunks = meta.chunks!=null ? meta.chunks : 5;
  var topScore = meta.topScore!=null ? meta.topScore : 0.86;
  var embedding = meta.embedding || 'HRD-Embed-1B';
  var ctx = meta.contextTokens!=null ? meta.contextTokens : 2048;
  return '<div class="model-meta" style="background:var(--ai-bg)">'
    + '<span class="mm-item"><span class="mm-label">검색 청크</span><span class="mm-value">'+chunks+'개</span></span>'
    + '<span class="mm-item"><span class="mm-label">상위 유사도</span><span class="mm-value">'+topScore+'</span></span>'
    + '<span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">'+embedding+'</span></span>'
    + '<span class="mm-item"><span class="mm-label">컨텍스트</span><span class="mm-value">'+ctx.toLocaleString()+'토큰</span></span>'
    + '</div>';
}

/* ---- 모델 메타데이터 바 HTML 반환 ----
   meta = {model, version, embedding, cutoff, latency, tokens} */
function modelMetaBar(meta){
  meta = meta || {};
  var items = [];
  if(meta.model) items.push('<span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">'+meta.model+(meta.version?('/'+meta.version):'')+'</span></span>');
  if(meta.embedding) items.push('<span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">'+meta.embedding+'</span></span>');
  if(meta.cutoff) items.push('<span class="mm-item"><span class="mm-label">학습기준</span><span class="mm-value">'+meta.cutoff+'</span></span>');
  if(meta.latency!=null) items.push('<span class="mm-item"><span class="mm-label">지연</span><span class="mm-value">'+meta.latency+'ms</span></span>');
  if(meta.tokens) items.push('<span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">'+meta.tokens+'</span></span>');
  return '<div class="model-meta">'+items.join('')+'</div>';
}

/* ---- 토큰 사용량 게이지 HTML 반환 ----
   tokenGauge(12340, 50000) → "12,340 / 50,000 토큰 (24%)" */
function tokenGauge(used, total){
  used = used||0; total = total||1;
  var pct = Math.min(100, Math.round(used/total*100));
  var cls = pct >= 80 ? 'tg-high' : '';
  return '<div class="token-gauge">'
    + '<div class="tg-bar"><i class="'+cls+'" style="width:'+pct+'%"></i></div>'
    + '<div class="tg-label"><span><b>'+used.toLocaleString()+'</b> / '+total.toLocaleString()+' 토큰</span><span>'+pct+'%</span></div>'
    + '</div>';
}

/* ---- 심사 진행 파이프라인 활성 단계 하이라이트 ----
   .review-pipeline .rp-step[data-stage] 중 activeKey 와 일치 → active. */
function bindReviewPipeline(activeKey){
  $('.review-pipeline .rp-step').removeClass('active');
  if(activeKey){
    $('.review-pipeline .rp-step[data-stage="'+activeKey+'"]').addClass('active');
  }
  // 스크롤 동기화
  var $active = $('.review-pipeline .rp-step.active');
  if($active.length){
    try{ $active[0].scrollIntoView({block:'nearest',inline:'center'}); }catch(e){}
  }
}

/* =========================================================
   ★ 글로벌 데모 인터랙션 레이어 (Round 3 통합)
   $.load 로 주입되는 페이지 fragment 까지 위임(catch) 처리.
   페이지 고유 핸들러가 먼저 실행되고, 여기서 남은 dead 요소를 보완.
   ========================================================= */
(function(){
  // 이미 의미 있는 핸들러가 붙은 요소 — catch-all 에서 제외
  var WIRED = '.reanalyze, [data-level], .chip, .fb-btn, .doc-view, .tabs a, .rp-step, .kg-node, .model-row, .vlm-row, #saveBtn, #saveBtnTop, #reanalyzeBtn, #tryBtn, #genRun, #genClear, #ragSearchBtn, #sparqlRun, #reReasonBtn, #chatSend, #newChatBtn, #batchUpload, #docSelect, #genModelSel, #genTemp, #genTopP, .pi-mask, a[href], #roleSwitch, #genFew';
  // 표시용 클릭 가능 요소(현재 100% dead) — 상세 보기 토스트
  var DISPLAY = '.stat, .case-card, .heat-cell, .arch-node, .arch-layer, .wb-phase, .fp-stage, .fp-branch, .rh-cell, .steps .step, .arch-flow, .fp-arrow, .src-list li, .breadcrumb li, table.tbl tbody tr:not(.model-row):not(.vlm-row), tr[data-idx]:not(.model-row):not(.vlm-row), .kw, .tag:not(.cert-badge)';

  function stack(){
    var s = document.getElementById('demoToastStack');
    if(!s){ s = document.createElement('div'); s.id='demoToastStack'; document.body.appendChild(s); }
    return s;
  }
  window.demoToast = function(msg, kind, ms){
    ms = ms || 2000; kind = kind || 'info';
    var s = stack();
    var t = document.createElement('div');
    t.className = 'demo-toast dt-' + kind;
    t.textContent = msg;
    s.appendChild(t);
    setTimeout(function(){ if(t.parentNode){ t.style.transition='opacity .25s,transform .25s'; t.style.opacity='0'; t.style.transform='translateY(6px)'; setTimeout(function(){ if(t.parentNode) t.parentNode.removeChild(t); }, 250); } }, ms);
  };
  function verdictLabel(v){
    return v==='ok' ? '적합' : v==='warn' ? '확인필요' : v==='bad' ? '부적합' : (v||'');
  }

  // 1) 심사 의견 저장 (review 페이지 공통 #saveBtn / #saveBtnTop)
  $(document).on('click', '#saveBtn, #saveBtnTop', function(){
    var v = $('#finalVerdict').is('select') ? $('#finalVerdict').val() : ($('input[name="finalVerdict"]:checked').val() || '');
    window.demoToast('심사 의견이 저장되었습니다' + (v ? ' (판정: '+verdictLabel(v)+')' : ''), 'ok');
  });

  // 2) AI 재검증 (dead id #reanalyzeBtn — class .reanalyze 는 페이지가 처리)
  $(document).on('click', '#reanalyzeBtn', function(){
    var tm = latencyTimer(); tm.start(); setTimeout(function(){ tm.done(); }, 1200);
    window.demoToast('AI 재검증을 수행했습니다(데모)', 'info');
  });

  // 3) 탭 전환 (.tabs a) — 활성 토글 + 대응 패널 표시, 없으면 토스트
  $(document).on('click', '.tabs a', function(e){
    e.preventDefault();
    var $t = $(this), $tabs = $t.closest('.tabs');
    $tabs.find('a').removeClass('active').removeAttr('aria-current');
    $t.addClass('active').attr('aria-current','page');
    var key = $t.data('tab') || $t.attr('href') || $tabs.children('a').index($t.get(0));
    var $panels = $tabs.siblings('[data-panel]');
    if($panels.length){
      $panels.hide();
      var $p = $panels.filter('[data-panel="'+key+'"]');
      if($p.length){ $p.show(); return; }
    }
    window.demoToast('탭: ' + $.trim($t.text()) + ' (데모)', 'info');
  });

  // 4) 최종 판정 변경 (select#finalVerdict / radio[name=finalVerdict])
  $(document).on('change', '#finalVerdict', function(){ window.demoToast('최종 판정: ' + verdictLabel($(this).val()), 'info'); });
  $(document).on('change', 'input[name="finalVerdict"]', function(){ window.demoToast('최종 판정: ' + verdictLabel($(this).val()), 'info'); });

  // 5) 일반 dead 컨트롤 변경 (select/radio/checkbox — wired 제외)
  $(document).on('change', 'select, input[type=radio], input[type=checkbox]', function(e){
    var el = this;
    if($(el).is(WIRED) || $(el).closest(WIRED).length) return;
    if(el.id === 'finalVerdict' || el.name === 'finalVerdict') return;
    var lab = '';
    if(el.id) lab = $('label[for="'+el.id+'"]').first().text();
    if(!lab) lab = $(el).closest('.fld,.p-body,.panel,.stat').find('label,.label,.an-title,.wb-name,.fp-title').first().text();
    lab = $.trim(lab) || '항목';
    window.demoToast(lab + ' — ' + (el.type==='checkbox' ? (el.checked?'설정됨':'해제됨') : '변경됨') + '(데모)', 'info');
  });

  // 6) 일반 dead 버튼/링크 (.btn / a.btn / button.btn) — wired 제외, 키워드 라우팅
  $(document).on('click', '.btn, a.btn, button.btn', function(e){
    var el = this, $b = $(el);
    if($b.is(WIRED) || $b.closest(WIRED).length) return;
    if(el.getAttribute('onclick')) return;           // 인라인 핸들러(wired)
    if($b.is('a[href]')) return;                      // 실제 링크
    var txt = $.trim($b.text());
    if(!txt) return;
    if(/저장/.test(txt)){ window.demoToast('저장되었습니다', 'ok'); return; }
    if(/취소/.test(txt)){ window.demoToast('취소되었습니다', 'info'); return; }
    if(/삭제|제거/.test(txt)){ window.demoToast('삭제되었습니다(데모)', 'warn'); return; }
    if(/PDF|도면|보고서/.test(txt)){ window.print(); return; }
    if(/내보내기|다운로드|엑셀|export/i.test(txt)){ window.demoToast('내보내기를 시작합니다(데모)', 'info'); return; }
    if(/재처리|재인덱싱|재실행|평가 재실행|재분석|재검증|재추론/.test(txt)){
      var tm = latencyTimer(); tm.start(); setTimeout(function(){ tm.done(); }, 1200);
      window.demoToast(txt + '를 수행했습니다(데모)', 'info'); return;
    }
    if(/등록|추가|신규|생성|발급/.test(txt)){ window.demoToast(txt + ' 화면(데모)', 'info'); return; }
    if(/실행|검색|조회|테스트|try/i.test(txt)){ window.demoToast(txt + '(데모)', 'info'); return; }
    window.demoToast(txt + '(데모)', 'info');
  });

  // 7) 표시용 클릭 요소(카드/행/노드…) — 상세 보기 토스트. 내부 버튼 클릭은 제외.
  $(document).on('click', DISPLAY, function(e){
    if($(e.target).closest('.btn, a, button, input, select, .chip, [data-level], .fb-btn, .doc-view, .kg-node, .model-row, .vlm-row, .tabs a, .rp-step, .pi-mask').length) return;
    var $el = $(this);
    if($el.is('.model-row, .vlm-row')) return;
    var lab = $el.find('.an-title, .wb-name, .fp-title, .label, .value, .v-label, .fp-count, .rh-org, .stat .label').first().text();
    if(!lab) lab = $el.clone().children().remove().end().text();
    lab = $.trim(lab).slice(0,36) || '항목';
    window.demoToast(lab + ' — 상세 보기(데모)', 'info');
  });
})();
