<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-004 과정 구분 분류 : AI 추천 + 신뢰도 + 판정근거 + 사례스플릿뷰 + 입력/추천 비교 (참조 패턴 페이지) --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>심사 업무</span><span>과정 구분 분류</span></div>

  <div class="page-head">
    <div>
      <h2>과정 구분 분류 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-004 · 훈련과정 콘텐츠 자동 추출 → LLM 핵심용어·VLM 분석 → 법정훈련 여부 추천</div>
    </div>
    <div class="actions">
      <button class="btn sm reanalyze">↻ AI 재분석</button>
      <button class="btn sm">📄 리포트 PDF</button>
      <button class="btn primary sm">심사 의견 저장</button>
    </div>
  </div>

  <!-- 심사 대상 요약 -->
  <div class="panel">
    <div class="p-head">심사 대상 과정</div>
    <div class="p-body">
      <div class="grid cols-3">
        <div><div class="txt-muted xs">과정명</div><div style="font-weight:600;margin-top:2px">스마트제조 PLC운용 자동화 실무</div></div>
        <div><div class="txt-muted xs">훈련기관</div><div style="font-weight:600;margin-top:2px">(주)테크엔</div></div>
        <div><div class="txt-muted xs">훈련유형</div><div style="margin-top:2px"><span class="badge neutral">집체</span> <span class="badge neutral">자체</span></div></div>
        <div><div class="txt-muted xs">총 훈련시간</div><div style="margin-top:2px">120시간 (20일)</div></div>
        <div><div class="txt-muted xs">기관 입력 구분</div><div style="margin-top:2px"><span class="badge neutral">직무법정훈련</span></div></div>
        <div><div class="txt-muted xs">접수일</div><div style="margin-top:2px">2026-07-21</div></div>
      </div>
    </div>
  </div>

  <!-- AI 추천 결과 + 신뢰도 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">AI 추천 구분 · 신뢰도 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="model-meta" style="margin-bottom:12px">
          <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
          <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
          <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
          <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.2s</span></span>
          <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,847</span></span>
        </div>
        <div class="verdict ok" style="margin-bottom:14px">
          <div>
            <div class="txt-muted xs">AI 추천 법정훈련 구분</div>
            <div class="v-label">직무법정훈련 (추천)</div>
          </div>
          <div style="margin-left:auto">
            <span class="badge ok">적합</span>
          </div>
        </div>

        <div class="gauge" id="g1">
          <div class="txt-muted xs" style="margin-bottom:4px">AI 신뢰도 점수</div>
          <div class="bar"><i style="width:92%"></i></div>
          <div class="score"><span>0</span><b>92</b><span>100</span></div>
        </div>

        <div class="divider"></div>
        <div class="txt-muted xs" style="margin-bottom:6px">추출된 핵심 키워드 (NLP·LLM)</div>
        <div class="tag-list">
          <span class="kw">PLC</span><span class="kw">자동화</span><span class="kw">스마트제조</span>
          <span class="kw">제어시스템</span><span class="kw">산업용통신</span><span class="kw">FA</span>
          <span class="kw">센서</span><span class="kw">프로그래밍</span>
        </div>
      </div>
    </div>

    <!-- 입력 vs 추천 비교 -->
    <div class="panel">
      <div class="p-head">입력값 vs AI 추천값 비교</div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>기관 입력값과 AI 추천값의 항목별 정합성 비교 표</caption>
          <thead><tr><th>항목</th><th>기관 입력</th><th>AI 추천</th><th>정합성</th></tr></thead>
          <tbody>
            <tr><td>법정훈련 여부</td><td>직무법정훈련</td><td>직무법정훈련</td><td><span class="badge ok">일치</span></td></tr>
            <tr><td>훈련유형</td><td>집체</td><td>집체</td><td><span class="badge ok">일치</span></td></tr>
            <tr><td>대상</td><td>자사근로자</td><td>자사근로자</td><td><span class="badge ok">일치</span></td></tr>
            <tr><td>해당 직무</td><td>기계·금속</td><td>기계·금속 (스마트제조)</td><td><span class="badge ok">일치</span></td></tr>
            <tr><td>최소시간 충족</td><td>120h</td><td>≥ 30h 기준</td><td><span class="badge ok">충족</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 판정 근거 -->
  <div class="panel">
    <div class="p-head">AI 판정 근거 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:12px">
        <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
        <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
        <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
        <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.1s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,620</span></span>
      </div>
      <ul style="font-size:13px;line-height:1.9;padding-left:18px">
        <li>과정명·목표·교과목에서 추출한 핵심 키워드(PLC, 자동화, 스마트제조)가 <b>기계·금속 직군 직무법정훈련 요건</b>과 일치</li>
        <li>총 훈련시간 120h로 직업능력개발사업법 시행규칙 제13조 최소시간(30h) 충족</li>
        <li>과거 3년간 유사 과정 14건 중 13건이 동일 구분으로 판정됨 (유사도 평균 0.87)</li>
        <li>VLM 분석: 첨부 시간표에 취미·재테크 혼입 없음, 전 시간이 직무 관련 내용</li>
      </ul>
    </div>
  </div>

  <!-- 사례 비교 스플릿 뷰 (P1-5) -->
  <div class="panel">
    <div class="p-head">사례 비교 스플릿 뷰 — 현재 건 vs 유사 사례 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:12px">
        <span class="mm-item"><span class="mm-label">검색 청크</span><span class="mm-value">5개</span></span>
        <span class="mm-item"><span class="mm-label">상위 유사도</span><span class="mm-value">0.94</span></span>
        <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
        <span class="mm-item"><span class="mm-label">컨텍스트</span><span class="mm-value">2,048 토큰</span></span>
      </div>
      <div class="case-split">
        <div class="case-card current">
          <div class="cc-head">스마트제조 PLC운용 자동화 실무</div>
          <div class="cc-meta"><span class="kw">PLC</span><span class="kw">자동화</span><span class="kw">스마트제조</span></div>
          <div class="cc-stat">시간 <b>120h</b> · NCS <b>20.0101.01</b></div>
          <div class="cc-stat">판정 <b style="color:var(--ok)">적합</b> · 유사도 <b>—</b></div>
          <div class="cc-diff">현재 심사 대상 건 (기준 케이스)</div>
        </div>
        <div class="case-card">
          <div class="cc-head">PLC 자동제어 실무</div>
          <div class="cc-meta"><span class="kw">PLC</span><span class="kw">제어</span></div>
          <div class="cc-stat">시간 <b>100h</b> · NCS <b>20.0101.01</b></div>
          <div class="cc-stat">판정 <b style="color:var(--ok)">적합</b> · 유사도 <b>0.94</b></div>
          <div class="cc-diff">동일 직군, 총 시간 -20h (30h 최소기준 충족)</div>
        </div>
        <div class="case-card">
          <div class="cc-head">자동화 기초 (키워드 부분일치)</div>
          <div class="cc-meta"><span class="kw">자동화</span><span class="kw">입문</span></div>
          <div class="cc-stat">시간 <b>40h</b> · NCS <b>17.0202.01</b></div>
          <div class="cc-stat">판정 <b style="color:#a07a00">확인필요</b> · 유사도 <b>0.71</b></div>
          <div class="cc-diff">키워드 일치 낮음, 직무관련성 확인필요</div>
        </div>
        <div class="case-card">
          <div class="cc-head">홈카페 바리스타 실무</div>
          <div class="cc-meta"><span class="kw">커피</span><span class="kw">취미</span></div>
          <div class="cc-stat">시간 <b>24h</b> · NCS <b>—</b></div>
          <div class="cc-stat">판정 <b style="color:var(--bad)">부적합</b> · 유사도 <b>0.58</b></div>
          <div class="cc-diff">취미 과정 혼입 탐지 → 부적합</div>
        </div>
      </div>
    </div>
  </div>

  <!-- XAI 설명 -->
  <div class="panel">
    <div class="p-head">AI 결과 설명 (XAI) <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:10px">
        <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
        <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
        <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
        <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.2s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,847</span></span>
      </div>
      <div class="xai">
        <div class="x-title">왜 이 결과가 도출되었나요? <span class="ai-tag">AI 생성</span></div>
        <div class="xai-toggle" style="margin:6px 0">
          <button data-level="summary" aria-pressed="false">요약</button>
          <button data-level="detail" class="active" aria-pressed="true">상세</button>
          <button data-level="expert" aria-pressed="false">전문가</button>
        </div>
        <div class="xai-summary" style="display:none">
          <p style="font-size:13px;margin:6px 0">본 과정은 PLC·자동화·스마트제조 직무능력을 배양하는 기계·금속 직군 직무법정훈련 요건을 충족하므로 적합으로 추천합니다.</p>
        </div>
        <div class="xai-detail">
          <div class="factors">
            <div class="f">NCS 매칭점수<b>88%</b></div>
            <div class="f">키워드 일치율<b>92%</b></div>
            <div class="f">유사사례 일치<b>93%</b></div>
            <div class="f">시간요건 충족<b>100%</b></div>
          </div>
          <p style="font-size:13px;margin:8px 0">본 과정은 PLC·자동화·스마트제조 관련 직무능력을 배양하는 것으로, 기계·금속 직군의 직무법정훈련 요건을 충족합니다. 과거 유사 과정의 판정 이력 및 직무관련성 분석 결과와 일치합니다.</p>
          <div class="txt-muted xs" style="margin-bottom:4px">참조 규정·문서 (RAG 출처)</div>
          <ul class="src-list">
            <li>직업능력개발사업법 시행규칙 제13조 (직무법정훈련 요건)</li>
            <li>과정심사 매뉴얼 p.42 (법정훈련 구분 기준)</li>
            <li>과거 판정사례 DB #P-2024-0388 (PLC 자동제어 실무)</li>
          </ul>
        </div>
        <div class="xai-expert" style="display:none">
          <div class="txt-muted xs" style="margin-bottom:4px">어텐션 가중치 (Top 토큰)</div>
          <div class="tag-list" style="margin-bottom:10px">
            <span class="kw">PLC 0.21</span><span class="kw">자동화 0.18</span><span class="kw">스마트제조 0.16</span><span class="kw">제어시스템 0.11</span>
          </div>
          <div class="txt-muted xs" style="margin-bottom:4px">프롬프트 발췌</div>
          <pre style="font-size:11px;background:#fff;border:1px solid var(--line);border-radius:4px;padding:8px;margin:0 0 10px;white-space:pre-wrap">[과정명] {과정명} [목표] {목표} [교과목] {교과목} → 법정훈련 여부·구분 추천. 키워드 추출 후 NCS 직군 매칭.</pre>
          <div class="txt-muted xs" style="margin-bottom:4px">검색 점수 (RAG Top-3)</div>
          <ul class="src-list">
            <li>제13조 청크 — 유사도 0.91 · 랭크 1</li>
            <li>매뉴얼 p.42 청크 — 유사도 0.86 · 랭크 2</li>
            <li>판정사례 #P-2024-0388 — 유사도 0.83 · 랭크 3</li>
          </ul>
        </div>
      </div>
      <div class="fb-wrap" style="margin-top:10px"></div>
    </div>
  </div>

  <!-- 담당자 의견 -->
  <div class="panel">
    <div class="p-head">담당자 최종 확인</div>
    <div class="p-body">
      <div class="fld">
        <label for="finalVerdict">최종 판정</label>
        <div class="flex">
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictOk" value="ok"> 적합 (AI 판정 수용)</label>
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictWarn" value="warn"> 확인필요 (보완 요청)</label>
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictBad" value="bad"> 부적합</label>
        </div>
      </div>
      <div class="fld" style="align-items:flex-start">
        <label for="opinion" style="margin-top:4px">심사 의견</label>
        <div class="opinion-pad" style="flex:1">
          <div class="opinion-chips">
            <button type="button" class="chip" data-text="직업능력개발사업법 시행규칙 제13조에 의거">법령인용</button>
            <button type="button" class="chip" data-text="보완요청: 시간표 재제출">보완요청: 시간표 재제출</button>
            <button type="button" class="chip" data-text="AI 판정 수용">AI 판정 수용</button>
            <button type="button" class="chip" data-text="부적합: 직무무관">부적합: 직무무관</button>
          </div>
          <textarea id="opinion" rows="3" placeholder="AI 판정에 대한 담당자 의견을 입력하세요 (또는 위 칩을 클릭해 삽입)"></textarea>
        </div>
      </div>
      <div class="flex">
        <button class="btn primary" id="saveBtn">저장</button>
        <button class="btn">취소</button>
        <span class="txt-muted xs">단축키: Alt+S 저장 · Alt+→ 다음 건 · Alt+1/2/3 판정</span>
        <span class="txt-muted xs" style="margin-left:auto">AI 판정은 보조 자료이며, 최종 결정은 심사 담당자가 수행합니다.</span>
      </div>
    </div>
  </div>
