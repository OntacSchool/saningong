<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-008 인프라 적정성 : VLM 교·강사 증빙서류 분석 + 시설 도면 면적 추출 + 강사 요건/시설·설비 심사 + 적정성 판정 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>심사 업무</span><span>인프라 적정성 심사</span></div>

  <div class="page-head">
    <div>
      <h2>인프라 적정성 심사 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-008 · VLM 교·강사 증빙서류 분석 + 시설 도면 면적 자동 추출 + 강사 요건 심사 + 시설·설비 심사 → 직종·소속·면적 적정성 판정</div>
    </div>
    <div class="actions">
      <button class="btn sm reanalyze">↻ AI 재분석</button>
      <button class="btn sm">📄 리포트 PDF</button>
      <button class="btn primary sm">심사 의견 저장</button>
    </div>
  </div>

  <div class="ai-notice">
    <b>✦ AI 보조 심사 안내</b> 교·강사 자격증·경력증명서는 VLM(이미지 보정→텍스트 추출)로 분석되며, 시설 도면은 VLM 면적 추출 후 1인당 면적 기준과 자동 대조됩니다. 강사 요건·시설·설비 심사가 통합 제공됩니다. 최종 판정은 담당자가 수행합니다.
  </div>

  <!-- 심사 대상 요약 -->
  <div class="panel">
    <div class="p-head">심사 대상 기관</div>
    <div class="p-body">
      <div class="grid cols-3">
        <div><div class="txt-muted xs">훈련기관</div><div style="font-weight:600;margin-top:2px">(주)테크엔 직업훈련원</div></div>
        <div><div class="txt-muted xs">훈련과정</div><div style="font-weight:600;margin-top:2px">스마트제조 PLC운용 자동화 실무</div></div>
        <div><div class="txt-muted xs">정원</div><div style="margin-top:2px">20명</div></div>
        <div><div class="txt-muted xs">교·강사 수</div><div style="margin-top:2px">4명</div></div>
        <div><div class="txt-muted xs">강의실 수</div><div style="margin-top:2px">2실</div></div>
        <div><div class="txt-muted xs">접수일</div><div style="margin-top:2px">2026-07-21</div></div>
      </div>
    </div>
  </div>

  <!-- 교·강사 목록 + 적정성 -->
  <div class="panel">
    <div class="p-head">교·강사 목록 · 적정성 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:12px">
        <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-VLM-7B v1.1</span></span>
        <span class="mm-item"><span class="mm-label">임베딩</span><span class="mm-value">KR-SBERT-v2</span></span>
        <span class="mm-item"><span class="mm-label">규정DB 컷오프</span><span class="mm-value">2026-06-30</span></span>
        <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.8s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,720</span></span>
      </div>
      <div style="overflow-x:auto">
        <table class="tbl">
          <caption>교·강사별 직종·소속·자격증·VLM 검증결과·적정성 표</caption>
          <thead><tr><th>이름</th><th>직종</th><th>소속</th><th>자격증</th><th>VLM 검증결과</th><th>적정성</th></tr></thead>
          <tbody>
            <tr><td>김민준</td><td>스마트제조</td><td>(주)테크엔</td><td>산업기계기술사</td><td><span class="badge ok">유효</span></td><td><span class="badge ok">적합</span></td></tr>
            <tr><td>박서연</td><td>자동화제어</td><td>(주)테크엔</td><td>전기기사</td><td><span class="badge ok">유효</span></td><td><span class="badge ok">적합</span></td></tr>
            <tr><td>이도현</td><td>PLC운용</td><td>외래강사</td><td>기계가공산업기사</td><td><span class="badge warn">만료임박</span></td><td><span class="hl-warn">확인필요 (만료 D-15)</span></td></tr>
            <tr><td>정유진</td><td>스마트제조</td><td>외래강사</td><td>—</td><td><span class="badge bad">불일치</span></td><td><span class="hl-bad">부적합 (자격증 미제출)</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 강사 요건 심사 상세 (P3-11) -->
  <div class="panel">
    <div class="p-head">강사 요건 심사 상세 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>교·강사별 강사증 종류·NCS 평가자격·전공·경력년수·요건충족 표</caption>
        <thead><tr><th>이름</th><th>강사증 종류</th><th>NCS 평가자격</th><th>전공</th><th>실무경력</th><th>요건충족</th></tr></thead>
        <tbody>
          <tr><td>김민준</td><td>전문교사 (기계)</td><td>NCS 평가자격 보유 (20.0101)</td><td>기계공학(석사)</td><td class="num">12년</td><td><span class="badge ok">충족</span></td></tr>
          <tr><td>박서연</td><td>전문교사 (전기)</td><td>NCS 평가자격 보유 (17.0202)</td><td>전기공학(학사)</td><td class="num">8년</td><td><span class="badge ok">충족</span></td></tr>
          <tr><td>이도현</td><td>외래강사 (위촉)</td><td>NCS 평가자격 보유 (만료 D-15)</td><td>기계제어(학사)</td><td class="num">6년</td><td><span class="badge warn">확인필요 (자격 갱신)</span></td></tr>
          <tr><td>정유진</td><td>— (미제출)</td><td>미확인</td><td>미확인</td><td class="num">미확인</td><td><span class="badge bad">미충족</span></td></tr>
        </tbody>
      </table>
      <div class="flex" style="padding:10px 12px">
        <span class="txt-muted xs">강사 요건: 관련 직종 자격증 또는 실무경력 3년 이상, NCS 평가자격 보유. 자격 미충족 시 과정 승인 제한.</span>
      </div>
    </div>
  </div>

  <!-- 증빙서류 뷰어 + 도면 뷰어 -->
  <div class="grid cols-2">
    <!-- 증빙서류 뷰어 -->
    <div class="panel">
      <div class="p-head">증빙서류 뷰어 (교·강사) <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="fld">
          <label for="certTarget">대상 교·강사</label>
          <select id="certTarget">
            <option>김민준 (산업기계기술사)</option>
            <option>이도현 (기계가공산업기사)</option>
          </select>
          <span id="certBadge" class="badge ok" style="margin-left:8px">적합 · 유효</span>
        </div>
        <div style="border:1px solid var(--line);border-radius:6px;background:#eef1f5;height:200px;display:flex;align-items:center;justify-content:center;color:var(--muted);font-size:13px;text-align:center;margin-bottom:14px">
          [VLM 분석 대상: 자격증 스캔본]<br><span style="font-size:11px">이미지 보정 · 해상도 향상 후 텍스트 추출</span>
        </div>
        <div class="txt-muted xs" style="margin-bottom:6px">VLM 추출 결과</div>
        <table class="tbl">
          <caption>자격증 VLM 추출 자격명·취득일·발급기관·유효기간 표</caption>
          <tbody>
            <tr><th style="width:30%">자격명</th><td>산업기계기술사</td></tr>
            <tr><th>취득일</th><td>2019-03-12</td></tr>
            <tr><th>발급기관</th><td>한국산업인력공단</td></tr>
            <tr><th>유효기간</th><td class="ok">영구(기술사)</td></tr>
          </tbody>
        </table>
        <div class="divider"></div>
        <div class="verdict ok">
          <div>
            <div class="txt-muted xs">검증결과</div>
            <div class="v-label">유효 · 직종 일치</div>
          </div>
          <div style="margin-left:auto"><span class="badge ok">적합</span></div>
        </div>
      </div>
    </div>

    <!-- 시설 도면 뷰어 -->
    <div class="panel">
      <div class="p-head">시설 도면 뷰어 · 면적 추출 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="model-meta" style="margin-bottom:12px">
          <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-VLM-7B v1.1</span></span>
          <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.5s</span></span>
          <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,210</span></span>
        </div>
        <div style="border:1px solid var(--line);border-radius:6px;background:#eef1f5;height:200px;display:flex;align-items:center;justify-content:center;color:var(--muted);font-size:13px;text-align:center;margin-bottom:14px">
          [VLM 분석 대상: 강의실 도면 스캔본]<br><span style="font-size:11px">객체 인식 → 강의실 영역별 면적 자동 추출</span>
        </div>
        <div class="txt-muted xs" style="margin-bottom:6px">VLM 면적 추출 결과 · 1인당 면적 계산</div>
        <table class="tbl">
          <caption>강의실별 면적·정원·1인당 면적·적정성 표</caption>
          <thead><tr><th>강의실</th><th class="num">면적(㎡)</th><th class="num">정원</th><th class="num">1인당(㎡)</th><th>적정성</th></tr></thead>
          <tbody>
            <tr><td>강의실1</td><td class="num">45.0</td><td class="num">12</td><td class="num">3.75</td><td><span class="badge ok">적합 (≥3.0㎡)</span></td></tr>
            <tr><td>강의실2</td><td class="num">30.0</td><td class="num">12</td><td class="num">2.50</td><td><span class="hl-bad">부적합 (＜3.0㎡)</span></td></tr>
          </tbody>
        </table>
        <div class="divider"></div>
        <div class="verdict warn">
          <div>
            <div class="txt-muted xs">시설 적정성 종합</div>
            <div class="v-label">강의실2 1인당 면적 미달</div>
          </div>
          <div style="margin-left:auto"><span class="badge warn">확인필요</span></div>
        </div>
      </div>
    </div>
  </div>

  <!-- 시설·설비 심사 상세 (P3-11) -->
  <div class="panel">
    <div class="p-head">시설·설비 심사 상세 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>시설·설비 심사 항목별 기준·제출내용·검증결과·적정성 표</caption>
        <thead><tr><th>심사 항목</th><th>기준</th><th>제출 내용</th><th>검증 결과</th><th>적정성</th></tr></thead>
        <tbody>
          <tr><td>훈련장 면적 (1인당)</td><td>≥ 3.0㎡/인</td><td>강의실1 3.75㎡/인</td><td>VLM 추출 면적 산정</td><td><span class="badge ok">적합</span></td></tr>
          <tr><td>훈련장 면적 (강의실2)</td><td>≥ 3.0㎡/인</td><td>2.50㎡/인</td><td><span class="hl-bad">1인당 미달</span></td><td><span class="badge bad">부적합</span></td></tr>
          <tr><td>실습기기 보유현황</td><td>정원 1인 1세트 권장</td><td>PLC 실습장비 12세트</td><td>정원 20명 대비 <span class="hl-warn">0.6세트/인 (부족)</span></td><td><span class="badge warn">확인필요</span></td></tr>
          <tr><td>안전시설</td><td>소화기·비상구·안전표지</td><td>소화기 4개, 비상구 1, 안전표지 부착</td><td>VLM 도면상 확인</td><td><span class="badge ok">적합</span></td></tr>
          <tr><td>시설인정 여부</td><td>직업훈련시설 등록</td><td>직업능력개발훈련시설 등록증</td><td>등록번호 일치</td><td><span class="badge ok">적합</span></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- 훈련시설 계약정보 -->
  <div class="panel">
    <div class="p-head">훈련시설 계약정보 확인</div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>훈련시설 계약정보 항목별 제출내용·검증결과·적정성 표</caption>
        <thead><tr><th>항목</th><th>제출 내용</th><th>검증 결과</th><th>적정성</th></tr></thead>
        <tbody>
          <tr><td>시설 임대계약서</td><td>2026-01-01 ~ 2026-12-31</td><td>훈련기간 내 계약 유효</td><td><span class="badge ok">적합</span></td></tr>
          <tr><td>소재지 일치</td><td>경기도 시흥시 테크노밸리로 30</td><td>사업장등록정보 일치</td><td><span class="badge ok">적합</span></td></tr>
          <tr><td>실습설비</td><td>PLC 실습장비 12세트</td><td>정원 20명 대비 <span class="hl-warn">세트수 부족 (0.6세트/인)</span></td><td><span class="badge warn">확인필요</span></td></tr>
        </tbody>
      </table>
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
        <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">1.8s</span></span>
        <span class="mm-item"><span class="mm-label">토큰</span><span class="mm-value">1,720</span></span>
      </div>
      <div class="xai">
        <div class="x-title">왜 이 결과가 도출되었나요? <span class="ai-tag">AI 생성</span></div>
        <div class="xai-toggle" style="margin:6px 0">
          <button data-level="summary" aria-pressed="false">요약</button>
          <button data-level="detail" class="active" aria-pressed="true">상세</button>
          <button data-level="expert" aria-pressed="false">전문가</button>
        </div>
        <div class="xai-summary" style="display:none">
          <p style="font-size:13px;margin:6px 0">강사 자격 미제출 1건, 시설 면적 미달(강의실2), 실습장비 부족이 탐지되어 종합 확인필요로 판정했습니다.</p>
        </div>
        <div class="xai-detail">
          <div class="factors">
            <div class="f">VLM 자격증 추출 정확도<b>95%</b></div>
            <div class="f">도면 면적 추출 신뢰도<b>88%</b></div>
            <div class="f">직종 일치율<b>75%</b></div>
            <div class="f">면적기준 충족<b>50%</b></div>
          </div>
          <p style="font-size:13px;margin:8px 0">VLM으로 자격증·경력증명서의 자격명·취득일·발급기관을 추출하여 직종·소속·유효성을 규칙기반으로 검증했습니다. 시설 도면에서 강의실 면적을 자동 추출 후 1인당 3.0㎡ 기준과 대조한 결과 강의실2가 미달하고, 강사 요건(자격증 미제출 1건)과 실습장비 부족이 확인되었습니다.</p>
          <div class="txt-muted xs" style="margin-bottom:4px">참조 규정·문서 (RAG 출처)</div>
          <ul class="src-list">
            <li>직업능력개발사업법 시행규칙 제14조 (훈련시설 기준)</li>
            <li>훈련시설 기준 매뉴얼 p.28 (1인당 면적 3.0㎡ 이상)</li>
            <li>교·강사 자격기준 매뉴얼 p.15 (직종별 필수 자격)</li>
          </ul>
        </div>
        <div class="xai-expert" style="display:none">
          <div class="txt-muted xs" style="margin-bottom:4px">어텐션 가중치 (Top 영역)</div>
          <div class="tag-list" style="margin-bottom:10px">
            <span class="kw">자격명 0.24</span><span class="kw">면적값 0.19</span><span class="kw">직종명 0.13</span><span class="kw">장비세트 0.10</span>
          </div>
          <div class="txt-muted xs" style="margin-bottom:4px">프롬프트 발췌</div>
          <pre style="font-size:11px;background:#fff;border:1px solid var(--line);border-radius:4px;padding:8px;margin:0 0 10px;white-space:pre-wrap">[자격증이미지] 자격명/취득일 추출 → 직종 매칭. [도면] 강의실 BBox → 면적 산정, 1인당 기준(3.0㎡) 대조.</pre>
          <div class="txt-muted xs" style="margin-bottom:4px">검색 점수 (RAG Top-3)</div>
          <ul class="src-list">
            <li>제14조 청크 — 유사도 0.91 · 랭크 1</li>
            <li>시설 매뉴얼 p.28 — 유사도 0.87 · 랭크 2</li>
            <li>강사자격 매뉴얼 p.15 — 유사도 0.82 · 랭크 3</li>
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
            <button type="button" class="chip" data-text="직업능력개발사업법 시행규칙 제14조에 의거">법령인용</button>
            <button type="button" class="chip" data-text="보완요청: 강사 자격증 재제출">보완요청: 강사 자격증 재제출</button>
            <button type="button" class="chip" data-text="AI 판정 수용">AI 판정 수용</button>
            <button type="button" class="chip" data-text="부적합: 시설 미달">부적합: 시설 미달</button>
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
  $('#certTarget').on('change', function(){
    var idx = this.selectedIndex;
    var $b = $('#certBadge');
    if(idx === 0){
      $b.attr('class','badge ok').text('적합 · 유효');
    } else if(idx === 1){
      $b.attr('class','badge warn').text('만료임박 · 확인필요');
    } else {
      $b.attr('class','badge neutral').text('—');
    }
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
