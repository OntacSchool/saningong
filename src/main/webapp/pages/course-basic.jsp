<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-003 과정심사 기본정보 확인 : HRD-Net 연계 기본정보 수집·형식오류 자동검증·외부데이터 대조 정합성 판단 --%>
<div id="page-content" data-ai-page="true">
  <nav class="breadcrumb" aria-label="breadcrumb"><ol><li>심사 업무</li><li aria-current="page">과정심사 기본정보 확인</li></ol></nav>

  <div class="page-head">
    <div>
      <h2>과정심사 기본정보 확인 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-003 · HRD-Net 연계 훈련기관 기본정보 자동 수집 → 필수항목 누락·형식오류 자동검증 → 외부데이터 대조 정합성 판단</div>
    </div>
    <div class="actions">
      <button class="btn sm" id="reanalyzeBtn"><span aria-hidden="true">↻</span> AI 재검증</button>
      <button class="btn sm"><span aria-hidden="true">📄</span> 리포트 PDF</button>
      <button class="btn primary sm" id="saveBtnTop">심사 의견 저장</button>
    </div>
  </div>

  <div class="ai-notice"><b><span aria-hidden="true">✦</span> AI 자동검증</b> 본 항목은 AI가 형식규칙·외부데이터 대조를 자동 수행한 결과입니다. 최종 판정은 심사 담당자가 확인합니다.</div>

  <!-- 심사 대상 요약 -->
  <div class="panel">
    <div class="p-head"><h3>심사 대상 훈련기관</h3></div>
    <div class="p-body">
      <div class="grid cols-3">
        <div><div class="txt-muted" style="font-size:12px">훈련기관명</div><div style="font-weight:600;margin-top:2px">(주)테크엔 직업훈련원</div></div>
        <div><div class="txt-muted" style="font-size:12px">사업자등록번호 <span aria-hidden="true">🔒</span></div><div style="font-weight:600;margin-top:2px"><span class="pi-mask" data-real="124-87-54321">***-**-*****</span></div></div>
        <div><div class="txt-muted" style="font-size:12px">HRD-Net 연계상태</div><div style="margin-top:2px"><span class="badge ok">연계 정상</span></div></div>
        <div><div class="txt-muted" style="font-size:12px">대표자 <span aria-hidden="true">🔒</span></div><div style="margin-top:2px"><span class="pi-mask" data-real="김영호">김*</span></div></div>
        <div><div class="txt-muted" style="font-size:12px">접수과정 수</div><div style="margin-top:2px">3건</div></div>
        <div><div class="txt-muted" style="font-size:12px">접수일</div><div style="margin-top:2px">2026-07-21</div></div>
      </div>
      <div class="txt-muted" style="font-size:11px;margin-top:10px">개인정보 조회 시 사유 입력 필요 (3년 보관). 마스킹된 항목 클릭 시 사유 입력 후 노출됩니다.</div>
    </div>
  </div>

  <!-- 종합 판정 + 신뢰도 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head"><h3>AI 종합 판정 · 신뢰도</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="model-meta" style="margin-bottom:12px">
          <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B/v1.3</span></span>
          <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
          <span class="mm-item"><span class="mm-label">학습기준</span><span class="mm-value">2026-06-30</span></span>
          <span class="mm-item"><span class="mm-label">지연</span><span class="mm-value">1.2s</span></span>
          <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,847</span></span>
        </div>
        <div class="verdict warn" style="margin-bottom:14px">
          <div>
            <div class="txt-muted" style="font-size:12px">기본정보 종합 판정</div>
            <div class="v-label">확인필요 (3건 보완 요청)</div>
          </div>
          <div style="margin-left:auto">
            <span class="badge warn">확인필요</span>
          </div>
        </div>

        <div class="gauge">
          <div class="txt-muted" style="font-size:12px;margin-bottom:4px">AI 검증 신뢰도 점수</div>
          <div class="bar"><i style="width:74%"></i></div>
          <div class="score"><span>0</span><b>74</b><span>100</span></div>
        </div>

        <div class="divider"></div>
        <div class="grid cols-4" style="gap:10px">
          <div class="stat ok"><div class="label">적합</div><div class="value" style="font-size:20px">10</div></div>
          <div class="stat warn"><div class="label">확인필요</div><div class="value" style="font-size:20px">3</div></div>
          <div class="stat bad"><div class="label">오류/누락</div><div class="value" style="font-size:20px">1</div></div>
          <div class="stat"><div class="label">총 항목</div><div class="value" style="font-size:20px">14</div></div>
        </div>
      </div>
    </div>

    <!-- 외부데이터 대조 -->
    <div class="panel">
      <div class="p-head"><h3>외부데이터 대조 (HRD-Net vs 입력값)</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>HRD-Net 원본과 기관 입력값의 대조 정합성 결과</caption>
          <thead><tr><th scope="col">대조 항목</th><th scope="col">HRD-Net 원본</th><th scope="col">기관 입력값</th><th scope="col">일치여부</th></tr></thead>
          <tbody>
            <tr><th scope="row">사업자등록번호 <span aria-hidden="true">🔒</span></th><td><span class="pi-mask" data-real="124-87-54321">***-**-*****</span></td><td><span class="pi-mask" data-real="124-87-54321">***-**-*****</span></td><td><span class="badge ok">일치</span></td></tr>
            <tr><th scope="row">대표자명 <span aria-hidden="true">🔒</span></th><td><span class="pi-mask" data-real="김영호">김*</span></td><td><span class="pi-mask" data-real="김영호">김*</span></td><td><span class="badge ok">일치</span></td></tr>
            <tr><th scope="row">소재지</th><td>경기 시흥시 산기대로 51</td><td>경기 시흥시 산기대로 51</td><td><span class="badge ok">일치</span></td></tr>
            <tr><th scope="row">훈련기관명</th><td>(주)테크엔 직업훈련원</td><td><span class="hl-warn">(주)테크엔</span></td><td><span class="badge warn">불일치</span></td></tr>
            <tr><th scope="row">시설면적</th><td>312.5㎡</td><td><span class="hl-bad">미입력</span></td><td><span class="badge bad">불일치</span></td></tr>
            <tr><th scope="row">교·강사 수</th><td>7명</td><td>6명</td><td><span class="badge warn">불일치</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 항목별 자동검증 결과 그리드 -->
  <div class="panel">
    <div class="p-head"><h3>항목별 자동검증 결과</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>과정심사 기본정보 항목별 자동검증 결과</caption>
        <thead><tr><th scope="col">항목</th><th scope="col">입력값</th><th scope="col">검증규칙</th><th scope="col">신뢰도</th><th scope="col">결과</th></tr></thead>
        <tbody>
          <tr><th scope="row">사업자등록번호</th><td>124-87-54321</td><td>숫자 10자리 + 체크섬</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:98%"></i></div><div class="hc-score ok">98</div></div></td><td><span class="badge ok">적합</span></td></tr>
          <tr><th scope="row">대표자</th><td>김영호</td><td>필수입력 (한글 2~20자)</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:95%"></i></div><div class="hc-score ok">95</div></div></td><td><span class="badge ok">적합</span></td></tr>
          <tr><th scope="row">소재지</th><td>경기 시흥시 산기대로 51</td><td>도로명주소 형식</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:92%"></i></div><div class="hc-score ok">92</div></div></td><td><span class="badge ok">적합</span></td></tr>
          <tr><th scope="row">전화번호</th><td><span class="hl-bad">031-1234</span></td><td>지역번호-국번-번호</td><td><div class="heat-cell"><div class="hc-bar"><i class="bad" style="width:30%"></i></div><div class="hc-score bad">30</div></div></td><td><span class="badge bad">오류</span></td></tr>
          <tr><th scope="row">훈련기관명</th><td><span class="hl-warn">(주)테크엔</span></td><td>HRD-Net 등록명과 일치</td><td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:58%"></i></div><div class="hc-score warn">58</div></div></td><td><span class="badge warn">확인필요</span></td></tr>
          <tr><th scope="row">시설면적</th><td><span class="hl-warn">미입력</span></td><td>숫자 + 단위 (≥30㎡)</td><td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:20%"></i></div><div class="hc-score warn">20</div></div></td><td><span class="badge warn">누락</span></td></tr>
          <tr><th scope="row">교·강사 수</th><td><span class="hl-warn">6명</span></td><td>HRD-Net 등록인원 일치</td><td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:62%"></i></div><div class="hc-score warn">62</div></div></td><td><span class="badge warn">확인필요</span></td></tr>
          <tr><th scope="row">훈련과정 수</th><td>3건</td><td>≥1건</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:99%"></i></div><div class="hc-score ok">99</div></div></td><td><span class="badge ok">적합</span></td></tr>
          <tr><th scope="row">이메일</th><td><span class="hl-bad">tech@</span></td><td>이메일 정규식</td><td><div class="heat-cell"><div class="hc-bar"><i class="bad" style="width:15%"></i></div><div class="hc-score bad">15</div></div></td><td><span class="badge bad">오류</span></td></tr>
          <tr><th scope="row">개설신고번호</th><td>2026-31-1234</td><td>YYYY-NN-NNNN 형식</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:96%"></i></div><div class="hc-score ok">96</div></div></td><td><span class="badge ok">적합</span></td></tr>
          <tr><th scope="row">훈련기관 구분</th><td>사업주직업훈련</td><td>코드값 일치</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:97%"></i></div><div class="hc-score ok">97</div></div></td><td><span class="badge ok">적합</span></td></tr>
          <tr><th scope="row">우편번호</th><td>15073</td><td>숫자 5자리</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:98%"></i></div><div class="hc-score ok">98</div></div></td><td><span class="badge ok">적합</span></td></tr>
          <tr><th scope="row">법인등록번호</th><td>(해당없음)</td><td>법인기관 필수</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:90%"></i></div><div class="hc-score ok">90</div></div></td><td><span class="badge neutral">해당없음</span></td></tr>
          <tr><th scope="row">대표자 주민번호 <span aria-hidden="true">🔒</span></th><td><span class="pi-mask" data-real="850101-1******">9******-*******</span></td><td>마스킹 표시</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:95%"></i></div><div class="hc-score ok">95</div></div></td><td><span class="badge ok">적합</span></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- 오류항목 하이라이트 -->
  <div class="panel">
    <div class="p-head"><h3>오류·확인필요 항목 요약</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <ul style="font-size:13px;line-height:1.9;padding-left:18px">
        <li><span class="hl-bad">이메일: tech@</span> — 이메일 형식 오류. 도메인 누락, 기관에 수정 요청 필요</li>
        <li><span class="hl-bad">전화번호: 031-1234</span> — 번호 자리수 부족(국번·번호 누락). 정확한 연락처 재입력 필요</li>
        <li><span class="hl-warn">시설면적: 미입력</span> — 필수항목 누락. 시설도면·증빙 제출 요청 필요</li>
        <li><span class="hl-warn">훈련기관명: (주)테크엔</span> — HRD-Net 등록명 "(주)테크엔 직업훈련원"과 상이. 법인등록부 정정 여부 확인</li>
        <li><span class="hl-warn">교·강사 수: 6명</span> — HRD-Net 7명과 1명 차이. 퇴사자 반영 누락 가능성</li>
      </ul>
    </div>
  </div>

  <!-- XAI 설명 -->
  <div class="panel">
    <div class="p-head"><h3>AI 결과 설명 (XAI)</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="xai">
        <div class="x-title">왜 이 결과가 도출되었나요? <span class="ai-tag">AI 생성</span></div>
        <div class="xai-toggle" role="tablist" aria-label="XAI 상세수준">
          <button type="button" data-level="summary">요약</button>
          <button type="button" data-level="detail">상세</button>
          <button type="button" data-level="expert">전문가</button>
        </div>
        <div class="xai-summary" style="display:none;margin-top:10px;font-size:13px">14개 항목 중 10개 적합, 3개 확인필요, 1개 오류로 종합 판정은 확인필요입니다.</div>
        <div class="xai-detail" style="margin-top:10px">
          <div class="factors">
            <div class="f" onclick="demoToast('형식규칙 적합률 86% — 사업자번호·이메일·전화번호 등 12/14항목 형식 통과','info')">형식규칙 적합률<b>86%</b></div>
            <div class="f" onclick="demoToast('외부데이터 일치율 50% — HRD-Net 대조 6항목 중 3건(기관명·시설면적·강사수) 불일치','warn')">외부데이터 일치율<b>50%</b></div>
            <div class="f" onclick="demoToast('필수항목 누락 1건 — 시설면적 미입력, 증빙 제출 요청 필요','warn')">필수항목 누락<b>1건</b></div>
            <div class="f" onclick="demoToast('체크섬 통과 100% — 사업자등록번호·개설신고번호 체크섬 전항목 통과','ok')">체크섬 통과<b>100%</b></div>
          </div>
          <p style="font-size:13px;margin:8px 0">14개 항목 중 10개 적합, 3개 확인필요(기관명·강사수·시설면적), 1개 형식오류(이메일·전화번호)로 종합 판정은 확인필요입니다. 외부데이터(HRD-Net)와 3개 항목이 불일치하여 보완 요청이 필요합니다.</p>
          <div class="txt-muted" style="font-size:12px;margin-bottom:4px">참조 규정·문서 (RAG 출처)</div>
          <ul class="src-list">
            <li>과정심사 매뉴얼 p.18 (훈련기관 기본정보 필수항목)</li>
            <li>HRD-Net 연계 표준 (사업자번호 체크섬 알고리즘)</li>
            <li>사업자등록정보 진위확인 API (국세청)</li>
          </ul>
        </div>
        <div class="xai-expert" style="display:none;margin-top:10px;font-size:12px;color:var(--muted);border-top:1px dashed var(--line);padding-top:10px">
          <div><b>Retrieval Top-K 점수:</b> 0.91 / 0.88 / 0.84 / 0.79 / 0.72</div>
          <div style="margin-top:4px"><b>Prompt 발췌:</b> "다음 기본정보 14항목에 대해 형식규칙·체크섬·외부대조를 수행하고 항목별 적합/오류/누락을 분류하라."</div>
          <div style="margin-top:4px"><b>Attention weights:</b> 사업자번호 0.21 · 이메일 0.18 · 시설면적 0.16 · 기관명 0.14</div>
        </div>
        <div class="xai-feedback" style="margin-top:12px"></div>
      </div>
    </div>
  </div>

  <!-- DB 참조: 규칙 저장소·검증결과 이력 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head"><h3>검증 규칙 저장소 (DB 참조)</h3></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>기본정보 검증 규칙 저장소 현황</caption>
          <thead><tr><th scope="col">규칙ID</th><th scope="col">항목</th><th scope="col">규칙유형</th><th scope="col">상태</th></tr></thead>
          <tbody>
            <tr><th scope="row">R-BAS-001</th><td>사업자번호</td><td>형식+체크섬</td><td><span class="badge ok">활성</span></td></tr>
            <tr><th scope="row">R-BAS-002</th><td>이메일</td><td>정규식</td><td><span class="badge ok">활성</span></td></tr>
            <tr><th scope="row">R-BAS-003</th><td>훈련기관명</td><td>외부대조</td><td><span class="badge ok">활성</span></td></tr>
            <tr><th scope="row">R-BAS-004</th><td>시설면적</td><td>임계값</td><td><span class="badge ok">활성</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <div class="panel">
      <div class="p-head"><h3>검증결과 이력 (DB 참조)</h3></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>기본정보 검증결과 이력</caption>
          <thead><tr><th scope="col">검증일</th><th scope="col">담당자</th><th scope="col">결과</th></tr></thead>
          <tbody>
            <tr><th scope="row">2026-07-21</th><td>AI 자동</td><td><span class="badge warn">확인필요</span></td></tr>
            <tr><th scope="row">2026-06-15</th><td>이심사</td><td><span class="badge ok">적합</span></td></tr>
            <tr><th scope="row">2026-05-08</th><td>AI 자동</td><td><span class="badge ok">적합</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 담당자 최종 확인 -->
  <div class="panel">
    <div class="p-head"><h3>담당자 최종 확인</h3></div>
    <div class="p-body">
      <div class="fld">
        <label for="finalVerdict">최종 판정</label>
        <select id="finalVerdict">
          <option id="vOpt1" value="ok">적합 (AI 판정 수용)</option>
          <option id="vOpt2" value="warn" selected>확인필요 (보완 요청)</option>
          <option id="vOpt3" value="bad">부적합</option>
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
          <textarea id="opinionText" rows="3" placeholder="AI 판정에 대한 담당자 의견을 입력하세요">이메일·전화번호 형식 오류 및 HRD-Net 불일치 3건(기관명·시설면적·강사수)에 대해 기관 보완 요청. 보완 후 재검증 필요.</textarea>
        </div>
      </div>
      <div class="flex">
        <button class="btn primary" id="saveBtn">저장</button>
        <button class="btn">취소</button>
        <span class="txt-muted" style="font-size:12px">AI 판정은 보조 자료이며, 최종 결정은 심사 담당자가 수행합니다.</span>
        <span class="txt-muted" style="font-size:11px;margin-left:auto">단축키: Alt+S 저장 · Alt+→ 다음 건 · Alt+1/2/3 판정</span>
      </div>
    </div>
  </div>
