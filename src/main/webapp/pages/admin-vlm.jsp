<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-016 VLM 기본 기능/관리 : 모델 목록·상세·추출 스키마·품질지표·산출물 샘플 뷰어·담당자 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>데이터·품질</span><span>VLM 관리</span></div>

  <div class="page-head">
    <div>
      <h2>VLM(시각언어모델) 관리 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-016 · VLM 모델 조회/상세 · 추출 스키마 관리 · 추출 품질 지표 · 산출물 샘플 뷰어</div>
    </div>
    <div class="actions">
      <div class="cert-badge">
        <span class="cb-icon" aria-hidden="true">✓</span>
        <span class="cb-text"><span class="cb-title">AI 신뢰성 인증</span><span class="cb-sub">유효기간 2026-12-31</span></span>
      </div>
      <button class="btn sm">＋ VLM 등록</button>
      <button class="btn primary sm">설정 저장</button>
    </div>
  </div>

  <!-- VLM 모델 목록 -->
  <div class="panel">
    <div class="p-head">VLM 모델 목록 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>VLM 모델 목록</caption>
        <thead><tr><th>모델명</th><th>버전</th><th>파라미터</th><th>상태</th><th>문자인식률</th><th>표구조 인식률</th><th>작업</th></tr></thead>
        <tbody>
          <tr class="vlm-row" data-idx="0" style="cursor:pointer">
            <td><b>KR-VLM-13B</b></td><td>v1.1</td><td class="num">13B</td>
            <td><span class="badge ok">활성</span></td><td class="num ok">96.2%</td><td class="num ok">91.5%</td>
            <td><button class="btn ghost sm">상세</button> <button class="btn sm">설정</button></td>
          </tr>
          <tr class="vlm-row" data-idx="1" style="cursor:pointer">
            <td><b>KR-VLM-7B</b></td><td>v2.0</td><td class="num">7B</td>
            <td><span class="badge neutral">비활성</span></td><td class="num ok">93.8%</td><td class="num ok">88.1%</td>
            <td><button class="btn ghost sm">상세</button> <button class="btn sm">설정</button></td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>

  <div class="grid cols-2">
    <!-- VLM 상세 패널 -->
    <div class="panel">
      <div class="p-head">VLM 상세 정보 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body" id="vlmDetail">
        <div class="txt-muted" style="font-size:12px;margin-bottom:6px">선택된 모델</div>
        <div style="font-weight:600;font-size:16px;margin-bottom:12px">KR-VLM-13B <span class="badge neutral">v1.1</span></div>
        <table class="tbl">
          <caption>VLM 상세 정보</caption>
          <tbody>
            <tr><th>컨텍스트 길이</th><td>8K tokens</td></tr>
            <tr><th>지원 포맷</th><td>JPG / PNG / PDF / TIFF</td></tr>
            <tr><th>특징</th><td>한국어 문서 인식 최적화 · 필기체/수기서명 인식 · 표/그래프/도면 분석 · 서명/도장 영역 탐지</td></tr>
            <tr><th>처리 성능</th><td>A4 1장 3초 이내 · 동시 50건</td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- 모델 메타데이터 바 -->
    <div class="panel">
      <div class="p-head">모델 메타데이터</div>
      <div class="p-body">
        <div id="vlmMetaBar"></div>
        <div class="divider"></div>
        <div class="grid cols-2" style="gap:10px">
          <div class="stat ok"><div class="label">문자인식률</div><div class="value">96.2<span style="font-size:14px">%</span></div><div class="sub">OCR CER</div></div>
          <div class="stat ok"><div class="label">표구조 정확도</div><div class="value">91.5<span style="font-size:14px">%</span></div><div class="sub">표 셀 인식</div></div>
        </div>
      </div>
    </div>
  </div>

  <!-- 추출 스키마 관리 -->
  <div class="panel">
    <div class="p-head">추출 스키마 관리 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>입력 이미지 유형별 추출 스키마</caption>
        <thead><tr><th>입력 이미지 유형</th><th>추출 필드(스키마)</th><th>신뢰도</th><th>작업</th></tr></thead>
        <tbody>
          <tr><td><span class="badge neutral">자격증</span> 스캔본</td><td>자격명 · 취득일 · 발급기관 · 자격번호</td><td class="num ok">0.97</td><td><button class="btn ghost sm">편집</button></td></tr>
          <tr><td><span class="badge neutral">도면</span></td><td>면적 · 치수 · 단위 · 축척</td><td class="num ok">0.88</td><td><button class="btn ghost sm">편집</button></td></tr>
          <tr><td><span class="badge neutral">출석부</span></td><td>서명상태 · 날짜 · 성명 · 출석여부</td><td class="num ok">0.95</td><td><button class="btn ghost sm">편집</button></td></tr>
          <tr><td><span class="badge neutral">시간표</span></td><td>과목 · 시간 · 강사 · 강의실</td><td class="num ok">0.92</td><td><button class="btn ghost sm">편집</button></td></tr>
          <tr><td><span class="badge neutral">영수증</span></td><td>금액 · 일자 · 거래처 · 항목</td><td class="num ok">0.90</td><td><button class="btn ghost sm">편집</button></td></tr>
        </tbody>
      </table>
      <div class="flex" style="padding:12px 18px"><button class="btn primary sm">＋ 스키마 추가</button><span class="txt-muted" style="font-size:12px">유형별 독립 스키마 · 변경 시 재학습 권장</span></div>
    </div>
  </div>

  <!-- 추출 결과 품질 지표 -->
  <div class="panel">
    <div class="p-head">추출 결과 품질 지표 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="grid cols-4">
        <div class="stat ok"><div class="label">문자인식률</div><div class="value">96.2<span style="font-size:14px">%</span></div><div class="sub">OCR CER 기반</div></div>
        <div class="stat ok"><div class="label">표구조 정확도</div><div class="value">91.5<span style="font-size:14px">%</span></div><div class="sub">셀 병합 인식</div></div>
        <div class="stat ok"><div class="label">서명탐지 정확도</div><div class="value">94.8<span style="font-size:14px">%</span></div><div class="sub">수기서명 여부</div></div>
        <div class="stat ok"><div class="label">이미지 품질 판별</div><div class="value">98.1<span style="font-size:14px">%</span></div><div class="sub">선명도·기울기</div></div>
      </div>
    </div>
  </div>

  <!-- 추출 산출물 샘플 뷰어 -->
  <div class="panel">
    <div class="p-head">추출 산출물 샘플 뷰어 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="grid cols-2">
        <div>
          <div class="txt-muted" style="font-size:12px;margin-bottom:6px">분석 대상 이미지</div>
          <div style="height:340px;background:#eef1f5;border:2px dashed var(--line);border-radius:8px;display:flex;align-items:center;justify-content:center;flex-direction:column;color:var(--muted);font-size:13px;text-align:center;padding:16px">
            <div style="font-size:40px;margin-bottom:8px">📄</div>
            [VLM 분석 대상: 자격증 스캔본]<br>
            <span style="font-size:11px">JPG · 1240×1754 · 300dpi</span>
          </div>
        </div>
        <div>
          <div class="txt-muted" style="font-size:12px;margin-bottom:6px">추출 필드 결과 <span class="ai-tag">AI 생성</span></div>
          <table class="tbl">
            <caption>VLM 추출 결과 필드</caption>
            <thead><tr><th>필드</th><th>추출값</th><th>신뢰도</th></tr></thead>
            <tbody>
              <tr><td>자격명</td><td>스마트제조 엔지니어 1급</td><td class="num ok">0.98</td></tr>
              <tr><td>취득일</td><td>2026-05-18</td><td class="num ok">0.96</td></tr>
              <tr><td>발급기관</td><td>한국산업인력공단</td><td class="num ok">0.99</td></tr>
              <tr><td>자격번호</td><td>2026-05-18-7321</td><td class="num warn">0.82</td></tr>
              <tr><td>서명/도장 탐지</td><td><span class="badge ok">유효 서명 탐지됨</span></td><td class="num ok">0.94</td></tr>
            </tbody>
          </table>
          <div class="divider"></div>
          <div id="vlmFeedback"></div>
        </div>
      </div>
    </div>
  </div>

  <!-- 담당자 패널 -->
  <div class="panel">
    <div class="p-head">담당자 제어</div>
    <div class="p-body">
      <div class="fld">
        <label for="vlmToggle">VLM 모델 활성화</label>
        <select id="vlmToggle" style="min-width:200px">
          <option value="on">활성 (운영 허용)</option>
          <option value="off">비활성 (사용 중지)</option>
        </select>
      </div>
      <div class="fld">
        <label for="vlmOpinion">담당자 의견</label>
        <textarea id="vlmOpinion" rows="3" style="flex:1;min-width:0" placeholder="VLM 추출 품질·운영에 대한 의견을 입력하세요"></textarea>
      </div>
      <div class="flex">
        <button class="btn primary">저장</button>
        <button class="btn">취소</button>
        <span class="txt-muted" style="font-size:12px">저장 시 감사로그에 기록됩니다.</span>
      </div>
    </div>
  </div>
