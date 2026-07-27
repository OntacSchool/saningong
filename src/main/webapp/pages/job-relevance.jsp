<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-007 해당 직무 관련성 판단 : LLM/VLM 직무관련성 판단·규칙기반 지원제한·유사내용반복·항목별 적정성·AI 판단 리포트 --%>
<div id="page-content" data-ai-page="true">
  <nav class="breadcrumb" aria-label="breadcrumb"><ol><li>심사 업무</li><li aria-current="page">해당 직무 관련성 판단</li></ol></nav>

  <div class="page-head">
    <div>
      <h2>해당 직무 관련성 판단 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-007 · LLM/VLM 비정형 분석 직무관련성 판단 → 규칙기반 지원제한·유사내용반복 판단 → 항목별 적정성 종합</div>
    </div>
    <div class="actions">
      <button class="btn sm" id="reanalyzeBtn"><span aria-hidden="true">↻</span> AI 재분석</button>
      <button class="btn sm"><span aria-hidden="true">📄</span> 리포트 PDF</button>
      <button class="btn primary sm" id="saveBtnTop">심사 의견 저장</button>
    </div>
  </div>

  <div class="ai-notice"><b><span aria-hidden="true">✦</span> AI 직무관련성 분석</b> 훈련내용·첨부서류를 LLM/VLM이 분석한 직무관련성·지원제한 판단 결과입니다. 최종 판정은 심사 담당자가 수행합니다.</div>

  <!-- 심사 대상 요약 -->
  <div class="panel">
    <div class="p-head"><h3>심사 대상 과정</h3></div>
    <div class="p-body">
      <div class="grid cols-3">
        <div><div class="txt-muted" style="font-size:12px">과정명</div><div style="font-weight:600;margin-top:2px">스마트제조 PLC운용 자동화 실무</div></div>
        <div><div class="txt-muted" style="font-size:12px">훈련기관</div><div style="font-weight:600;margin-top:2px">(주)테크엔 직업훈련원</div></div>
        <div><div class="txt-muted" style="font-size:12px">대상자 직무</div><div style="margin-top:2px">스마트제조 운용 (NCS 20.0101.01)</div></div>
        <div><div class="txt-muted" style="font-size:12px">총 훈련시간</div><div style="margin-top:2px">120시간 (20일)</div></div>
        <div><div class="txt-muted" style="font-size:12px">대표 수강자</div><div style="margin-top:2px">이지훈 외 14명</div></div>
        <div><div class="txt-muted" style="font-size:12px">접수일</div><div style="margin-top:2px">2026-07-21</div></div>
      </div>
    </div>
  </div>

  <!-- 직무관련성 verdict + 신뢰도 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head"><h3>직무관련성 판단 (LLM·VLM)</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="model-meta" style="margin-bottom:12px">
          <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B/v1.3</span></span>
          <span class="mm-item"><span class="mm-label">VLM</span><span class="mm-value">KR-VLM-14B/v2.1</span></span>
          <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
          <span class="mm-item"><span class="mm-label">지연</span><span class="mm-value">1.4s</span></span>
          <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">2,512</span></span>
        </div>
        <div class="verdict warn" style="margin-bottom:14px">
          <div>
            <div class="txt-muted" style="font-size:12px">AI 직무관련성 판정</div>
            <div class="v-label">확인필요 (유사반복 의심)</div>
          </div>
          <div style="margin-left:auto"><span class="badge warn">확인필요</span></div>
        </div>

        <div class="gauge">
          <div class="txt-muted" style="font-size:12px;margin-bottom:4px">직무관련성 신뢰도</div>
          <div class="bar"><i style="width:82%"></i></div>
          <div class="score"><span>0</span><b>82</b><span>100</span></div>
        </div>

        <div class="divider"></div>
        <ul style="font-size:13px;line-height:1.9;padding-left:18px">
          <li>수강자 직무(스마트제조 운용)와 훈련내용(PLC·자동화·공정제어)이 직접 매핑</li>
          <li>VLM 분석: 시간표 전 시간이 직무 관련 실무·실습, 취미·재테크 혼입 없음</li>
          <li>훈련 완료 후 사업장 PLC 설비 직무 적용 가능성 높음</li>
          <li>단, 수강자 이지훈 과거이력과 유사도 0.87로 유사반복 여부 확인 필요</li>
        </ul>
      </div>
    </div>

    <div class="panel">
      <div class="p-head"><h3>지원제한 판단 (규칙기반)</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>지원제한 항목별 규칙기반 판정 결과</caption>
          <thead><tr><th scope="col">제한 항목</th><th scope="col">검토 규칙</th><th scope="col">판정</th></tr></thead>
          <tbody>
            <tr>
              <th scope="row">취미·오락성 내용</th>
              <td>키워드 필터(취미·취미반·오락 등)</td>
              <td><span class="badge ok">해당없음</span></td>
            </tr>
            <tr>
              <th scope="row">재테크·금융투자 내용</th>
              <td>키워드 필터(주식·재테크·투자 등)</td>
              <td><span class="badge ok">해당없음</span></td>
            </tr>
            <tr>
              <th scope="row">유사내용 반복 수강</th>
              <td>과거 수강이력 벡터유사도 ≥0.85</td>
              <td><span class="badge bad">지원제한 해당</span></td>
            </tr>
            <tr>
              <th scope="row">동일과정 반복 수강</th>
              <td>과정명·NCS 완전일치</td>
              <td><span class="badge ok">해당없음</span></td>
            </tr>
            <tr>
              <th scope="row">지원횟수 초과</th>
              <td>연간 지원한도</td>
              <td><span class="badge ok">미초과</span></td>
            </tr>
          </tbody>
        </table>
        <div style="padding:10px 12px;font-size:13px">
          <span class="hl-bad">유사내용 반복 수강(지원제한 해당): 수강자 이지훈 2025 "PLC 자동제어 실무" 수강이력과 유사도 0.87</span> — 유사내용 반복 수강 제한(시행규칙 제15조) 해당 여부 확인. 합리적 사유(직무변경 등) 증빙 시 예외 가능.
        </div>
      </div>
    </div>
  </div>

  <!-- 유사 수강이력 비교 (case-split 4열) -->
  <div class="panel">
    <div class="p-head"><h3>유사 수강이력 비교</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="case-split">
        <div class="case-card current">
          <div class="cc-head">현재 신청과정</div>
          <div class="cc-meta"><span class="badge neutral">2026</span><span class="badge ai" style="background:var(--ai-bg);color:var(--ai)">AI 분석</span></div>
          <div class="cc-stat">과정: <b>스마트제조 PLC운용 자동화 실무</b></div>
          <div class="cc-stat">수강자: <b>이지훈</b></div>
          <div class="cc-stat">유사도: <b style="color:var(--bad)">0.87</b></div>
          <div class="cc-stat">판정: <b style="color:var(--bad)">유사반복 의심</b></div>
          <div class="cc-diff">직무: 스마트제조 운용 / 시간: 120h / NCS 20.0101.01</div>
        </div>
        <div class="case-card">
          <div class="cc-head">과거 수강 #1 (2025)</div>
          <div class="cc-meta"><span class="badge neutral">2025</span></div>
          <div class="cc-stat">과정: <b>PLC 자동제어 실무</b></div>
          <div class="cc-stat">수강자: <b>이지훈</b></div>
          <div class="cc-stat">유사도: <b style="color:var(--bad)">0.87</b></div>
          <div class="cc-stat">판정: <b style="color:var(--bad)">유사반복</b></div>
          <div class="cc-diff">차이점: 과정명 상이하나 훈련내용·NCS 직무단위 거의 동일. 시간 100h(20h 부족).</div>
        </div>
        <div class="case-card">
          <div class="cc-head">과거 수강 #2 (2024)</div>
          <div class="cc-meta"><span class="badge neutral">2024</span></div>
          <div class="cc-stat">과정: <b>스마트팩토리 입문</b></div>
          <div class="cc-stat">수강자: <b>이지훈</b></div>
          <div class="cc-stat">유사도: <b style="color:var(--ok)">0.62</b></div>
          <div class="cc-stat">판정: <b style="color:var(--ok)">해당없음</b></div>
          <div class="cc-diff">차이점: 입문 개념 중심, 직무단위 상이. 시간 40h.</div>
        </div>
        <div class="case-card">
          <div class="cc-head">과거 수강 #3 (재테크 사례)</div>
          <div class="cc-meta"><span class="badge bad">부적합</span></div>
          <div class="cc-stat">과정: <b>부동산 재테크 실전</b></div>
          <div class="cc-stat">수강자: <b>박모씨</b></div>
          <div class="cc-stat">유사도: <b style="color:var(--bad)">0.91</b></div>
          <div class="cc-stat">판정: <b style="color:var(--bad)">부적합</b></div>
          <div class="cc-diff">차이점: 재테크 과정으로 직무무관·지원제한. 동일 내용 반복 수강 사례(참고).</div>
        </div>
      </div>
    </div>
  </div>

  <!-- 과거 수강이력 유사도 -->
  <div class="panel">
    <div class="p-head"><h3>과거 수강이력 유사도 분석</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>수강자별 과거 수강이력 유사도 분석 결과</caption>
        <thead><tr><th scope="col">수강자</th><th scope="col">과거 수강과정</th><th scope="col">수강연도</th><th scope="col">유사도</th><th scope="col">판정</th></tr></thead>
        <tbody>
          <tr><th scope="row">이지훈</th><td>PLC 자동제어 실무</td><td>2025</td><td class="num warn">0.87</td><td><span class="badge bad">유사반복(지원제한)</span></td></tr>
          <tr><th scope="row">이지훈</th><td>스마트팩토리 입문</td><td>2024</td><td class="num">0.62</td><td><span class="badge ok">해당없음</span></td></tr>
          <tr><th scope="row">박서연</th><td>산업용 로봇제어 과정</td><td>2025</td><td class="num">0.71</td><td><span class="badge ok">해당없음</span></td></tr>
          <tr><th scope="row">최민준</th><td>FA시스템 유지보수</td><td>2024</td><td class="num">0.68</td><td><span class="badge ok">해당없음</span></td></tr>
          <tr><th scope="row">박모씨</th><td>부동산 재테크 실전</td><td>2025</td><td class="num bad">0.91</td><td><span class="badge bad">부적합(직무무관)</span></td></tr>
          <tr><th scope="row">정예린</th><td>(수강이력 없음)</td><td>—</td><td class="num">—</td><td><span class="badge neutral">신규</span></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- 항목별 적정성 그리드 -->
  <div class="panel">
    <div class="p-head"><h3>항목별 적정성</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>직무관련성 항목별 적정성 판단</caption>
        <thead><tr><th scope="col">항목</th><th scope="col">검토 내용</th><th scope="col">AI 판정</th><th scope="col">신뢰도</th></tr></thead>
        <tbody>
          <tr>
            <th scope="row">직무적정성</th>
            <td>훈련내용-수강자 직무 일치도</td>
            <td><span class="badge ok">적정</span></td>
            <td class="num ok">90%</td>
          </tr>
          <tr>
            <th scope="row">훈련대상범위 명확성</th>
            <td>대상 직무·직급·대상자 명시 여부</td>
            <td><span class="badge ok">적정</span></td>
            <td class="num ok">86%</td>
          </tr>
          <tr>
            <th scope="row">지원제한 여부 (취미·재테크)</th>
            <td>규칙기반 키워드 필터</td>
            <td><span class="badge ok">제한없음</span></td>
            <td class="num ok">100%</td>
          </tr>
          <tr>
            <th scope="row">유사내용 반복 수강</th>
            <td>과거이력 벡터유사도</td>
            <td><span class="badge bad">지원제한 해당</span></td>
            <td class="num warn">74%</td>
          </tr>
          <tr>
            <th scope="row">훈련시간 적정성</th>
            <td>최소시간·과다시간 여부</td>
            <td><span class="badge ok">적정</span></td>
            <td class="num ok">95%</td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- 종합 판정 -->
  <div class="panel">
    <div class="p-head"><h3>AI 종합 판정</h3> <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="verdict warn">
        <div>
          <div class="txt-muted" style="font-size:12px">AI 종합 판정</div>
          <div class="v-label">확인필요 — 직무관련성 적정, 유사반복 1건 지원제한 해당</div>
        </div>
        <div style="margin-left:auto"><span class="badge warn">확인필요</span></div>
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
        <div class="xai-summary" style="display:none;margin-top:10px;font-size:13px">직무관련성은 적정하나 유사반복 수강 1건(유사도 0.87)이 지원제한에 해당하여 종합 판정은 확인필요입니다.</div>
        <div class="xai-detail" style="margin-top:10px">
          <div class="factors">
            <div class="f">직무관련성<b>90</b></div>
            <div class="f">지원제한 위반<b>1건</b></div>
            <div class="f">유사반복 의심<b>1건</b></div>
            <div class="f">평균 신뢰도<b>89%</b></div>
          </div>
          <p style="font-size:13px;margin:8px 0">직무관련성은 높고 취미·재테크 지원제한 항목에 해당하지 않으나, 수강자 이지훈의 2025년 수강과정과 유사도 0.87로 유사내용 반복 수강 제한(시행규칙 제15조)에 해당합니다. 합리적 사유 증빙 시 예외 검토 필요합니다.</p>
          <div class="txt-muted" style="font-size:12px;margin-bottom:4px">참조 규정·문서 (RAG 출처)</div>
          <ul class="src-list">
            <li>직업능력개발사업법 시행규칙 제15조 (훈련지원 제한)</li>
            <li>과정심사 매뉴얼 p.63 (유사내용 반복수강 판단기준)</li>
            <li>과거 수강이력 DB (수강자 이지훈, 2025 PLC 자동제어 실무)</li>
          </ul>
        </div>
        <div class="xai-expert" style="display:none;margin-top:10px;font-size:12px;color:var(--muted);border-top:1px dashed var(--line);padding-top:10px">
          <div><b>Retrieval Top-K 점수:</b> 0.92 / 0.87 / 0.81 / 0.74 / 0.69</div>
          <div style="margin-top:4px"><b>Prompt 발췌:</b> "훈련내용과 수강자 직무의 관련성, 과거 수강이력과의 유사도를 판단하고 지원제한 해당 여부를 분류하라."</div>
          <div style="margin-top:4px"><b>Attention weights:</b> 유사도 0.29 · 직무매핑 0.21 · 지원제한키워드 0.18 · NCS일치 0.14</div>
        </div>
        <div class="xai-feedback" style="margin-top:12px"></div>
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
          <textarea id="opinionText" rows="3" placeholder="AI 판정에 대한 담당자 의견을 입력하세요">수강자 이지훈 유사반복 수강(0.87, 지원제한 해당) 여부 확인 요청. 합리적 사유(직무변경 등) 증빙 요청. 직무적정성·취미재테크 제한은 적정.</textarea>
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
  $('#page-content').on('click', '.opinion-chips .chip', function(){
    var txt = $(this).text();
    var $ta = $('#opinionText');
    var cur = $ta.val();
    $ta.val((cur ? cur + ' ' : '') + '[' + txt + '] ').focus();
  });
  shortcuts({s:'#saveBtn', right:nextCase, left:prevCase, 1:'#vOpt1', 2:'#vOpt2', 3:'#vOpt3'});
  bindXaiToggle($('.xai'));
  bindFeedback($('.xai-feedback'));
  window.addEventListener('caseNav', function(e){
    var t = $('<div class="latency-toast" style="background:var(--gov-blue-light);border-color:#c3d6ea;color:var(--gov-blue-dark)"><span>'+(e.detail.dir==='next'?'다음 건':'이전 건')+' #'+(e.detail.index+1)+' 로 이동</span></div>');
    $('body').append(t);
    setTimeout(function(){ t.fadeOut(300, function(){ t.remove(); }); }, 2000);
  });
  $('#saveBtn, #saveBtnTop').on('click', function(){ $(this).css('background','var(--ok)'); });
})();
</script>