</div>

<script>
(function(){
  // 개인정보 사유 모달 바인딩 (P3-6)
  $('#page-content').on('click', '.pi-mask', function(){
    var $el = $(this);
    if($el.data('revealed')) return;
    reasonModal(function(result){
      $el.text($el.data('real')).css('color','var(--ok)').data('revealed', true);
      try{ console.log('[PI access]', {field:$el.data('real'), reason:result.reason, category:result.category, ts:new Date().toISOString()}); }catch(e){}
    });
  });
  // 심사 의견 칩 삽입 (P1-6)
  $('#page-content').on('click', '.opinion-chips .chip', function(){
    var txt = $(this).text();
    var $ta = $('#opinionText');
    var cur = $ta.val();
    $ta.val((cur ? cur + ' ' : '') + '[' + txt + '] ').focus();
  });
  // 단축키 (P1-7)
  shortcuts({s:'#saveBtn', right:nextCase, left:prevCase, 1:'#vOpt1', 2:'#vOpt2', 3:'#vOpt3'});
  // XAI 토글 (P1-9)
  bindXaiToggle($('.xai'));
  // AI 피드백 (P1-10)
  bindFeedback($('.xai-feedback'));
  // 다음 건 토스트
  window.addEventListener('caseNav', function(e){
    var t = $('<div class="latency-toast" style="background:var(--gov-blue-light);border-color:#c3d6ea;color:var(--gov-blue-dark)"><span>'+(e.detail.dir==='next'?'다음 건':'이전 건')+' #' + (e.detail.index+1) + ' 로 이동</span></div>');
    $('body').append(t);
    setTimeout(function(){ t.fadeOut(300, function(){ t.remove(); }); }, 2000);
  });
  $('#saveBtn, #saveBtnTop').on('click', function(){ $(this).css('background','var(--ok)'); });
})();
</script>