</div>

<script>
(function(){
  var details = [
    {name:'KR-VLM-13B', ver:'v1.1', ctx:'8K', fmt:'JPG / PNG / PDF / TIFF', feat:'한국어 문서 인식 최적화 · 필기체/수기서명 인식 · 표/그래프/도면 분석 · 서명/도장 영역 탐지', perf:'A4 1장 3초 이내 · 동시 50건', ocr:'96.2', table:'91.5'},
    {name:'KR-VLM-7B', ver:'v2.0', ctx:'8K', fmt:'JPG / PNG / PDF', feat:'한국어 문서 인식 · 수기서명 인식 · 표 추출 (경량)', perf:'A4 1장 4.5초 · 동시 30건', ocr:'93.8', table:'88.1'}
  ];

  function renderDetail(i){
    var d = details[i];
    $('#vlmDetail').html(
      '<div class="txt-muted" style="font-size:12px;margin-bottom:6px">선택된 모델</div>'
      + '<div style="font-weight:600;font-size:16px;margin-bottom:12px">'+d.name+' <span class="badge neutral">'+d.ver+'</span></div>'
      + '<table class="tbl"><caption>VLM 상세 정보</caption><tbody>'
      + '<tr><th>컨텍스트 길이</th><td>'+d.ctx+' tokens</td></tr>'
      + '<tr><th>지원 포맷</th><td>'+d.fmt+'</td></tr>'
      + '<tr><th>특징</th><td>'+d.feat+'</td></tr>'
      + '<tr><th>처리 성능</th><td>'+d.perf+'</td></tr>'
      + '</tbody></table>'
    );
    $('#vlmMetaBar').html(modelMetaBar({model:d.name, version:d.ver, embedding:'OCR+추론', cutoff:'8K ctx', latency:3000, tokens:'동시 50건'}));
  }
  renderDetail(0);
  $('.vlm-row').on('click', function(){ renderDetail($(this).data('idx')); });

  bindFeedback($('#vlmFeedback'));
})();
</script>