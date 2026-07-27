<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-005 훈련대상 적정성 판단 : LLM/VLM 비정형 분석·훈련유형·대상 자동분류·증빙검토·규칙기반 적정성 판단 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>심사 업무</span><span>훈련대상 적정성 판단</span></div>

  <div class="page-head">
    <div>
      <h2>훈련대상 적정성 판단 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-005 · LLM/VLM 비정형 훈련정보 분석 → 훈련유형·대상 자동분류 → 증빙 1차 검토·점검포인트 → 규칙기반 적정성 판단</div>
    </div>
    <div class="actions">
      <button class="btn sm reanalyze">↻ AI 재분석</button>
      <button class="btn sm">📄 리포트 PDF</button>
      <button class="btn primary sm">심사 의견 저장</button>
    </div>
  </div>

  <div class="ai-notice"><b>✦ AI 비정형 분석</b> 첨부서류 및 훈련계획서의 비정형 정보를 LLM/VLM이 추출·분석한 결과입니다. 최종 판정은 심사 담당자가 수행합니다.</div>

  <!-- 심사 대상 요약 -->
  <div class="panel">
    <div class="p-head">심사 대상 과정</div>
    <div class="p-body">
      <div class="grid cols-3">
        <div><div class="txt-muted xs">과정명</div><div style="font-weight:600;margin-top:2px">스마트제조 PLC운용 자동화 실무</div></div>
        <div><div class="txt-muted xs">훈련기관</div><div style="font-weight:600;margin-top:2px">(주)테크엔 직업훈련원</div></div>
        <div><div class="txt-muted xs">기관 입력 대상</div><div style="margin-top:2px"><span class="badge neutral">타사근로자</span> <span class="badge neutral">위탁</span></div></div>
        <div><div class="txt-muted xs">총 훈련시간</div><div style="margin-top:2px">120시간 (20일)</div></div>
        <div><div class="txt-muted xs">대상 인원</div><div style="margin-top:2px">18명</div></div>
        <div><div class="txt-muted xs">접수일</div><div style="margin-top:2px">2026-07-21</div></div>
      </div>
    </div>
  </div>

  <!-- 훈련유형 분류 카드 -->
  <div class="panel">
    <div class="p-head">훈련유형 · 대상 자동 분류 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:12px">
        <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
        <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
        <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
        <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.4s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">2,103</span></span>
      </div>
      <div class="grid cols-4">
        <div class="stat">
          <div class="label">훈련형태</div>
          <div class="value" style="font-size:18px">집체</div>
          <div class="sub"><span class="badge ok">적합</span> · 신뢰도 95%</div>
        </div>
        <div class="stat">
          <div class="label">운영방식</div>
          <div class="value" style="font-size:18px">위탁</div>
          <div class="sub"><span class="badge ok">적합</span> · 신뢰도 91%</div>
        </div>
        <div class="stat">
          <div class="label">대상 근로자</div>
          <div class="value" style="font-size:18px">타사근로자</div>
          <div class="sub"><span class="badge warn">확인필요</span> · 신뢰도 74%</div>
        </div>
        <div class="stat">
          <div class="label">국적 구분</div>
          <div class="value" style="font-size:18px">내국인</div>
          <div class="sub"><span class="badge ok">적합</span> · 신뢰도 98%</div>
        </div>
      </div>

      <div class="divider"></div>
      <div class="txt-muted xs" style="margin-bottom:6px">AI 분류 근거 (LLM/VLM)</div>
      <ul style="font-size:13px;line-height:1.9;padding-left:18px">
        <li><b>집체</b>: 훈련계획서 시간표상 전 일정이 기관 강의장 출석 기반, 원격(LMS) 기반 시간 0시간</li>
        <li><b>위탁</b>: 위탁계약서 첨부, 수탁기관 (주)테크엔과 위탁기관 (주)스마트팩토리솔루션 명시</li>
        <li><b>타사근로자</b>: 재직증명서 18명 중 9명이 위탁기간 소속, 타사 위탁훈련 요건 검토 필요</li>
        <li><b>내국인</b>: 외국인 고용허가명부 대조 결과 전원 내국인 근로자</li>
      </ul>
    </div>
  </div>

  <!-- 증빙서류 검토 그리드 -->
  <div class="panel">
    <div class="p-head">첨부 증빙서류 검토 결과 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>첨부 증빙서류별 제출여부·VLM 추출 정보·검토결과·점검포인트 표</caption>
        <thead><tr><th>증빙서류</th><th>제출여부</th><th>VLM 추출 정보</th><th>검토결과</th><th>점검포인트</th></tr></thead>
        <tbody>
          <tr>
            <td>재직증명서</td><td><span class="badge ok">제출</span></td>
            <td>18명 전원, 최근 3개월 재적</td>
            <td><span class="badge ok">적합</span></td>
            <td>위탁기관 소속 9명 사업장번호 확인 필요</td>
          </tr>
          <tr>
            <td>고용보험가입확인</td><td><span class="badge ok">제출</span></td>
            <td>18명 가입이력 확인</td>
            <td><span class="badge ok">적합</span></td>
            <td>위탁기관 피보험자격 취득일 3개월 경과 충족</td>
          </tr>
          <tr>
            <td>위탁계약서</td><td><span class="badge ok">제출</span></td>
            <td>위탁기관·수탁기관·훈련과정 명시</td>
            <td><span class="badge warn">확인필요</span></td>
            <td><span class="hl-warn">위탁기간(2026.08~12)과 훈련일정 불일치</span>, 계약서 갱신 여부 확인</td>
          </tr>
          <tr>
            <td>훈련수강신청서</td><td><span class="badge ok">제출</span></td>
            <td>18명 서명 완료</td>
            <td><span class="badge ok">적합</span></td>
            <td>개인정보 동의서 포함</td>
          </tr>
          <tr>
            <td>외국인 근로자 명부</td><td><span class="badge neutral">해당없음</span></td>
            <td>—</td>
            <td><span class="badge neutral">해당없음</span></td>
            <td>전원 내국인</td>
          </tr>
          <tr>
            <td>사업주 훈련지원 신청서</td><td><span class="badge ok">제출</span></td>
            <td>신청 금액 명시</td>
            <td><span class="badge ok">적합</span></td>
            <td>지원대상 요건 충족</td>
          </tr>
          <tr>
            <td>훈련위탁 동의서</td><td><span class="badge bad">미제출</span></td>
            <td>—</td>
            <td><span class="badge bad">부적합</span></td>
            <td><span class="hl-bad">타사근로자 9명 훈련위탁 동의서 누락</span>, 보완 요청 필수</td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- LLM 직무관련성 + 타사 증빙 점검포인트 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">LLM 직무관련성 판단 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="model-meta" style="margin-bottom:12px">
          <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
          <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
          <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
          <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.3s</span></span>
          <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,980</span></span>
        </div>
        <div class="gauge" style="max-width:220px">
          <div class="txt-muted xs" style="margin-bottom:4px">직무관련성 점수</div>
          <div class="bar"><i style="width:88%"></i></div>
          <div class="score"><span>0</span><b>88</b><span>100</span></div>
        </div>
        <div class="divider"></div>
        <ul style="font-size:13px;line-height:1.9;padding-left:18px">
          <li>위탁기관 (주)스마트팩토리솔루션의 주업종(자동화설비 제조)과 훈련내용(PLC·자동화)이 직접 연관</li>
          <li>수강 근로자 직무코드(스마트제조 운용)와 훈련목표 일치</li>
          <li>훈련 완료 후 직무 적용 가능성 높음 (사업장 PLC 설비 보유)</li>
        </ul>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">타사근로자 증빙 1차 검토 · 점검포인트 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="verdict warn" style="margin-bottom:12px">
          <div>
            <div class="txt-muted xs">타사 위탁훈련 요건 충족</div>
            <div class="v-label">확인필요 (1건 누락)</div>
          </div>
          <div style="margin-left:auto"><span class="badge warn">확인필요</span></div>
        </div>
        <ul style="font-size:13px;line-height:1.9;padding-left:18px">
          <li><span class="hl-warn">위탁계약서 위탁기간과 훈련일정 불일치</span> — 계약서 갱신/정정 필요</li>
          <li><span class="hl-bad">타사근로자 훈련위탁 동의서 9건 누락</span> — 보완 요청 필수</li>
          <li>위탁기관-수탁기관 자본·경영상 지배관계 없음 (지배관계 위탁훈련 제한 해당없음)</li>
          <li>위탁기관 근로자 9명 전원 고용보험 3개월 이상 가입 충족</li>
        </ul>
      </div>
    </div>
  </div>

  <!-- 규칙기반 적정성 + 과거사례 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">규칙기반 적정성 판단 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>검토 항목별 규칙 기준 및 결과 표</caption>
          <thead><tr><th>검토 항목</th><th>규칙</th><th>결과</th></tr></thead>
          <tbody>
            <tr><td>훈련시간 최소기준</td><td>≥30h</td><td><span class="badge ok">충족 (120h)</span></td></tr>
            <tr><td>위탁계약서 제출</td><td>필수</td><td><span class="badge ok">제출</span></td></tr>
            <tr><td>훈련위탁 동의서</td><td>타사 전원</td><td><span class="badge bad">9건 누락</span></td></tr>
            <tr><td>고용보험 3개월</td><td>위탁근로자</td><td><span class="badge ok">충족</span></td></tr>
            <tr><td>지배관계 위탁제한</td><td>해당없음</td><td><span class="badge ok">적합</span></td></tr>
            <tr><td>외국인 근로자 비율</td><td>제한없음</td><td><span class="badge neutral">해당없음</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">과거사례 기반 판단 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>과거 유사 사례별 유사도 및 판정 결과 표</caption>
          <thead><tr><th>과거 사례</th><th>유사도</th><th>과거 판정</th></tr></thead>
          <tbody>
            <tr><td>위탁훈련 PLC실무 (2025)</td><td class="num">0.91</td><td><span class="badge ok">적합</span></td></tr>
            <tr><td>타사위탁 자동화과정 (2025)</td><td class="num">0.84</td><td><span class="badge warn">확인필요</span></td></tr>
            <tr><td>스마트제조 위탁훈련 (2024)</td><td class="num">0.79</td><td><span class="badge ok">적합</span></td></tr>
            <tr><td>위탁동의서 누락 반려 (2024)</td><td class="num">0.72</td><td><span class="badge bad">부적합</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 종합 판정 -->
  <div class="panel">
    <div class="p-head">종합 적정성 판정 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="verdict warn">
        <div>
          <div class="txt-muted xs">AI 종합 판정</div>
          <div class="v-label">확인필요 — 훈련위탁 동의서 보완 후 적합 예상</div>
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
        <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
        <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
        <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
        <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.4s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">2,103</span></span>
      </div>
      <div class="xai">
        <div class="x-title">왜 이 결과가 도출되었나요? <span class="ai-tag">AI 생성</span></div>
        <div class="xai-toggle" style="margin:6px 0">
          <button data-level="summary" aria-pressed="false">요약</button>
          <button data-level="detail" class="active" aria-pressed="true">상세</button>
          <button data-level="expert" aria-pressed="false">전문가</button>
        </div>
        <div class="xai-summary" style="display:none">
          <p style="font-size:13px;margin:6px 0">훈련유형·대상 분류와 직무관련성은 적합하나, 타사근로자 훈련위탁 동의서 9건 누락으로 종합 판정은 확인필요입니다.</p>
        </div>
        <div class="xai-detail">
          <div class="factors">
            <div class="f">직무관련성<b>88</b></div>
            <div class="f">증빙완전성<b>71</b></div>
            <div class="f">규칙충족률<b>83%</b></div>
            <div class="f">유사사례 일치<b>0.84</b></div>
          </div>
          <p style="font-size:13px;margin:8px 0">훈련유형·대상 분류와 직무관련성은 적합하나, 타사근로자 훈련위탁 동의서 9건 누락과 위탁계약서 일정 불일치로 종합 판정은 확인필요입니다. 보완 완료 시 적합 전환 예상됩니다.</p>
          <div class="txt-muted xs" style="margin-bottom:4px">참조 규정·문서 (RAG 출처)</div>
          <ul class="src-list">
            <li>직업능력개발사업법 시행규칙 제14조 (위탁훈련 요건)</li>
            <li>과정심사 매뉴얼 p.56 (타사근로자 증빙서류)</li>
            <li>과거 판정사례 DB #P-2025-0212 (위탁훈련 PLC실무)</li>
          </ul>
        </div>
        <div class="xai-expert" style="display:none">
          <div class="txt-muted xs" style="margin-bottom:4px">어텐션 가중치 (Top 토큰)</div>
          <div class="tag-list" style="margin-bottom:10px">
            <span class="kw">위탁동의서 0.24</span><span class="kw">타사근로자 0.19</span><span class="kw">위탁계약 0.15</span><span class="kw">고용보험 0.09</span>
          </div>
          <div class="txt-muted xs" style="margin-bottom:4px">프롬프트 발췌</div>
          <pre style="font-size:11px;background:#fff;border:1px solid var(--line);border-radius:4px;padding:8px;margin:0 0 10px;white-space:pre-wrap">[위탁계약서] {위탁기간} [재직증명] {인원/소속} → 위탁훈련 요건(제14조) 충족 여부 판단, 누락 증빙 식별.</pre>
          <div class="txt-muted xs" style="margin-bottom:4px">검색 점수 (RAG Top-3)</div>
          <ul class="src-list">
            <li>제14조 청크 — 유사도 0.90 · 랭크 1</li>
            <li>매뉴얼 p.56 청크 — 유사도 0.84 · 랭크 2</li>
            <li>판정사례 #P-2025-0212 — 유사도 0.80 · 랭크 3</li>
          </ul>
        </div>
      </div>
      <div class="fb-wrap" style="margin-top:10px"></div>
    </div>
  </div>

  <!-- 담당자 최종 확인 -->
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
            <button type="button" class="chip" data-text="직업능력개발사업법 시행규칙 제14조에 의거">법령인용</button>
            <button type="button" class="chip" data-text="보완요청: 위탁동의서 재제출">보완요청: 위탁동의서 재제출</button>
            <button type="button" class="chip" data-text="AI 판정 수용">AI 판정 수용</button>
            <button type="button" class="chip" data-text="부적합: 직무무관">부적합: 직무무관</button>
          </div>
          <textarea id="opinion" rows="3" placeholder="AI 판정에 대한 담당자 의견을 입력하세요 (또는 위 칩을 클릭해 삽입)">타사근로자 훈련위탁 동의서 9건 보완 요청, 위탁계약서 일정 정정 요청. 보완 후 재심사.</textarea>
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
