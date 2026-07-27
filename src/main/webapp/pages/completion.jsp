<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-012 수료 보고 및 비용 지급 : VLM 증빙 추출 + 서명 탐지 + 비용 서류 검증 + 대조 + 비용지급 판정 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>심사 업무</span><span>수료 보고 및 비용 지급</span></div>

  <div class="page-head">
    <div>
      <h2>수료 보고 및 비용 지급 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-012 · VLM 증빙 추출·정규화 + 서명 탐지(자필/공란/이미지의심) + 훈련비 서류 검증 + 대조 + 비용지급 판정</div>
    </div>
    <div class="actions">
      <button class="btn sm reanalyze">↻ AI 재분석</button>
      <button class="btn sm">📄 리포트 PDF</button>
      <button class="btn primary sm">심사 의견 저장</button>
    </div>
  </div>

  <div class="ai-notice">
    <b>✦ AI 보조 심사 안내</b> 출석부·영수증은 VLM으로 핵심값 추출·정규화되며, 서명 영역 탐지로 자필·공란·이미지붙여넣기 의심을 분류합니다. 최종 비용지급 판정은 담당자가 수행합니다.
  </div>

  <!-- 심사 대상 요약 -->
  <div class="panel">
    <div class="p-head">심사 대상 수료보고</div>
    <div class="p-body">
      <div class="grid cols-3">
        <div><div class="txt-muted xs">훈련과정</div><div style="font-weight:600;margin-top:2px">스마트제조 PLC운용 자동화 실무</div></div>
        <div><div class="txt-muted xs">훈련기관</div><div style="font-weight:600;margin-top:2px">(주)테크엔</div></div>
        <div><div class="txt-muted xs">수료생</div><div style="margin-top:2px">18명 / 정원 20명</div></div>
        <div><div class="txt-muted xs">훈련기간</div><div style="margin-top:2px">2026-08-03 ~ 2026-08-28</div></div>
        <div><div class="txt-muted xs">수료보고일</div><div style="margin-top:2px">2026-08-30</div></div>
        <div><div class="txt-muted xs">지급청구액</div><div style="margin-top:2px">21,600,000원</div></div>
      </div>
    </div>
  </div>

  <!-- 수기출석부 뷰어 + 서명 탐지 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">수기출석부 뷰어 · 서명 하이라이트 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="model-meta" style="margin-bottom:12px">
          <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-VLM-7B v1.1</span></span>
          <span class="mm-item"><span class="mm-label">이미지해상도</span><span class="mm-value">300dpi</span></span>
          <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">2.1s</span></span>
          <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,650</span></span>
        </div>
        <div style="border:1px solid var(--line);border-radius:6px;background:#eef1f5;height:160px;display:flex;align-items:center;justify-content:center;color:var(--muted);font-size:13px;text-align:center;margin-bottom:12px">
          [VLM 분석 대상: 수기출석부 스캔본]<br><span style="font-size:11px">서명 영역 탐지 → 자필 흔적 분류</span>
        </div>
        <table class="tbl">
          <caption>수기출석부 날짜별 서명 상태 표</caption>
          <thead><tr><th>날짜</th><th>서명 상태</th></tr></thead>
          <tbody>
            <tr><td>2026-08-03</td><td><span class="badge ok">자필</span></td></tr>
            <tr><td>2026-08-04</td><td><span class="badge ok">자필</span></td></tr>
            <tr><td>2026-08-05</td><td><span class="badge ok">자필</span></td></tr>
            <tr><td>2026-08-06</td><td><span class="hl-bad">공란</span></td></tr>
            <tr><td>2026-08-07</td><td><span class="hl-warn">이미지붙여넣기 의심</span></td></tr>
            <tr><td>2026-08-10</td><td><span class="badge ok">자필</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">VLM 서명 탐지 결과 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <div class="model-meta" style="margin:0 0 12px;padding-left:18px">
          <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-VLM-7B v1.1</span></span>
          <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">2.1s</span></span>
          <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,650</span></span>
        </div>
        <table class="tbl">
          <caption>VLM 서명 탐지 날짜별 상태·신뢰도·원본위치 표</caption>
          <thead><tr><th>날짜</th><th>서명상태</th><th class="num">탐지신뢰도</th><th>원본위치</th></tr></thead>
          <tbody>
            <tr><td>2026-08-03</td><td><span class="badge ok">정상</span></td><td class="num">96</td><td>p.1 / 3열</td></tr>
            <tr><td>2026-08-04</td><td><span class="badge ok">정상</span></td><td class="num">94</td><td>p.1 / 4열</td></tr>
            <tr><td>2026-08-06</td><td><span class="badge bad">공란</span></td><td class="num">98</td><td>p.2 / 2열</td></tr>
            <tr><td>2026-08-07</td><td><span class="badge warn">주의</span></td><td class="num">72</td><td>p.2 / 4열</td></tr>
            <tr><td>2026-08-10</td><td><span class="badge ok">정상</span></td><td class="num">95</td><td>p.3 / 1열</td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 훈련비 서류 검증 -->
  <div class="panel">
    <div class="p-head">훈련비 서류 검증 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>훈련비 서류명별 제출여부·검증결과 표</caption>
        <thead><tr><th>서류명</th><th>제출여부</th><th>검증결과</th></tr></thead>
        <tbody>
          <tr><td>지출영수증</td><td><span class="badge ok">제출</span></td><td>금액·날짜 정합</td></tr>
          <tr><td>임금대장</td><td><span class="badge ok">제출</span></td><td>작성 확인</td></tr>
          <tr><td>숙식비 증빙</td><td><span class="badge ok">제출</span></td><td>금액 정합</td></tr>
          <tr><td>통상임금확인서</td><td><span class="badge ok">제출</span></td><td>유효기간 내</td></tr>
          <tr><td>계산서</td><td><span class="badge warn">지연</span></td><td><span class="hl-warn">제출기한 초과 (D+3)</span></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- 대조결과 + 사업장정보 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">수강생명단 vs 증빙 대조 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>수강생명단과 증빙명칭 대조 일치여부 표</caption>
          <thead><tr><th>수강생</th><th>증빙명칭</th><th>일치여부</th></tr></thead>
          <tbody>
            <tr><td>최지훈</td><td>최지훈</td><td><span class="badge ok">일치</span></td></tr>
            <tr><td>한예린</td><td>한예린</td><td><span class="badge ok">일치</span></td></tr>
            <tr><td>오준영</td><td>오존영</td><td><span class="hl-warn">오타 의심</span></td></tr>
            <tr><td>윤서아</td><td>—</td><td><span class="hl-bad">증빙 누락</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">사업장정보 · 지급정보</div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>사업장 계좌·우대증빙·지급대상·청구액·검증결과 표</caption>
          <tbody>
            <tr><th style="width:35%">계좌번호</th><td>국민 000-****-1234</td></tr>
            <tr><th>우대증빙</th><td>제출 (중소기업)</td></tr>
            <tr><th>지급대상</th><td>(주)테크엔</td></tr>
            <tr><th>지급청구액</th><td class="num">21,600,000원</td></tr>
            <tr><th>검증결과</th><td><span class="badge warn">계산서 보완 필요</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 비용지급 판정 -->
  <div class="panel">
    <div class="p-head">비용지급 판정 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="verdict warn">
        <div>
          <div class="txt-muted xs">종합 판정</div>
          <div class="v-label">조건부 지급 · 계산서 보완 + 서명 공란 1건 확인 필요</div>
        </div>
        <div style="margin-left:auto"><span class="badge warn">확인필요</span></div>
      </div>
    </div>
  </div>

  <!-- XAI 설명 -->
  <div class="panel">
    <div class="p-head">AI 결과 설명 (XAI) <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:10px">
        <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-VLM-7B v1.1</span></span>
        <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
        <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
        <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">2.1s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,870</span></span>
      </div>
      <div class="xai">
        <div class="x-title">왜 이 결과가 도출되었나요? <span class="ai-tag">AI 생성</span></div>
        <div class="xai-toggle" style="margin:6px 0">
          <button data-level="summary" aria-pressed="false">요약</button>
          <button data-level="detail" class="active" aria-pressed="true">상세</button>
          <button data-level="expert" aria-pressed="false">전문가</button>
        </div>
        <div class="xai-summary" style="display:none">
          <p style="font-size:13px;margin:6px 0">서명 공란 1건·이미지 의심 1건, 계산서 지연, 명칭 대조 오타/누락 각 1건이 확인되어 조건부 지급으로 판정했습니다.</p>
        </div>
        <div class="xai-detail">
          <div class="factors">
            <div class="f">VLM 추출 정확도<b>93%</b></div>
            <div class="f">서명 탐지 신뢰도<b>91%</b></div>
            <div class="f">명칭 대조 일치율<b>75%</b></div>
            <div class="f">서류 제출완료율<b>80%</b></div>
          </div>
          <p style="font-size:13px;margin:8px 0">수기출석부에서 서명 영역을 탐지하여 자필·공란·이미지붙여넣기 의심을 분류한 결과, 공란 1건과 이미지 의심 1건이 발견되었습니다. 훈련비 서류 중 계산서가 제출기한을 초과하였고, 수강생명단-증빙명칭 대조에서 오타 의심 1건·누락 1건이 확인되어 조건부 지급으로 판정했습니다.</p>
          <div class="txt-muted xs" style="margin-bottom:4px">참조 규정·문서 (RAG 출처)</div>
          <ul class="src-list">
            <li>직업능력개발사업법 시행규칙 제23조 (수료보고 및 비용지급)</li>
            <li>비용지급 검증 매뉴얼 p.47 (서명·증빙 대조 기준)</li>
            <li>서명 탐지 모델 사례 DB #SD-2025-0089</li>
          </ul>
        </div>
        <div class="xai-expert" style="display:none">
          <div class="txt-muted xs" style="margin-bottom:4px">어텐션 가중치 (Top 영역)</div>
          <div class="tag-list" style="margin-bottom:10px">
            <span class="kw">서명흔적 0.26</span><span class="kw">공란영역 0.18</span><span class="kw">계산서날짜 0.13</span><span class="kw">명칭문자 0.10</span>
          </div>
          <div class="txt-muted xs" style="margin-bottom:4px">프롬프트 발췌</div>
          <pre style="font-size:11px;background:#fff;border:1px solid var(--line);border-radius:4px;padding:8px;margin:0 0 10px;white-space:pre-wrap">[출석부이미지] 서명 영역 BBox 탐지 → 자필/공란/이미지 분류. 명칭 OCR → 명단 대조(Levenshtein).</pre>
          <div class="txt-muted xs" style="margin-bottom:4px">검색 점수 (RAG Top-3)</div>
          <ul class="src-list">
            <li>제23조 청크 — 유사도 0.92 · 랭크 1</li>
            <li>검증 매뉴얼 p.47 — 유사도 0.87 · 랭크 2</li>
            <li>서명탐지 사례 #SD-2025-0089 — 유사도 0.81 · 랭크 3</li>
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
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictOk" value="ok"> 지급 승인</label>
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictWarn" value="warn" checked> 조건부 지급 (보완 요청)</label>
          <label class="sm"><input type="radio" name="finalVerdict" id="verdictBad" value="bad"> 지급 보류</label>
        </div>
      </div>
      <div class="fld" style="align-items:flex-start">
        <label for="opinion" style="margin-top:4px">심사 의견</label>
        <div class="opinion-pad" style="flex:1">
          <div class="opinion-chips">
            <button type="button" class="chip" data-text="직업능력개발사업법 시행규칙 제23조에 의거">법령인용</button>
            <button type="button" class="chip" data-text="보완요청: 계산서 재제출">보완요청: 계산서 재제출</button>
            <button type="button" class="chip" data-text="AI 판정 수용">AI 판정 수용</button>
            <button type="button" class="chip" data-text="지급보류: 서명 누락">지급보류: 서명 누락</button>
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

  <!-- jQuery $.load() 가 selector 접미사로 <script> 를 stripped 하므로
       페이지 고유 초기화 코드를 img onerror 트리거로 실행 -->
  <img src="data:," alt="" style="display:none" onerror="(function(){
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
  })()">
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
