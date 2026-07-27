<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-015 생성형 AI 관리 : 모델 조회/상세/프롬프트 템플릿/배포 파이프라인
     [Track D] 신뢰성인증 배지 · 모델파일 무결성 · 토큰게이지 · A/B 테스트 비교 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>시스템 관리</span><span>생성형 AI 관리</span></div>

  <div class="page-head">
    <div>
      <h2>생성형 AI 모델 관리 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-015 · 모델 정보 조회/관리 · 프롬프트 템플릿 · 배포 자동화(CI/CD·롤백)</div>
    </div>
    <div class="actions">
      <button class="btn sm">모델 등록</button>
      <button class="btn sm">롤백</button>
      <button class="btn primary sm">변경사항 배포</button>
    </div>
  </div>

  <!-- AI 신뢰성 인증 배지 -->
  <div style="display:flex;gap:10px;flex-wrap:wrap;margin-bottom:14px">
    <div class="cert-badge">
      <span class="cb-icon"><span class="icon icon-check" aria-hidden="true"></span></span>
      <span class="cb-text"><span class="cb-title">AI 신뢰성 인증 유효</span><span class="cb-sub">인증번호 AI-2026-0142 · 2027-12-31 만료</span></span>
    </div>
    <div class="cert-badge" style="background:var(--gov-blue-light);border-color:#c3d6ea">
      <span class="cb-icon" style="background:var(--gov-blue)"><span class="icon icon-shield" aria-hidden="true"></span></span>
      <span class="cb-text"><span class="cb-title" style="color:var(--gov-blue-dark)">모델 파일 무결성 검증</span><span class="cb-sub">전 모델 서명검증 완료 · 2026-07-25 06:00</span></span>
    </div>
  </div>

  <div class="tabs">
    <a class="active" data-tab="models">모델 목록</a>
    <a data-tab="prompt">프롬프트 템플릿</a>
    <a data-tab="pipeline">배포 파이프라인</a>
    <a data-tab="ab">A/B 테스트</a>
  </div>

  <!-- 모델 목록 -->
  <div class="panel" data-panel="models">
    <div class="p-head">AI 모델 목록 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>등록된 AI 모델 목록 — 모델명, 버전, 유형, 상태, 일일 토큰 사용량, 파일 무결성, 작업</caption>
        <thead>
          <tr><th scope="col">모델명</th><th scope="col">버전</th><th scope="col">유형</th><th scope="col">파라미터</th><th scope="col">상태</th><th scope="col">일일 토큰 사용량</th><th scope="col">파일 무결성</th><th scope="col">작업</th></tr>
        </thead>
        <tbody>
          <tr class="model-row" data-idx="0" style="cursor:pointer">
            <td><b>HRD-LLM-70B</b></td><td>v1.2</td><td><span class="badge neutral">LLM</span></td><td class="num">70B</td>
            <td><span class="badge ok">활성</span></td>
            <td><div class="tg-cell" data-used="12480" data-total="50000"></div></td>
            <td><span class="badge ok">서명검증 <span class="icon icon-check" aria-hidden="true"></span></span> <span class="txt-muted" style="font-size:11px">해시일치</span><div class="txt-muted" style="font-size:11px">06:00 검증</div></td>
            <td><button class="btn ghost sm">상세</button> <button class="btn sm">설정</button></td>
          </tr>
          <tr class="model-row" data-idx="1" style="cursor:pointer">
            <td><b>HRD-VLM-13B</b></td><td>v0.9</td><td><span class="badge neutral">VLM</span></td><td class="num">13B</td>
            <td><span class="badge ok">활성</span></td>
            <td><div class="tg-cell" data-used="3210" data-total="20000"></div></td>
            <td><span class="badge ok">서명검증 <span class="icon icon-check" aria-hidden="true"></span></span> <span class="txt-muted" style="font-size:11px">해시일치</span><div class="txt-muted" style="font-size:11px">06:00 검증</div></td>
            <td><button class="btn ghost sm">상세</button> <button class="btn sm">설정</button></td>
          </tr>
          <tr class="model-row" data-idx="2" style="cursor:pointer">
            <td><b>HRD-Embed-1B</b></td><td>v2.0</td><td><span class="badge neutral">Embedding</span></td><td class="num">1B</td>
            <td><span class="badge ok">활성</span></td>
            <td><div class="tg-cell" data-used="48902" data-total="100000"></div></td>
            <td><span class="badge ok">서명검증 <span class="icon icon-check" aria-hidden="true"></span></span> <span class="txt-muted" style="font-size:11px">해시일치</span><div class="txt-muted" style="font-size:11px">06:00 검증</div></td>
            <td><button class="btn ghost sm">상세</button> <button class="btn sm">설정</button></td>
          </tr>
          <tr class="model-row" data-idx="3" style="cursor:pointer">
            <td><b>HRD-LLM-70B</b></td><td>v1.3-rc</td><td><span class="badge neutral">LLM</span></td><td class="num">70B</td>
            <td><span class="badge warn">배포중</span></td>
            <td class="txt-muted">—</td>
            <td><span class="badge warn">검증대기</span> <span class="txt-muted" style="font-size:11px">배포 후 자동검증</span></td>
            <td><button class="btn ghost sm">상세</button> <button class="btn sm">설정</button></td>
          </tr>
          <tr class="model-row" data-idx="4" style="cursor:pointer">
            <td><b>HRD-LLM-70B</b></td><td>v1.1</td><td><span class="badge neutral">LLM</span></td><td class="num">70B</td>
            <td><span class="badge neutral">비활성</span></td>
            <td class="num">0</td>
            <td><span class="badge ok">서명검증 <span class="icon icon-check" aria-hidden="true"></span></span> <span class="txt-muted" style="font-size:11px">해시일치</span><div class="txt-muted" style="font-size:11px">06:00 검증</div></td>
            <td><button class="btn ghost sm">상세</button> <button class="btn sm">설정</button></td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- A/B 테스트 비교 패널 -->
  <div class="panel" data-panel="ab" style="display:none">
    <div class="p-head">A/B 테스트 비교 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>모델 간 성능 비교 — HRD-LLM-70B v1.3-rc vs v1.2 (최근 7일 샘플 1,280건)</caption>
        <thead><tr><th scope="col">평가지표</th><th scope="col">HRD-LLM-70B v1.2 (현재)</th><th scope="col">HRD-LLM-70B v1.3-rc (후보)</th><th scope="col">차이</th><th scope="col">판정</th></tr></thead>
        <tbody>
          <tr><td>판정 일치율 (심사위)</td><td class="num">91.2%</td><td class="num ok">93.8%</td><td class="ok">+2.6%p</td><td><span class="badge ok">후보 우위</span></td></tr>
          <tr><td>평균 신뢰도</td><td class="num">0.84</td><td class="num ok">0.87</td><td class="ok">+0.03</td><td><span class="badge ok">후보 우위</span></td></tr>
          <tr><td>환각률 (Hallucination)</td><td class="num">2.1%</td><td class="num ok">1.4%</td><td class="ok">-0.7%p</td><td><span class="badge ok">후보 우위</span></td></tr>
          <tr><td>평균 응답시간</td><td class="num">1.18s</td><td class="num warn">1.34s</td><td class="warn">+0.16s</td><td><span class="badge warn">현재 우위</span></td></tr>
          <tr><td>비용 (1K 토큰)</td><td class="num">₩42</td><td class="num">₩42</td><td>—</td><td><span class="badge neutral">동일</span></td></tr>
        </tbody>
      </table>
      <div class="flex" style="padding:12px 16px;gap:8px">
        <button class="btn primary sm">v1.3-rc 배포 승인</button>
        <button class="btn sm">A/B 테스트 연장</button>
        <span class="txt-muted" style="font-size:12px">승인 시 카나리 배포(10% → 50% → 100%) 자동 진행</span>
      </div>
    </div>
  </div>

  <!-- 모델 상세 정보 -->
  <div class="panel" data-panel="models">
    <div class="p-head">모델 상세 정보 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body" id="modelDetail">
        <div class="txt-muted" style="font-size:12px;margin-bottom:6px">선택된 모델</div>
        <div style="font-weight:600;font-size:16px;margin-bottom:12px">HRD-LLM-70B <span class="badge neutral">v1.2</span></div>
        <table class="tbl">
          <caption>선택 모델 상세 정보</caption>
          <tbody>
            <tr><th scope="row">컨텍스트 길이</th><td>32,768 tokens</td></tr>
            <tr><th scope="row">최대 출력 토큰</th><td>4,096 tokens</td></tr>
            <tr><th scope="row">온도(Temperature)</th><td>0.2</td></tr>
            <tr><th scope="row">Top-p</th><td>0.9</td></tr>
            <tr><th scope="row">MMLU</th><td class="ok">78.4</td></tr>
            <tr><th scope="row">IFEval</th><td class="ok">71.2</td></tr>
            <tr><th scope="row">한국어 이해(K-MMLU)</th><td class="ok">69.8</td></tr>
            <tr><th scope="row">배포일</th><td>2026-06-18</td></tr>
            <tr><th scope="row">파일 무결성</th><td><span class="badge ok">서명검증 <span class="icon icon-check" aria-hidden="true"></span> 해시일치</span> <span class="txt-muted" style="font-size:11px">마지막검증 2026-07-25 06:00</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>

  <!-- 프롬프트 템플릿 관리 -->
  <div class="panel" data-panel="prompt" style="display:none">
    <div class="p-head">프롬프트 템플릿 관리 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="fld"><label for="sysPrompt">시스템 프롬프트</label></div>
        <textarea id="sysPrompt" rows="6" style="width:100%;font-family:inherit;font-size:12px;border:1px solid var(--line);border-radius:4px;padding:8px">당신은 직업훈련 심사업무를 보조하는 심사 전문가 AI입니다. 규정·매뉴얼·지침을 근거로 답변하고, 출처(규정명·조항·페이지)를 반드시 제시하십시오. 추측하지 말고 명확하지 않으면 "확인 필요"로 응답하십시오.</textarea>
        <div class="divider"></div>
        <div class="fld"><label>Few-shot 예시</label><button class="btn sm ai" style="margin-left:auto">예시 추가</button></div>
        <ul style="font-size:12px;display:flex;flex-direction:column;gap:6px">
          <li class="tag-list" style="align-items:flex-start;flex-direction:column;gap:4px">
            <div><span class="badge neutral">Q</span> 법정훈련 구분 기준?</div>
            <div><span class="badge ai">A</span> 직업능력개발사업법 시행규칙 제13조에 따라... <span class="txt-muted">(출처: 매뉴얼 p.42)</span></div>
          </li>
          <li class="tag-list" style="align-items:flex-start;flex-direction:column;gap:4px">
            <div><span class="badge neutral">Q</span> 수기출석부 서명 확인?</div>
            <div><span class="badge ai">A</span> VLM이 자필 여부 탐지... <span class="txt-muted">(출처: 매뉴얼 p.88)</span></div>
          </li>
        </ul>
      </div>
    </div>

  <!-- 배포 파이프라인 -->
  <div class="panel" data-panel="pipeline" style="display:none">
    <div class="p-head">배포 자동화 (CI/CD) <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="txt-muted" style="font-size:12px;margin-bottom:8px">HRD-LLM-70B v1.3-rc 배포 상태</div>
      <div class="steps">
        <div class="step done"><span class="n">1</span>대기 <div class="txt-muted" style="font-size:11px;margin-top:2px">2026-07-24 09:00</div></div>
        <div class="step done"><span class="n">2</span>배포중 <div class="txt-muted" style="font-size:11px;margin-top:2px">2026-07-24 10:30</div></div>
        <div class="step active"><span class="n">3</span>활성 <div class="txt-muted" style="font-size:11px;margin-top:2px">검증 중 (90%)</div></div>
        <div class="step"><span class="n">4</span>비활성</div>
        <div class="step"><span class="n">5</span>폐기</div>
      </div>
      <div class="flex">
        <button class="btn sm">일시정지</button>
        <button class="btn sm">이전 버전 롤백</button>
        <span class="txt-muted" style="font-size:12px">롤백 대상: v1.2 (활성)</span>
      </div>
    </div>
  </div>