</div>

<script>
(function(){
  $('.xai').each(function(){ bindXaiToggle($(this)); });
  // XAI 토글 확장: 수준 변경 시 토스트 피드백 (bindXaiToggle 은 섹션 전환만 담당)
  $('.xai-toggle button[data-level]').on('click', function(){
    var lv = $(this).data('level');
    var label = lv === 'summary' ? '요약' : lv === 'expert' ? '전문가' : '상세';
    window.demoToast('설명 수준: ' + label, 'info');
  });
  $('.fb-wrap').each(function(){ bindFeedback($(this)); });
  $('.opinion-chips .chip').on('click', function(){
    var t = $(this).data('text');
    var $ta = $($(this).closest('.opinion-pad').find('textarea'));
    var v = $ta.val();
    $ta.val(v ? v + ' ' + t : t).focus();
  });
  // .reanalyze — latencyTimer + 완료 토스트 (stub 보완: 기존엔 timer 종료만)
  $('.reanalyze').on('click', function(){
    var tm = latencyTimer(); tm.start();
    setTimeout(function(){ tm.done(); window.demoToast('AI 재분석을 수행했습니다(데모)', 'info'); }, 1200);
  });
  // 판정 선택 시 제안 의견 자동 입력 (빈 textarea 에만, 사용자 입력 보존)
  var verdictOpinion = { ok: 'AI 판정 수용', warn: '보완요청: 시간표 재제출', bad: '부적합: 직무무관' };
  $('input[name="finalVerdict"]').on('change', function(){
    var v = $(this).val();
    var $ta = $('#opinion');
    if (!$ta.val() && verdictOpinion[v]) {
      $ta.val(verdictOpinion[v]);
      window.demoToast('제안 의견 입력: ' + verdictOpinion[v], 'info');
    }
  });
  shortcuts({
    s: function(){ $('#saveBtn').click(); },
    right: nextCase, left: prevCase,
    1: function(){ $('#verdictOk').prop('checked', true).trigger('change'); },
    2: function(){ $('#verdictWarn').prop('checked', true).trigger('change'); },
    3: function(){ $('#verdictBad').prop('checked', true).trigger('change'); }
  });
})();
</script>
