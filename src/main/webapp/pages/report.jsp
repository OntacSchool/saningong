<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-011 훈련 실시 신고 통합 업무 : 신고기한 계산(사전 7일) + 영역별 심사 + 훈련생 명단 + 비용 검증 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>심사 업무</span><span>훈련 실시 신고 통합 업무</span></div>

  <div class="page-head">
    <div>
      <h2>훈련 실시 신고 통합 업무 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-011 · 신고기한 자동 계산(개시 7일 전 사전신고) + 영역별 심사 + 훈련생 명단 + 훈련비용 검증 (고용보험DB 연계)</div>
    </div>
    <div class="actions">
      <button class="btn sm reanalyze">↻ AI 재분석</button>
      <button class="btn sm">📄 리포트 PDF</button>
      <button class="btn primary sm">심사 의견 저장</button>
    </div>
  </div>

  <div class="ai-notice">
    <b>✦ AI 보조 심사 안내</b> 신고기한은 훈련개시 7일 전(사전신고, 영업일 기준)으로 자동 계산되며, 훈련내용·훈련생·훈련비용 영역이 LLM·DB 연계로 분석됩니다. 최종 판정은 담당자가 수행합니다.
  </div>

  <!-- 신고기한 계산 + 개설일정 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">신고기한 자동 계산 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="model-meta" style="margin-bottom:12px">
          <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
          <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
          <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
          <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">0.8s</span></span>
          <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,240</span></span>
        </div>
        <div class="grid cols-3">
          <div class="stat"><div class="label">훈련개시일</div><div class="value" style="font-size:18px">2026-08-03</div></div>
          <div class="stat"><div class="label">신고마감일(영업일)</div><div class="value" style="font-size:18px">2026-07-27</div><div class="sub">개시 7일 전, 영업일 기준</div></div>
          <div class="stat warn"><div class="label">현재 상태</div><div class="value" style="font-size:18px">D-3</div><div class="sub">사전신고 마감 임박</div></div>
        </div>
        <div class="divider"></div>
        <div class="fld"><label for="calcBasis">계산 근거</label><span id="calcBasis" class="txt-muted sm">개시일 -7일(사전신고), 영업일 기준 → 2026-07-27. 주말·공휴일 제외 차순 영업일 산출</span></div>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">HRD-Net 개설일정 자동 등록 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>분기별 HRD-Net 개설일정 등록상태 표</caption>
          <thead><tr><th>분기</th><th>개시일</th><th>종료일</th><th>등록상태</th></tr></thead>
          <tbody>
            <tr><td>2026 3분기</td><td>2026-08-03</td><td>2026-08-28</td><td><span class="badge ok">등록완료</span></td></tr>
            <tr><td>2026 4분기</td><td>2026-10-05</td><td>2026-10-30</td><td><span class="badge warn">등록대기</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 영역별 심사 (탭) -->
  <div class="panel">
    <div class="p-head">영역별 심사결과 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="tabs">
        <a class="active" data-tab="period">실시기간</a>
        <a data-tab="content">훈련내용</a>
        <a data-tab="trainee">훈련생</a>
        <a data-tab="cost">훈련비용</a>
      </div>

      <!-- 실시기간 -->
      <div data-panel="period">
        <div class="verdict ok" style="margin-bottom:14px">
          <div>
            <div class="txt-muted xs">실시기간 종합</div>
            <div class="v-label">적합 · 훈련기간·일정 요건 충족</div>
          </div>
          <div style="margin-left:auto"><span class="badge ok">적합</span></div>
        </div>
        <table class="tbl">
          <caption>실시기간 심사 체크항목·기준·결과·판정 표</caption>
          <thead><tr><th>체크항목</th><th>기준</th><th>결과</th><th>판정</th></tr></thead>
          <tbody>
            <tr><td>훈련기간</td><td>20일 (120h)</td><td>승인정보 일치</td><td><span class="badge ok">적합</span></td></tr>
            <tr><td>시간표 표준서식</td><td>표준서식 준수</td><td>준수</td><td><span class="badge ok">적합</span></td></tr>
            <tr><td>주당 훈련시간</td><td>≤ 40h/주</td><td>30h/주</td><td><span class="badge ok">적합</span></td></tr>
          </tbody>
        </table>
      </div>

      <!-- 훈련내용 (종합 요약) -->
      <div data-panel="content" style="display:none">
        <div class="verdict ok" style="margin-bottom:14px">
          <div>
            <div class="txt-muted xs">훈련내용 종합</div>
            <div class="v-label">적합 · 직무 관련성 충족, 취미/재테크 혼입 없음</div>
          </div>
          <div style="margin-left:auto"><span class="badge ok">적합</span></div>
        </div>
        <p class="txt-muted xs" style="margin:0">상세 체크항목은 하단 '훈련내용 심사' 패널 참조</p>
      </div>

      <!-- 훈련생 (종합 요약) -->
      <div data-panel="trainee" style="display:none">
        <div class="verdict warn" style="margin-bottom:14px">
          <div>
            <div class="txt-muted xs">훈련생 종합</div>
            <div class="v-label">확인필요 · 고용보험DB 연계 3/4, 타과정 시간중복 1명 탐지</div>
          </div>
          <div style="margin-left:auto"><span class="badge warn">확인필요</span></div>
        </div>
        <p class="txt-muted xs" style="margin:0">상세 명단은 하단 '훈련생 명단' 패널 참조</p>
      </div>

      <!-- 훈련비용 (종합 요약) -->
      <div data-panel="cost" style="display:none">
        <div class="verdict bad" style="margin-bottom:14px">
          <div>
            <div class="txt-muted xs">훈련비용 종합</div>
            <div class="v-label">부적합 · 비용지원 사업장 고용보험DB 불일치</div>
          </div>
          <div style="margin-left:auto"><span class="badge bad">부적합</span></div>
        </div>
        <p class="txt-muted xs" style="margin:0">상세 체크항목은 하단 '훈련비용 심사' 패널 참조</p>
      </div>
    </div>
  </div>

  <!-- 훈련내용 / 훈련비용 (요약) -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">훈련내용 심사 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>훈련내용 심사 체크항목·결과·판정 표</caption>
          <thead><tr><th>체크항목</th><th>결과</th><th>판정</th></tr></thead>
          <tbody>
            <tr><td>훈련내용-직무 관련성 (LLM)</td><td>스마트제조 직군 관련</td><td><span class="badge ok">적합</span></td></tr>
            <tr><td>취미/재테크 사전분류</td><td>혼입 없음</td><td><span class="badge ok">적합</span></td></tr>
            <tr><td>첨부 서류 정당성</td><td>재수강사유서 정당</td><td><span class="badge ok">적합</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">훈련비용 심사 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>훈련비용 심사 체크항목·결과·판정 표</caption>
          <thead><tr><th>체크항목</th><th>결과</th><th>판정</th></tr></thead>
          <tbody>
            <tr><td>훈련비용 확인</td><td>산정내역 적정</td><td><span class="badge ok">적합</span></td></tr>
            <tr><td>비용수급 사업장 일치</td><td>고용보험DB 일치</td><td><span class="badge ok">적합</span></td></tr>
            <tr><td>비용지원 사업장 일치</td><td><span class="hl-bad">고용보험DB 불일치</span></td><td><span class="badge bad">부적합</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 훈련생 명단 -->
  <div class="panel">
    <div class="p-head">훈련생 명단 일괄 등록/변경</div>
    <div class="p-body">
      <div class="search-bar">
        <button class="btn sm primary">+ 일괄 등록</button>
        <button class="btn sm">일괄 변경</button>
        <button class="btn sm">엑셀 업로드</button>
        <span class="txt-muted xs" style="margin-left:auto">고용보험DB · 지원대상 연계 자동 검증</span>
      </div>
      <table class="tbl">
        <caption>훈련생 명단별 주민번호·고용보험연계·지원대상·시간중복 표</caption>
        <thead><tr><th>이름</th><th>주민번호</th><th>고용보험연계</th><th>지원대상</th><th>시간중복</th></tr></thead>
        <tbody>
          <tr><td>최지훈</td><td>900101-2******</td><td><span class="badge ok">연계됨</span></td><td>일반</td><td><span class="badge ok">없음</span></td></tr>
          <tr><td>한예린</td><td>950505-2******</td><td><span class="badge ok">연계됨</span></td><td>우대대상</td><td><span class="badge ok">없음</span></td></tr>
          <tr><td>오준영</td><td>880812-1******</td><td><span class="badge ok">연계됨</span></td><td>일반</td><td><span class="hl-warn">타과정 08-10 중복</span></td></tr>
          <tr><td>윤서아</td><td>920330-2******</td><td><span class="badge bad">미연계</span></td><td>—</td><td><span class="badge ok">없음</span></td></tr>
        </tbody>
      </table>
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
        <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">0.8s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,240</span></span>
      </div>
      <div class="xai">
        <div class="x-title">왜 이 결과가 도출되었나요? <span class="ai-tag">AI 생성</span></div>
        <div class="xai-toggle" style="margin:6px 0">
          <button data-level="summary" aria-pressed="false">요약</button>
          <button data-level="detail" class="active" aria-pressed="true">상세</button>
          <button data-level="expert" aria-pressed="false">전문가</button>
        </div>
        <div class="xai-summary" style="display:none">
          <p style="font-size:13px;margin:6px 0">사전신고 기한(개시 7일 전)은 충족 예정이나, 훈련비용 비용지원 사업장이 고용보험DB와 불일치하여 확인필요로 판정되었습니다.</p>
        </div>
        <div class="xai-detail">
          <div class="factors">
            <div class="f">신고기한 계산 정확도<b>100%</b></div>
            <div class="f">훈련생 DB연계율<b>75%</b></div>
            <div class="f">비용 일치율<b>67%</b></div>
            <div class="f">시간중복 탐지<b>89%</b></div>
          </div>
          <p style="font-size:13px;margin:8px 0">신고기한은 훈련개시 7일 전(사전신고, 영업일 기준)으로 자동 계산되었으며(D-3 임박), 훈련비용 영역에서 비용지원 사업장이 고용보험DB와 불일치하여 부적합으로 판정되었습니다. 훈련생 1명의 타과정 시간 중복이 탐지되었습니다.</p>
          <div class="txt-muted xs" style="margin-bottom:4px">참조 규정·문서 (RAG 출처)</div>
          <ul class="src-list">
            <li>직업능력개발사업법 시행규칙 제15조 (실시신고 기한 · 개시 7일 전 사전신고)</li>
            <li>훈련비용 산정 매뉴얼 p.34 (비용수급·지원 사업장 기준)</li>
            <li>고용보험 DB 연계 규격 v2.1</li>
          </ul>
        </div>
        <div class="xai-expert" style="display:none">
          <div class="txt-muted xs" style="margin-bottom:4px">어텐션 가중치 (Top 토큰)</div>
          <div class="tag-list" style="margin-bottom:10px">
            <span class="kw">사전신고 0.20</span><span class="kw">영업일 0.16</span><span class="kw">비용지원 0.14</span><span class="kw">DB연계 0.11</span>
          </div>
          <div class="txt-muted xs" style="margin-bottom:4px">프롬프트 발췌</div>
          <pre style="font-size:11px;background:#fff;border:1px solid var(--line);border-radius:4px;padding:8px;margin:0 0 10px;white-space:pre-wrap">[개시일] {2026-08-03} → 개시 -7일(영업일) 사전신고 마감일 산정. 비용지원 사업장 DB 대조.</pre>
          <div class="txt-muted xs" style="margin-bottom:4px">검색 점수 (RAG Top-3)</div>
          <ul class="src-list">
            <li>제15조 청크 — 유사도 0.93 · 랭크 1</li>
            <li>비용산정 매뉴얼 p.34 — 유사도 0.85 · 랭크 2</li>
            <li>고용보험 연계규격 — 유사도 0.79 · 랭크 3</li>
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
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictWarn" value="warn" checked> 확인필요 (보완 요청)</label>
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictBad" value="bad"> 부적합</label>
        </div>
      </div>
      <div class="fld" style="align-items:flex-start">
        <label for="opinion" style="margin-top:4px">심사 의견</label>
        <div class="opinion-pad" style="flex:1">
          <div class="opinion-chips">
            <button type="button" class="chip" data-text="직업능력개발사업법 시행규칙 제15조에 의거">법령인용</button>
            <button type="button" class="chip" data-text="보완요청: 비용지원 사업장 정정">보완요청: 비용지원 사업장 정정</button>
            <button type="button" class="chip" data-text="AI 판정 수용">AI 판정 수용</button>
            <button type="button" class="chip" data-text="부적합: 기한 초과">부적합: 기한 초과</button>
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
  $('.fb-wrap').each(function(){ bindFeedback($(this)); });
  $('.opinion-chips .chip').on('click', function(){
    var t = $(this).data('text');
    var $ta = $($(this).closest('.opinion-pad').find('textarea'));
    var v = $ta.val();
    $ta.val(v ? v + ' ' + t : t).focus();
  });
  $('.reanalyze').on('click', function(){ var tm = latencyTimer(); tm.start(); setTimeout(tm.done, 1200); });
  shortcuts({
    s: function(){ $('#saveBtn').click(); },
    right: nextCase, left: prevCase,
    1: function(){ $('#verdictOk').prop('checked', true).trigger('change'); },
    2: function(){ $('#verdictWarn').prop('checked', true).trigger('change'); },
    3: function(){ $('#verdictBad').prop('checked', true).trigger('change'); }
  });
})();
</script>
