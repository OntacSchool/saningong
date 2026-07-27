<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-010 문서 분석 및 품질 자동 판별 : 파일 품질 판별 + 시간표 정합성 체크 + 이상치 탐지 + 종합 리포트 --%>
<div id="page-content" data-ai-page="true">
  <nav class="breadcrumb" aria-label="breadcrumb"><ol><li>심사 업무</li><li aria-current="page">문서 분석 및 품질 판별</li></ol></nav>

  <div class="page-head">
    <div>
      <h2>문서 분석 및 품질 자동 판별 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-010 · 파일 품질 판별 + VLM/OCR 추출 + 정합성 체크 + 이상치 탐지 → 종합 리포트</div>
    </div>
    <div class="actions">
      <button class="btn sm" id="reanalyzeBtn"><span aria-hidden="true">↻</span> AI 재분석</button>
      <button class="btn sm"><span aria-hidden="true">📄</span> 리포트 PDF</button>
      <button class="btn primary sm" id="saveBtnTop">심사 의견 저장</button>
    </div>
  </div>

  <div class="ai-notice">
    <b><span aria-hidden="true">✦</span> AI 보조 심사 안내</b> 시간표 문서는 VLM/OCR로 텍스트 추출 후 정규화되며, 형식·일정·승인정보 대조·벡터유사도·이상치 탐지가 자동 수행됩니다. 최종 판정은 담당자가 수행합니다.
  </div>

  <!-- 파일 품질 판별 요약 -->
  <div class="panel">
    <div class="p-head"><h3>분석 대상 문서 · 품질 판별</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:12px">
        <span class="mm-item"><span class="mm-label">VLM</span><span class="mm-value">KR-VLM-14B/v2.1</span></span>
        <span class="mm-item"><span class="mm-label">OCR</span><span class="mm-value">ParaOCR-v3</span></span>
        <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
        <span class="mm-item"><span class="mm-label">학습기준</span><span class="mm-value">2026-06-30</span></span>
        <span class="mm-item"><span class="mm-label">지연</span><span class="mm-value">2.4s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">3,210</span></span>
      </div>
      <div class="grid cols-4">
        <div><div class="txt-muted" style="font-size:12px">파일명</div><div style="font-weight:600;margin-top:2px">시간표_스마트제조PLC.xlsx</div></div>
        <div><div class="txt-muted" style="font-size:12px">유형 판별</div><div style="margin-top:2px"><span class="badge ok ai-tag" style="background:var(--ai-bg);border-color:#cdb8f5;color:var(--ai)">AI 생성</span> <span class="badge ok">시간표</span></div></div>
        <div><div class="txt-muted" style="font-size:12px">해상도/가독성</div><div style="margin-top:2px"><span class="badge ok">양호</span> (300dpi)</div></div>
        <div><div class="txt-muted" style="font-size:12px">혼입내용 분리</div><div style="margin-top:2px"><span class="badge ok">없음</span></div></div>
      </div>
    </div>
  </div>

  <!-- 시간표 뷰어 + 유사도 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head"><h3>시간표 뷰어 (추출 결과)</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>VLM/OCR 추출 시간표 내역</caption>
          <thead><tr><th scope="col">날짜</th><th scope="col">시간</th><th scope="col">과목명</th><th scope="col">강사</th></tr></thead>
          <tbody>
            <tr><th scope="row">2026-08-03 (월)</th><td>09:00-12:00</td><td>PLC 기초 프로그래밍</td><td>김민준</td></tr>
            <tr><th scope="row">2026-08-03 (월)</th><td>13:00-16:00</td><td>센서·구동기 제어</td><td>박서연</td></tr>
            <tr><th scope="row">2026-08-04 (화)</th><td>09:00-12:00</td><td>산업용 통신망</td><td>박서연</td></tr>
            <tr><th scope="row">2026-08-04 (화)</th><td>13:00-16:00</td><td>HMI 화면 구성</td><td>이도현</td></tr>
            <tr><th scope="row">2026-08-05 (수)</th><td>09:00-12:00</td><td>자동화 라인 설계</td><td>김민준</td></tr>
            <tr><th scope="row">2026-08-05 (수)</th><td>13:00-16:00</td><td>실습: 라인 제어</td><td>김민준</td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <div class="panel">
      <div class="p-head"><h3>전산 vs 제출 시간표 유사도</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="gauge" id="simGauge">
          <div class="txt-muted" style="font-size:12px;margin-bottom:4px">벡터 유사도</div>
          <div class="bar"><i style="width:72%"></i></div>
          <div class="score"><span>0</span><b>0.72</b><span>1.0</span></div>
        </div>
        <div class="divider"></div>
        <table class="tbl">
          <caption>전산 시간표와 제출 시간표 정합성 비교</caption>
          <thead><tr><th scope="col">항목</th><th scope="col">전산</th><th scope="col">제출</th><th scope="col">정합성</th></tr></thead>
          <tbody>
            <tr><th scope="row">총 시간</th><td>120h</td><td><span class="hl-bad">108h</span></td><td><span class="badge bad">불일치</span></td></tr>
            <tr><th scope="row">운영방식</th><td>집체</td><td>집체</td><td><span class="badge ok">일치</span></td></tr>
            <tr><th scope="row">개시일</th><td>2026-08-03</td><td>2026-08-03</td><td><span class="badge ok">일치</span></td></tr>
            <tr><th scope="row">종료일</th><td>2026-08-28</td><td><span class="hl-warn">2026-08-26</span></td><td><span class="badge warn">불일치</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 정합성 체크 그리드 -->
  <div class="panel">
    <div class="p-head"><h3>룰 기반 정합성 체크</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>시간표 룰 기반 정합성 체크 결과</caption>
        <thead><tr><th scope="col">체크항목</th><th scope="col">규칙</th><th scope="col">결과</th><th scope="col">심각도</th></tr></thead>
        <tbody>
          <tr><th scope="row">형식 적합성</th><td>표준서식 준수</td><td>준수</td><td><span class="badge ok">정상</span></td></tr>
          <tr><th scope="row">필수값 누락</th><td>과목명/강사/시간 필수</td><td><span class="hl-warn">08-05 13:00 강사공란</span></td><td><span class="badge warn">중</span></td></tr>
          <tr><th scope="row">기간 내 실시</th><td>훈련기간 내 일정</td><td>전 일정 포함</td><td><span class="badge ok">정상</span></td></tr>
          <tr><th scope="row">요일-일자 일치</th><td>표기 요일=실제 요일</td><td><span class="hl-warn">2026-08-05 '목' 표기(실제 수)</span></td><td><span class="badge warn">중</span></td></tr>
          <tr><th scope="row">중복 시간</th><td>동일 강사 중복 배정 금지</td><td><span class="hl-bad">08-05 13:00 김민준 중복</span></td><td><span class="badge bad">상</span></td></tr>
          <tr><th scope="row">총시간 일치</th><td>승인정보 vs 시간표</td><td><span class="hl-bad">승인 120h ≠ 시간표 108h</span></td><td><span class="badge bad">상</span></td></tr>
          <tr><th scope="row">운영방식 일치</th><td>승인정보 vs 시간표</td><td>집체 일치</td><td><span class="badge ok">정상</span></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- 이상치 탐지 + LLM 적정성 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head"><h3>이상치 탐지 결과</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>시간표 이상치 탐지 결과</caption>
          <thead><tr><th scope="col">탐지코드</th><th scope="col">심각도</th><th scope="col">이상내용</th><th scope="col">권고조치</th></tr></thead>
          <tbody>
            <tr><th scope="row">AN-001</th><td><span class="badge bad">상</span></td><td>강사 중복 배정 (김민준, 08-05)</td><td>강사 재배정 필요</td></tr>
            <tr><th scope="row">AN-007</th><td><span class="badge bad">상</span></td><td>총시간 불일치 (12h 부족)</td><td>시간표 보완·재제출</td></tr>
            <tr><th scope="row">AN-014</th><td><span class="badge warn">중</span></td><td>요일-일자 불일치 (08-05)</td><td>요일 표기 정정</td></tr>
            <tr><th scope="row">AN-019</th><td><span class="badge warn">중</span></td><td>필수값 누락 (강사공란 1건)</td><td>강사명 기입</td></tr>
            <tr><th scope="row">AN-022</th><td><span class="badge neutral">하</span></td><td>실습시간 비중 35% (통계적 이상치)</td><td>실습 비중 40% 이상 권고</td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <div class="panel">
      <div class="p-head"><h3>LLM 훈련내용 적정성 판단</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="model-meta" style="margin-bottom:12px">
          <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B/v1.3</span></span>
          <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
          <span class="mm-item"><span class="mm-label">지연</span><span class="mm-value">1.1s</span></span>
          <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">2,043</span></span>
        </div>
        <div class="rag-widget-host" style="margin-bottom:12px"></div>
        <div class="verdict warn" style="margin-bottom:14px">
          <div>
            <div class="txt-muted" style="font-size:12px">훈련내용 적정성</div>
            <div class="v-label">직무 관련성 양호 · 정합성 보완 필요</div>
          </div>
          <div style="margin-left:auto"><span class="badge warn">확인필요</span></div>
        </div>
        <ul style="font-size:13px;line-height:1.9;padding-left:18px">
          <li>전 과목이 PLC·자동화·스마트제조 직무 관련 내용 <span class="ai-tag">AI 생성</span></li>
          <li>취미·재테크·일반교양 혼입 내용 미탐지 <span class="ai-tag">AI 생성</span></li>
          <li>실습과 이론 비율 65:35 (권장 60:40 범위 내)</li>
        </ul>
      </div>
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
        <div class="xai-summary" style="display:none;margin-top:10px;font-size:13px">7개 정합성 항목 중 2 적합, 2 확인필요, 1 부적합(총시간)이며 이상치 5건 탐지되어 종합 판정은 확인필요입니다.</div>
        <div class="xai-detail" style="margin-top:10px">
          <div class="factors">
            <div class="f">OCR 추출 정확도<b>94%</b></div>
            <div class="f">벡터유사도<b>0.72</b></div>
            <div class="f">룰 체크 통과율<b>43%</b></div>
            <div class="f">이상치 탐지 신뢰도<b>89%</b></div>
          </div>
          <p style="font-size:13px;margin:8px 0">시간표 문서의 텍스트를 VLM/OCR로 추출·정규화한 후 7개 항목의 룰 기반 정합성 체크와 통계적·벡터기반 이상치 탐지를 수행했습니다. 강사 중복 배정(상)·총시간 불일치(상)·요일 불일치(중)가 탐지되어 보완이 필요합니다.</p>
          <div class="txt-muted" style="font-size:12px;margin-bottom:4px">참조 규정·문서 (RAG 출처)</div>
          <ul class="src-list">
            <li>훈련실시 신고 매뉴얼 p.56 (시간표 정합성 체크 기준)</li>
            <li>시간표 표준서식 가이드 (항목별 필수값 규칙)</li>
            <li>이상치 탐지 모델 사례 DB #OD-2025-0112</li>
          </ul>
        </div>
        <div class="xai-expert" style="display:none;margin-top:10px;font-size:12px;color:var(--muted);border-top:1px dashed var(--line);padding-top:10px">
          <div><b>Retrieval Top-K 점수:</b> 0.89 / 0.83 / 0.77 / 0.71 / 0.65</div>
          <div style="margin-top:4px"><b>Prompt 발췌:</b> "추출된 시간표에 대해 7개 정합성 룰과 통계적 이상치 탐지를 수행하고 심각도(상/중/하)를 부여하라."</div>
          <div style="margin-top:4px"><b>Attention weights:</b> 총시간 0.27 · 강사중복 0.22 · 요일일치 0.15 · 필수값 0.12</div>
        </div>
        <div class="xai-feedback" style="margin-top:12px"></div>
      </div>
    </div>
  </div>

  <!-- 담당자 의견 -->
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
          <textarea id="opinionText" rows="3" placeholder="AI 판정에 대한 담당자 의견을 입력하세요">총시간 불일치(12h 부족)·강사 중복 배정·요일 표기 오류에 대해 시간표 재제출 요청. 보완 후 재분석 필요.</textarea>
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
  // RAG 메타데이터 위젯 (P1-8 page-specific)
  $('.rag-widget-host').html(ragMetaWidget({chunks:6, topScore:0.89, embedding:'KR-SBERT-v2', contextTokens:2304}));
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
  window.addEventListener('caseNav', function(e){
    var t = $('<div class="latency-toast" style="background:var(--gov-blue-light);border-color:#c3d6ea;color:var(--gov-blue-dark)"><span>'+(e.detail.dir==='next'?'다음 건':'이전 건')+' #'+(e.detail.index+1)+' 로 이동</span></div>');
    $('body').append(t);
    setTimeout(function(){ t.fadeOut(300, function(){ t.remove(); }); }, 2000);
  });
  $('#saveBtn, #saveBtnTop').on('click', function(){ $(this).css('background','var(--ok)'); });
})();
</script>