</div>

<style>
.tg-cell{min-width:140px;max-width:200px}</style>

<script>
(function(){
  // 토큰 게이지 per-model
  if(typeof tokenGauge==='function'){
    $('.tg-cell').each(function(){
      var u = parseInt($(this).data('used'),10) || 0;
      var t = parseInt($(this).data('total'),10) || 1;
      $(this).html(tokenGauge(u, t));
    });
  }

  var detailData = [
    {name:'HRD-LLM-70B', ver:'v1.2', ctx:'32,768', tok:'4,096', temp:'0.2', topp:'0.9', mmlu:'78.4', ifeval:'71.2', kmmlu:'69.8', date:'2026-06-18', integrity:'ok'},
    {name:'HRD-VLM-13B', ver:'v0.9', ctx:'16,384', tok:'2,048', temp:'0.1', topp:'0.95', mmlu:'62.1', ifeval:'58.4', kmmlu:'54.7', date:'2026-05-22', integrity:'ok'},
    {name:'HRD-Embed-1B', ver:'v2.0', ctx:'8,192', tok:'512', temp:'—', topp:'—', mmlu:'—', ifeval:'—', kmmlu:'77.3 (KR-STS)', date:'2026-07-01', integrity:'ok'},
    {name:'HRD-LLM-70B', ver:'v1.3-rc', ctx:'32,768', tok:'4,096', temp:'0.2', topp:'0.9', mmlu:'79.8', ifeval:'73.0', kmmlu:'70.5', date:'2026-07-24', integrity:'pending'},
    {name:'HRD-LLM-70B', ver:'v1.1', ctx:'32,768', tok:'4,096', temp:'0.3', topp:'0.9', mmlu:'75.2', ifeval:'68.1', kmmlu:'66.0', date:'2026-04-30', integrity:'ok'}
  ];
  function integrityHtml(state){
    if(state==='pending') return '<span class="badge warn">검증대기</span> <span class="txt-muted" style="font-size:11px">배포 후 자동검증</span>';
    return '<span class="badge ok">서명검증 <span class="icon icon-check" aria-hidden="true"></span> 해시일치</span> <span class="txt-muted" style="font-size:11px">마지막검증 2026-07-25 06:00</span>';
  }
  $('.model-row').on('click', function(){
    var d = detailData[$(this).data('idx')];
    var ok = function(v){ return v==='—' ? '<td class="txt-muted">—</td>' : '<td class="ok">'+v+'</td>'; };
    $('#modelDetail').html(
      '<div class="txt-muted" style="font-size:12px;margin-bottom:6px">선택된 모델</div>'
      + '<div style="font-weight:600;font-size:16px;margin-bottom:12px">'+d.name+' <span class="badge neutral">'+d.ver+'</span></div>'
      + '<table class="tbl"><caption>선택 모델 상세 정보</caption><tbody>'
      + '<tr><th scope="row">컨텍스트 길이</th><td>'+d.ctx+' tokens</td></tr>'
      + '<tr><th scope="row">최대 출력 토큰</th><td>'+d.tok+' tokens</td></tr>'
      + '<tr><th scope="row">온도(Temperature)</th><td>'+d.temp+'</td></tr>'
      + '<tr><th scope="row">Top-p</th><td>'+d.topp+'</td></tr>'
      + '<tr><th scope="row">MMLU</th>'+ok(d.mmlu)+'</tr>'
      + '<tr><th scope="row">IFEval</th>'+ok(d.ifeval)+'</tr>'
      + '<tr><th scope="row">한국어 이해(K-MMLU)</th>'+ok(d.kmmlu)+'</tr>'
      + '<tr><th scope="row">배포일</th><td>'+d.date+'</td></tr>'
      + '<tr><th scope="row">파일 무결성</th><td>'+integrityHtml(d.integrity)+'</td></tr>'
      + '</tbody></table>'
    );
  });
})();
</script>
