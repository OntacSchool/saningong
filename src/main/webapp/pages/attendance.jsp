<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-013 출결 관리 : LMS 연동 + 출결관리시스템 + 수기출석부 OCR 대조 + 수료요건 판단 + 특례/공결 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>심사 업무</span><span>출결 관리</span></div>

  <div class="page-head">
    <div>
      <h2>출결 관리 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-013 · LMS 연동(학습목표/진도/평가) + 출결관리시스템 + 수기출석부 OCR 대조 + 수료요건 자동판단 + 특례/공결</div>
    </div>
    <div class="actions">
      <button class="btn sm reanalyze">↻ AI 재분석</button>
      <button class="btn sm">📄 리포트 PDF</button>
      <button class="btn primary sm">심사 의견 저장</button>
    </div>
  </div>

  <div class="ai-notice">
    <b>✦ AI 보조 심사 안내</b> LMS·출결관리시스템 연동 데이터와 수기출석부 OCR 결과를 대조하여 출석률·수료요건을 자동 판단합니다. 예비군·경조사 공결 및 장기과정 특례도 자동 제공됩니다. 최종 판정은 담당자가 수행합니다.
  </div>

  <!-- 심사 대상 요약 -->
  <div class="panel">
    <div class="p-head">심사 대상 과정</div>
    <div class="p-body">
      <div class="grid cols-4">
        <div><div class="txt-muted xs">훈련과정</div><div style="font-weight:600;margin-top:2px">스마트제조 PLC운용 자동화 실무</div></div>
        <div><div class="txt-muted xs">훈련기간</div><div style="margin-top:2px">2026-08-03 ~ 2026-08-28</div></div>
        <div><div class="txt-muted xs">훈련생</div><div style="margin-top:2px">18명</div></div>
        <div><div class="txt-muted xs">수료기준</div><div style="margin-top:2px">출석률 80% 이상 · 평가 60점 이상</div></div>
      </div>
    </div>
  </div>

  <!-- LMS 연동 + 출결관리시스템 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">LMS 연동 상태 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="model-meta" style="margin-bottom:12px">
          <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
          <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
          <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
          <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">0.9s</span></span>
          <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,360</span></span>
        </div>
        <div class="flex between" style="margin-bottom:12px">
          <div><span class="badge ok">연동됨</span> <span class="txt-muted xs">학습목표·진도·평가·수료요건 수집</span></div>
          <span class="txt-muted xs">최종 동기: 2026-08-29 02:00</span>
        </div>
        <div class="txt-muted xs" style="margin-bottom:6px">훈련생별 학습 진도율</div>
        <table class="tbl">
          <caption>훈련생별 LMS 학습 진도율 표</caption>
          <thead><tr><th>훈련생</th><th>진도율</th></tr></thead>
          <tbody>
            <tr><td>최지훈</td><td><div class="gauge" style="max-width:180px"><div class="bar"><i style="width:100%"></i></div><div class="score"><span>0</span><b>100%</b><span>100</span></div></div></td></tr>
            <tr><td>한예린</td><td><div class="gauge" style="max-width:180px"><div class="bar"><i style="width:95%"></i></div><div class="score"><span>0</span><b>95%</b><span>100</span></div></div></td></tr>
            <tr><td>오준영</td><td><div class="gauge" style="max-width:180px"><div class="bar"><i style="width:78%"></i></div><div class="score"><span>0</span><b>78%</b><span>100</span></div></div></td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">출결관리시스템 연동 · 과거 수강이력 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="flex between" style="margin-bottom:12px">
          <div><span class="badge ok">사용중</span> <span class="txt-muted xs">출결관리시스템 연동 확인</span></div>
        </div>
        <table class="tbl">
          <caption>훈련생별 과거 수강이력 및 중복수강 여부 표</caption>
          <thead><tr><th>훈련생</th><th>과거 수강이력</th><th>중복수강</th></tr></thead>
          <tbody>
            <tr><td>최지훈</td><td>없음</td><td><span class="badge ok">없음</span></td></tr>
            <tr><td>한예린</td><td>PLC입문 (2024)</td><td><span class="badge ok">동일과정 아님</span></td></tr>
            <tr><td>오준영</td><td>스마트제조기초 (2025)</td><td><span class="badge warn">유사과정 이력</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 수기출석부 OCR vs 전산 대조 -->
  <div class="panel">
    <div class="p-head">수기출석부 OCR vs 전산데이터 대조 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:12px">
        <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-OCR-v2.0</span></span>
        <span class="mm-item"><span class="mm-label">이미지해상도</span><span class="mm-value">300dpi</span></span>
        <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.6s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,420</span></span>
      </div>
      <div style="border:1px solid var(--line);border-radius:6px;background:#eef1f5;height:120px;display:flex;align-items:center;justify-content:center;color:var(--muted);font-size:13px;text-align:center;margin-bottom:14px">
        [OCR 분석 대상: 수기출석부 스캔본 · 개인정보 수집동의서 서명 확인]
      </div>
      <table class="tbl">
        <caption>날짜별 OCR 출석과 전산 출석 대조 일치여부 표</caption>
        <thead><tr><th>날짜</th><th>OCR 출석</th><th>전산 출석</th><th>일치여부</th></tr></thead>
        <tbody>
          <tr><td>2026-08-03</td><td>출석 18</td><td>출석 18</td><td><span class="badge ok">일치</span></td></tr>
          <tr><td>2026-08-04</td><td>출석 17 / 결석 1</td><td>출석 17 / 결석 1</td><td><span class="badge ok">일치</span></td></tr>
          <tr><td>2026-08-05</td><td>출석 17 / 결석 1</td><td>출석 18</td><td><span class="hl-warn">불일치 (OCR 결석 1)</span></td></tr>
          <tr><td>2026-08-06</td><td>출석 16 / 공결 2</td><td>출석 16 / 공결 2</td><td><span class="badge ok">일치</span></td></tr>
          <tr><td>2026-08-07</td><td>출석 18</td><td>출석 18</td><td><span class="badge ok">일치</span></td></tr>
        </tbody>
      </table>
      <div class="flex" style="margin-top:10px">
        <span class="badge warn">개인정보 수집동의서 서명: 17/18 확인 (1건 누락)</span>
      </div>
    </div>
  </div>

  <!-- 수료요건 자동판단 + 특례/공결 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">수료요건 자동판단 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="grid cols-3">
          <div class="stat ok"><div class="label">평균 출석률</div><div class="value">88%</div><div class="sub">기준 80% 이상</div></div>
          <div class="stat ok"><div class="label">평균 평가점수</div><div class="value">76</div><div class="sub">기준 60점 이상</div></div>
          <div class="stat warn"><div class="label">수료가능</div><div class="value">17/18</div><div class="sub">1명 출석률 미달</div></div>
        </div>
        <div class="divider"></div>
        <div class="verdict ok">
          <div>
            <div class="txt-muted xs">종합 판정</div>
            <div class="v-label">수료요건 충족 17명 · 미달 1명</div>
          </div>
          <div style="margin-left:auto"><span class="badge warn">확인필요</span></div>
        </div>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">특례 · 공결 현황 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>훈련생별 특례·공결 사유·기간·처리 표</caption>
          <thead><tr><th>훈련생</th><th>사유</th><th>기간</th><th>처리</th></tr></thead>
          <tbody>
            <tr><td>오준영</td><td>예비군훈련</td><td>2026-08-12</td><td><span class="badge ok">공결 인정</span></td></tr>
            <tr><td>한예린</td><td>경조사(조부모상)</td><td>2026-08-14~15</td><td><span class="badge ok">공결 인정</span></td></tr>
            <tr><td>윤서아</td><td>장기과정 특례</td><td>—</td><td><span class="badge neutral">특례 미적용</span></td></tr>
          </tbody>
        </table>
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
        <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.0s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,540</span></span>
      </div>
      <div class="xai">
        <div class="x-title">왜 이 결과가 도출되었나요? <span class="ai-tag">AI 생성</span></div>
        <div class="xai-toggle" style="margin:6px 0">
          <button data-level="summary" aria-pressed="false">요약</button>
          <button data-level="detail" class="active" aria-pressed="true">상세</button>
          <button data-level="expert" aria-pressed="false">전문가</button>
        </div>
        <div class="xai-summary" style="display:none">
          <p style="font-size:13px;margin:6px 0">LMS·OCR 대조로 출석률 88%·평가 76점 산정, 17/18명 수료요건 충족. 08-05 OCR 불일치 1건·출석률 미달 1명은 확인필요입니다.</p>
        </div>
        <div class="xai-detail">
          <div class="factors">
            <div class="f">LMS 연동 신뢰도<b>98%</b></div>
            <div class="f">OCR 대조 정확도<b>91%</b></div>
            <div class="f">출석률 산정<b>100%</b></div>
            <div class="f">공결 인정률<b>100%</b></div>
          </div>
          <p style="font-size:13px;margin:8px 0">LMS·출결관리시스템 연동 데이터와 수기출석부 OCR 결과를 대조하여 출석률·평가점수·수료요건을 자동 판단했습니다. 08-05일 OCR 결석 1건이 전산데이터와 불일치하여 확인이 필요하며, 1명의 출석률이 기준에 미달합니다. 예비군훈련·경조사 공결은 규정에 따라 인정되었습니다.</p>
          <div class="txt-muted xs" style="margin-bottom:4px">참조 규정·문서 (RAG 출처)</div>
          <ul class="src-list">
            <li>직업능력개발사업법 시행규칙 제24조 (수료요건 및 출결관리)</li>
            <li>출결관리 매뉴얼 p.31 (공결·특례 인정 기준)</li>
            <li>OCR 대조 모델 사례 DB #OCR-2025-0203</li>
          </ul>
        </div>
        <div class="xai-expert" style="display:none">
          <div class="txt-muted xs" style="margin-bottom:4px">어텐션 가중치 (Top 토큰)</div>
          <div class="tag-list" style="margin-bottom:10px">
            <span class="kw">출석률 0.23</span><span class="kw">공결 0.16</span><span class="kw">OCR불일치 0.14</span><span class="kw">수료요건 0.12</span>
          </div>
          <div class="txt-muted xs" style="margin-bottom:4px">프롬프트 발췌</div>
          <pre style="font-size:11px;background:#fff;border:1px solid var(--line);border-radius:4px;padding:8px;margin:0 0 10px;white-space:pre-wrap">[LMS진도] {진도율} [OCR출석] {출석/결석} → 출석률 산정, 수료기준(80%/60점) 충족 여부 판단.</pre>
          <div class="txt-muted xs" style="margin-bottom:4px">검색 점수 (RAG Top-3)</div>
          <ul class="src-list">
            <li>제24조 청크 — 유사도 0.90 · 랭크 1</li>
            <li>출결 매뉴얼 p.31 — 유사도 0.85 · 랭크 2</li>
            <li>OCR 사례 #OCR-2025-0203 — 유사도 0.80 · 랭크 3</li>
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
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictOk" value="ok"> 적합 (수료 승인)</label>
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictWarn" value="warn" checked> 확인필요 (OCR 불일치 검토)</label>
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictBad" value="bad"> 부적합</label>
        </div>
      </div>
      <div class="fld" style="align-items:flex-start">
        <label for="opinion" style="margin-top:4px">심사 의견</label>
        <div class="opinion-pad" style="flex:1">
          <div class="opinion-chips">
            <button type="button" class="chip" data-text="직업능력개발사업법 시행규칙 제24조에 의거">법령인용</button>
            <button type="button" class="chip" data-text="보완요청: OCR 불일치 확인">보완요청: OCR 불일치 확인</button>
            <button type="button" class="chip" data-text="AI 판정 수용">AI 판정 수용</button>
            <button type="button" class="chip" data-text="부적합: 수료요건 미달">부적합: 수료요건 미달</button>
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
