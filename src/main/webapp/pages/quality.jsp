<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- AI 품질관리 대시보드 (P2-1, G1): 정확률/재현율/F1/환각률 · 심사영역별 성능 · AI 설명 품질 · 피드백 · 신뢰성 인증 --%>
<div id="page-content" data-ai-page="true">
  <nav class="breadcrumb" aria-label="경로"><ol><li>홈</li><li>데이터·품질</li><li aria-current="page">AI 품질관리</li></ol></nav>

  <div class="page-head">
    <div>
      <h2>AI 품질관리 대시보드</h2>
      <div class="desc">AI 심사 모델 정량 성능 지표 · 심사영역별 정확률 · 설명 품질 · 피드백 루프 · 신뢰성 인증 현황 (SFR 품질관리 · QUR-011)</div>
    </div>
    <div class="actions">
      <span class="cert-badge" style="cursor:pointer" onclick="event.stopPropagation();demoToast('AI 신뢰성 인증 · 한국지능정보사회진흥원 · 인증번호 AI-2026-0142 · 유효 2027-12-31 (데모)','ok')">
        <span class="cb-icon" aria-hidden="true">✓</span>
        <span class="cb-text"><span class="cb-title">AI 신뢰성 인증</span><span class="cb-sub">한국지능정보사회진흥원 · AI-2026-0142 · 유효 2027-12-31</span></span>
      </span>
      <button class="btn" onclick="event.stopPropagation();demoToast('AI 품질보고서 PDF 생성 중… (정확률·F1·환각률·영역별 성능 포함, 데모)','info')">📊 품질보고서 다운로드</button>
    </div>
  </div>

  <div class="ai-notice">
    ✦ <b>AI 품질 지표 안내</b> · 정확률·재현율·F1·환각률은 검증셋(심사결과 정답 대비) 기준이며, 분기 단위로 정답셋을 갱신합니다.
  </div>

  <!-- 정량 지표 stat cards -->
  <div class="grid cols-4">
    <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('정확률(Accuracy) 94.2% · 검증셋 대비 +1.2p ↑ · 목표 90% 초과 달성 (데모)','ok')"><div class="label">정확률 (Accuracy)</div><div class="value">94.2%</div><div class="sub">▲ +1.2 vs 6월</div></div>
    <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('재현율(Recall) 91.8% · 검증셋 대비 +0.8p ↑ · 부적격 누락률 개선 (데모)','ok')"><div class="label">재현율 (Recall)</div><div class="value">91.8%</div><div class="sub">▲ +0.8 vs 6월</div></div>
    <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('F1-Score 93.0% · 정밀도·재현율 조화평균 +1.0p ↑ (데모)','ok')"><div class="label">F1-Score</div><div class="value">93.0%</div><div class="sub">▲ +1.0 vs 6월</div></div>
    <div class="stat bad" style="cursor:pointer" onclick="event.stopPropagation();demoToast('환각률(Hallucination) 3.2% · -0.4p ↓ 개선 · 임계 5% 미만 준수 (데모)','warn')"><div class="label">환각률 (Hallucination)</div><div class="value">3.2%</div><div class="sub">▼ -0.4 vs 6월 · 임계 5% 초과 시 bad</div></div>
  </div>

  <div class="grid cols-2">
    <!-- 심사영역별 정확률 표 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-graph"></span> 심사영역별 AI 성능 지표 · <span class="ai-tag">AI 평가</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>심사영역별 정확률·재현율·F1·환각률·인간수정율(히트맵 셀)</caption>
          <thead><tr><th>심사 영역</th><th>정확률</th><th>재현율</th><th>F1</th><th>환각률</th><th>인간수정율</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('과정 구분 분류 · 정확률 96.1 · 재현율 94.2 · F1 95.1 · 환각 2.8 · 인간수정 6.0% — 양호 (데모)','ok')">
              <td>과정 구분 분류</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:96%"></i></div><div class="hc-score ok">96.1</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:94%"></i></div><div class="hc-score ok">94.2</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:95%"></i></div><div class="hc-score ok">95.1</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:3%"></i></div><div class="hc-score ok">2.8</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:6%"></i></div><div class="hc-score ok">6.0</div></div></td>
            </tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('훈련대상 적정성 · 정확률 93.4 · 재현율 91.0 · F1 92.2 · 환각 3.9 · 인간수정 9.2% — 주의 (데모)','warn')">
              <td>훈련대상 적정성</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:93%"></i></div><div class="hc-score ok">93.4</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:91%"></i></div><div class="hc-score ok">91.0</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:92%"></i></div><div class="hc-score ok">92.2</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:4%"></i></div><div class="hc-score warn">3.9</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:9%"></i></div><div class="hc-score warn">9.2</div></div></td>
            </tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('NCS 직종 분류 · 정확률 82.3 · 재현율 79.5 · F1 80.9 · 환각 5.8 · 인간수정 14.1% — 개선필요, 파인튜닝 예정 (데모)','bad')">
              <td>NCS 직종 분류</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:82%"></i></div><div class="hc-score warn">82.3</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:79%"></i></div><div class="hc-score warn">79.5</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:81%"></i></div><div class="hc-score warn">80.9</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="bad" style="width:6%"></i></div><div class="hc-score bad">5.8</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="bad" style="width:14%"></i></div><div class="hc-score bad">14.1</div></div></td>
            </tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('인프라 적정성 · 정확률 91.7 · 재현율 89.3 · F1 90.5 · 환각 2.1 · 인간수정 7.8% — 양호 (데모)','ok')">
              <td>인프라 적정성</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:91%"></i></div><div class="hc-score ok">91.7</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:89%"></i></div><div class="hc-score ok">89.3</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:90%"></i></div><div class="hc-score ok">90.5</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:2%"></i></div><div class="hc-score ok">2.1</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:8%"></i></div><div class="hc-score warn">7.8</div></div></td>
            </tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('문서 분석·품질 · 정확률 84.6 · 재현율 80.2 · F1 82.4 · 환각 5.2 · 인간수정 16.8% — 개선필요, 파인튜닝 예정 (데모)','bad')">
              <td>문서 분석·품질</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:84%"></i></div><div class="hc-score warn">84.6</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:80%"></i></div><div class="hc-score warn">80.2</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:82%"></i></div><div class="hc-score warn">82.4</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="bad" style="width:5%"></i></div><div class="hc-score bad">5.2</div></div></td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="bad" style="width:17%"></i></div><div class="hc-score bad">16.8</div></div></td>
            </tr>
          </tbody>
        </table>
        <div class="txt-muted sm" style="padding:8px 12px">임계: 정확률≥85 ok / 60~84 warn / &lt;60 bad · 환각률≤3 ok / 3~5 warn / &gt;5 bad</div>
      </div>
    </div>

    <!-- 모델별 성능 비교 표 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-robot"></span> 모델별 성능 비교 (KR-LLM-70B vs 13B)</div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>LLM 모델 간 벤치마크 성능 비교</caption>
          <thead><tr><th>평가 지표</th><th>KR-LLM-70B</th><th>KR-LLM-13B</th><th>차이</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('MMLU 벤치마크 · KR-LLM-70B 78.4 vs 13B 71.2 · 차이 +7.2 (70B 우세, 데모)','info')"><td>MMLU</td><td class="num ok">78.4</td><td class="num">71.2</td><td class="num">+7.2</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('IFEval 지시수행 · KR-LLM-70B 71.2 vs 13B 65.8 · 차이 +5.4 (데모)','info')"><td>IFEval (지시수행)</td><td class="num ok">71.2</td><td class="num">65.8</td><td class="num">+5.4</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('K-MMLU 한국어 · KR-LLM-70B 69.8 vs 13B 61.4 · 차이 +8.4 (데모)','info')"><td>K-MMLU (한국어)</td><td class="num ok">69.8</td><td class="num">61.4</td><td class="num">+8.4</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('환각률 · KR-LLM-70B 3.2% vs 13B 4.8% · 차이 -1.6 (70B가 환각 적음, 데모)','warn')"><td>환각률 (%)</td><td class="num ok">3.2</td><td class="num warn">4.8</td><td class="num">-1.6</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('평균 응답지연 · KR-LLM-70B 842ms vs 13B 410ms · 차이 +432ms (13B가 빠름, 데모)','info')"><td>평균 응답지연 (ms)</td><td class="num">842</td><td class="num ok">410</td><td class="num">+432</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('토큰/초 추론 · KR-LLM-70B 48 vs 13B 112 · 차이 -64 (13B가 처리량 우세, 데모)','info')"><td>토큰/초 (추론)</td><td class="num">48</td><td class="num ok">112</td><td class="num">-64</td></tr>
          </tbody>
        </table>
        <div class="txt-muted sm" style="padding:8px 12px">운영 모델: KR-LLM-70B (정확도 우선) · 13B는 경량 보조/폴백용</div>
      </div>
    </div>
  </div>

  <div class="grid cols-2">
    <!-- 응답 지연 추이 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-graph"></span> 응답 지연 추이 (주간 평균, 3초 임계선) · <span class="ai-tag">AI 추론 지연</span></div>
      <div class="p-body">
        <div style="position:relative;display:flex;align-items:flex-end;gap:14px;height:170px;padding:10px 4px 0">
          <!-- 3초 임계선 -->
          <div aria-hidden="true" style="position:absolute;left:0;right:0;top:24px;border-top:2px dashed var(--bad);font-size:10px;color:var(--bad);text-align:right;padding-right:4px">3.0s 임계</div>
          <div style="flex:1;text-align:center;cursor:pointer" onclick="event.stopPropagation();demoToast('1주차 응답지연 1.1s · 임계 3.0s 이내 준수 (데모)','ok')"><div style="height:42%;background:#c3d6ea;border-radius:4px"></div><div class="xs txt-muted" style="margin-top:6px">1주<br>1.1s</div></div>
          <div style="flex:1;text-align:center;cursor:pointer" onclick="event.stopPropagation();demoToast('2주차 응답지연 1.2s · 임계 3.0s 이내 준수 (데모)','ok')"><div style="height:48%;background:#c3d6ea;border-radius:4px"></div><div class="xs txt-muted" style="margin-top:6px">2주<br>1.2s</div></div>
          <div style="flex:1;text-align:center;cursor:pointer" onclick="event.stopPropagation();demoToast('3주차 응답지연 1.3s · 임계 3.0s 이내 준수 (데모)','ok')"><div style="height:52%;background:#c3d6ea;border-radius:4px"></div><div class="xs txt-muted" style="margin-top:6px">3주<br>1.3s</div></div>
          <div style="flex:1;text-align:center;cursor:pointer" onclick="event.stopPropagation();demoToast('4주차 응답지연 1.4s · 임계 3.0s 이내 준수 · 전주 대비 증가 (데모)','warn')"><div style="height:56%;background:#f1e3b3;border-radius:4px"></div><div class="xs txt-muted" style="margin-top:6px">4주<br>1.4s</div></div>
          <div style="flex:1;text-align:center;cursor:pointer" onclick="event.stopPropagation();demoToast('5주차 응답지연 1.25s · 임계 3.0s 이내 준수 · 개선 (데모)','ok')"><div style="height:50%;background:#c3d6ea;border-radius:4px"></div><div class="xs txt-muted" style="margin-top:6px">5주<br>1.25s</div></div>
          <div style="flex:1;text-align:center;cursor:pointer" onclick="event.stopPropagation();demoToast('6주차 응답지연 1.15s · 임계 3.0s 이내 준수 · 최적 구간 (데모)','ok')"><div style="height:46%;background:#2c7be5;border-radius:4px"></div><div class="xs" style="margin-top:6px;color:var(--gov-blue);font-weight:600">6주<br>1.15s</div></div>
        </div>
        <div class="txt-muted xs" style="margin-top:8px">단위: 초(s) · 3초 초과 시 응답 지연 토스트 자동 노출</div>
      </div>
    </div>

    <!-- 인간수정율 추이 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-graph"></span> 인간수정율 추이 (AI 판정 번복 비율, 월별) · <span class="ai-tag">HITL</span></div>
      <div class="p-body">
        <table class="tbl">
          <caption>심사영역별 월간 인간수정율(%) 추이</caption>
          <thead><tr><th>심사 영역</th><th>2월</th><th>3월</th><th>4월</th><th>5월</th><th>6월</th><th>7월</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('과정 구분 분류 · 인간수정율 9.1→6.0% (6개월 추이) · 현재 양호 (데모)','ok')"><td>과정 구분 분류</td><td class="num">9.1</td><td class="num">8.2</td><td class="num">7.5</td><td class="num">6.8</td><td class="num">6.4</td><td class="num ok">6.0</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('훈련대상 적정성 · 인간수정율 12.4→9.2% (6개월 추이) · 주의 구간 (데모)','warn')"><td>훈련대상 적정성</td><td class="num">12.4</td><td class="num">11.0</td><td class="num">10.6</td><td class="num">9.8</td><td class="num">9.5</td><td class="num warn">9.2</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('NCS 직종 분류 · 인간수정율 19.2→14.1% (6개월 추이) · 개선필요 (데모)','bad')"><td>NCS 직종 분류</td><td class="num">19.2</td><td class="num">17.8</td><td class="num">16.5</td><td class="num">15.4</td><td class="num">14.8</td><td class="num bad">14.1</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('인프라 적정성 · 인간수정율 11.0→7.8% (6개월 추이) · 주의 구간 (데모)','warn')"><td>인프라 적정성</td><td class="num">11.0</td><td class="num">10.1</td><td class="num">9.2</td><td class="num">8.5</td><td class="num">8.1</td><td class="num warn">7.8</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('문서 분석·품질 · 인간수정율 21.5→16.8% (6개월 추이) · 개선필요 (데모)','bad')"><td>문서 분석·품질</td><td class="num">21.5</td><td class="num">20.1</td><td class="num">19.0</td><td class="num">18.2</td><td class="num">17.5</td><td class="num bad">16.8</td></tr>
          </tbody>
        </table>
        <div class="txt-muted xs" style="margin-top:8px">전사 평균 10.8% (▲ 개선 추세) · NCS·문서 분석 영역 추가 파인튜닝 예정</div>
      </div>
    </div>
  </div>

  <!-- AI 설명 품질 관리 (QUR-011) -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-shield"></span> AI 설명 품질 관리 (QUR-011) · <span class="ai-tag">XAI 품질</span></div>
    <div class="p-body">
      <div class="grid cols-3">
        <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('설명 충분성 88 · 심사근거가 충분히 제시되는지 평가 (QUR-011, 데모)','ok')"><div class="label">설명 충분성</div><div class="value">88</div><div class="gauge" style="margin-top:6px"><div class="bar"><i style="width:88%"></i></div></div></div>
        <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('설명 정확성 92 · AI 설명이 실제 근거와 일치하는지 평가 (QUR-011, 데모)','ok')"><div class="label">설명 정확성</div><div class="value">92</div><div class="gauge" style="margin-top:6px"><div class="bar"><i style="width:92%"></i></div></div></div>
        <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('설명 접근성 90 · 비전문가도 이해 가능한 수준인지 평가 (QUR-011, 데모)','ok')"><div class="label">설명 접근성</div><div class="value">90</div><div class="gauge" style="margin-top:6px"><div class="bar"><i style="width:90%"></i></div></div></div>
      </div>
      <div style="margin-top:18px">
        <h3 class="h3">분기 점검 이력</h3>
        <table class="tbl" style="margin-top:8px">
          <caption>AI 설명 품질 분기 점검 이력</caption>
          <thead><tr><th>분기</th><th>충분성</th><th>정확성</th><th>접근성</th><th>종합</th><th>비고</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('2026 Q1 점검 · 충분성 84 · 정확성 89 · 접근성 87 · 종합 86.7 · 정기 점검 완료 (데모)','ok')"><td>2026 Q1</td><td class="num">84</td><td class="num">89</td><td class="num">87</td><td class="num ok">86.7</td><td>정기 점검 완료</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('2026 Q2 점검 · 충분성 88 · 정확성 92 · 접근성 90 · 종합 90.0 · 상세수준 토글 적용으로 개선 (데모)','ok')"><td>2026 Q2</td><td class="num">88</td><td class="num">92</td><td class="num">90</td><td class="num ok">90.0</td><td>개선 — 상세수준 토글 적용</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('2026 Q3 점검 · 2026-09 예정 · 미측정 (데모)','info')"><td>2026 Q3</td><td class="num txt-muted">-</td><td class="num txt-muted">-</td><td class="num txt-muted">-</td><td class="num txt-muted">-</td><td><span class="badge neutral">예정</span> 2026-09 점검</td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- AI 피드백 집계 -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-check"></span> AI 피드백 집계 · 품질 개선 큐 적재 현황 · <span class="ai-tag">피드백 루프</span></div>
    <div class="p-body">
      <div class="grid cols-3">
        <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('도움됨 👍 1,247건 · 전체 피드백 84.3% (데모)','ok')"><div class="label">도움됨 👍</div><div class="value">1,247</div><div class="sub">전체 피드백 84.3%</div></div>
        <div class="stat bad" style="cursor:pointer" onclick="event.stopPropagation();demoToast('오류 👎 183건 · 전체 피드백 12.4% · 품질 개선 큐 자동 적재 (데모)','warn')"><div class="label">오류 👎</div><div class="value">183</div><div class="sub">전체 피드백 12.4%</div></div>
        <div class="stat warn" style="cursor:pointer" onclick="event.stopPropagation();demoToast('환각 의심 ⚠ 42건 · 전체 피드백 2.8% · 정답셋 보강 후보 (데모)','warn')"><div class="label">환각 의심 ⚠</div><div class="value">42</div><div class="sub">전체 피드백 2.8%</div></div>
      </div>
      <div style="margin-top:14px" class="flex">
        <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('품질 개선 큐 적재: 225건 · 오류·환각의심 피드백 자동 적재 (데모)','info')">품질 개선 큐 적재: 225건</span>
        <span class="tag" style="cursor:pointer" onclick="event.stopPropagation();demoToast('처리 완료: 168건 · 주 1회 정답셋 보강·파인튜닝 (데모)','ok')">처리 완료: 168건</span>
        <span class="tag" style="cursor:pointer" onclick="event.stopPropagation();demoToast('검토 중: 41건 · 파인튜닝 후보 검토 대기 (데모)','info')">검토 중: 41건</span>
        <span class="badge warn" style="cursor:pointer" onclick="event.stopPropagation();demoToast('미처리: 16건 · SLA 경과 임박 — 담당자 확인 필요 (데모)','warn')">미처리: 16건</span>
      </div>
      <div class="txt-muted xs" style="margin-top:8px">오류·환각의심 피드백은 자동으로 품질 개선 큐에 적재되며, 주 1회 정답셋 보강·파인튜닝 후보로 검토됩니다.</div>
    </div>
  </div>
</div>
