<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 심사 현황 대시보드: AI 1차 검증 통계 · SLA 준수 현황 · 기관×영역 리스크 히트맵 --%>
<div id="page-content" data-ai-page="true">
  <div class="ai-notice">
    🤖 <b>인공지능 운용 안내</b> · 본 시스템의 심사 보조 결과는 AI 기반이며, 최종 판단은 심사 담당자가 수행합니다.
  </div>

  <div class="page-head">
    <div>
      <h2>심사 현황 대시보드</h2>
      <div class="desc">사업주 직업훈련 과정심사 현황 · AI 자동검증 통계 · SLA/리스크 모니터링</div>
    </div>
    <div class="actions">
      <button class="btn">📥 엑셀 다운로드</button>
      <button class="btn primary">+ 신규 심사 등록</button>
    </div>
  </div>

  <!-- SLA 준수 현황 위젯 -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-shield"></span> SLA 준수 현황 · <span class="ai-tag" style="cursor:pointer" onclick="demoToast('AI 인프라 모니터링 — SLA 자동 측정(데모)','info')">AI 인프라 모니터링</span></div>
    <div class="p-body">
      <div class="grid cols-4">
        <div class="stat ok"><div class="label">가용성</div><div class="value">99.7%</div><div class="sub">목표 99.5% · 준수</div></div>
        <div class="stat ok"><div class="label">월 다운타임</div><div class="value">1.2h</div><div class="sub">한도 3.6h · 준수</div></div>
        <div class="stat warn"><div class="label">응답 3초 준수율</div><div class="value">98.2%</div><div class="sub">목표 99% · 주의</div></div>
        <div class="stat warn"><div class="label">동시 처리</div><div class="value">42건</div><div class="sub">목표 50건 · 주의</div></div>
      </div>
      <div class="txt-muted sm" style="margin-top:8px">측정구간: 2026-07-01 ~ 07-25 · 자세히: SLA/성능 관리 화면</div>
    </div>
  </div>

  <!-- 통계 카드 -->
  <div class="grid cols-4">
    <div class="stat"><div class="label">이번 달 심사 대기</div><div class="value">128</div><div class="sub">전주 대비 +12</div></div>
    <div class="stat ok"><div class="label">AI 적합 자동분류</div><div class="value">73</div><div class="sub">57.0% · 담당자 확인 전</div></div>
    <div class="stat warn"><div class="label">확인필요</div><div class="value">38</div><div class="sub">신뢰도 60 미만</div></div>
    <div class="stat bad"><div class="label">부적합 의심</div><div class="value">17</div><div class="sub">담당자 검토 대상</div></div>
  </div>

  <div class="grid cols-2">
    <!-- 심사 영역별 AI 처리 현황 -->
    <div class="panel">
      <div class="p-head">심사 영역별 AI 자동검증 현황</div>
      <div class="p-body tight">
        <table class="tbl">
          <thead><tr><th>심사 영역</th><th>대상</th><th>적합</th><th>확인필요</th><th>부적합</th><th>AI 처리율</th></tr></thead>
          <tbody>
            <tr><td>과정 구분 분류</td><td class="num">32</td><td class="num ok">21</td><td class="num warn">7</td><td class="num bad">4</td><td class="num">91%</td></tr>
            <tr><td>훈련대상 적정성</td><td class="num">28</td><td class="num ok">18</td><td class="num warn">6</td><td class="num bad">4</td><td class="num">88%</td></tr>
            <tr><td>NCS 직종 분류</td><td class="num">24</td><td class="num ok">16</td><td class="num warn">5</td><td class="num bad">3</td><td class="num">85%</td></tr>
            <tr><td>인프라 적정성</td><td class="num">19</td><td class="num ok">11</td><td class="num warn">6</td><td class="num bad">2</td><td class="num">79%</td></tr>
            <tr><td>문서 분석·품질</td><td class="num">25</td><td class="num ok">7</td><td class="num warn">14</td><td class="num bad">4</td><td class="num">72%</td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- 최근 심사 대기 목록 -->
    <div class="panel">
      <div class="p-head">최근 AI 1차 검증 대기 목록</div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>최근 AI 1차 검증 대기 목록 — 과정명·훈련기관·구분·AI 판정·신뢰도(히트맵)</caption>
          <thead><tr><th>과정명</th><th>훈련기관</th><th>구분</th><th>AI 판정</th><th>신뢰도</th></tr></thead>
          <tbody>
            <tr><td>스마트제조 PLC운용</td><td>(주)테크엔</td><td><span class="badge neutral">직무법정</span></td><td><span class="badge ok">적합</span></td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:92%"></i></div><div class="hc-score ok">92</div></div></td></tr>
            <tr><td>사무보조 엑셀실무</td><td>인재개발원</td><td><span class="badge neutral">직무법정</span></td><td><span class="badge warn">확인필요</span></td><td><div class="heat-cell"><div class="hc-bar"><i class="bad" style="width:58%"></i></div><div class="hc-score bad">58</div></div></td></tr>
            <tr><td>용접기능사 대비반</td><td>금속산업(주)</td><td><span class="badge neutral">직무법정</span></td><td><span class="badge ok">적합</span></td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:88%"></i></div><div class="hc-score ok">88</div></div></td></tr>
            <tr><td>재테크 입문과정</td><td>금융연수원</td><td><span class="badge neutral">직무법정</span></td><td><span class="badge bad">부적합</span></td><td><div class="heat-cell"><div class="hc-bar"><i class="bad" style="width:41%"></i></div><div class="hc-score bad">41</div></div></td></tr>
            <tr><td>바리스타 실무과정</td><td>커피아카데미</td><td><span class="badge neutral">직무법정</span></td><td><span class="badge warn">확인필요</span></td><td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:63%"></i></div><div class="hc-score warn">63</div></div></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 리스크 히트맵: 훈련기관 × 심사영역 부적합률 -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-graph"></span> 기관×심사영역 리스크 히트맵 (부적합률 %) · <span class="ai-tag" style="cursor:pointer" onclick="demoToast('AI 리스크 분석 — 부적합률 예측(데모)','info')">AI 리스크 분석</span></div>
    <div class="p-body tight">
      <div class="risk-heatmap">
        <table>
          <caption>훈련기관(5개)과 심사영역(5개) 교차 부적합률 — 색상: 낮음(≤5%)/중간(6~10%)/높음(&gt;10%)</caption>
          <thead>
            <tr><th scope="col">훈련기관</th><th scope="col">과정 구분</th><th scope="col">훈련대상</th><th scope="col">NCS 직종</th><th scope="col">인프라</th><th scope="col">문서 품질</th></tr>
          </thead>
          <tbody>
            <tr><th scope="row" class="rh-org" style="cursor:pointer" onclick="demoToast('(주)테크엔 — 기관별 리스크 상세(데모)','info')">(주)테크엔</th><td class="rh-cell lvl-low">3.1</td><td class="rh-cell lvl-low">2.8</td><td class="rh-cell lvl-mid">6.4</td><td class="rh-cell lvl-low">4.2</td><td class="rh-cell lvl-mid">7.1</td></tr>
            <tr><th scope="row" class="rh-org" style="cursor:pointer" onclick="demoToast('인재개발원 — 기관별 리스크 상세(데모)','info')">인재개발원</th><td class="rh-cell lvl-low">4.5</td><td class="rh-cell lvl-mid">8.2</td><td class="rh-cell lvl-high">12.6</td><td class="rh-cell lvl-low">5.0</td><td class="rh-cell lvl-high">15.3</td></tr>
            <tr><th scope="row" class="rh-org" style="cursor:pointer" onclick="demoToast('금속산업(주) — 기관별 리스크 상세(데모)','info')">금속산업(주)</th><td class="rh-cell lvl-low">2.1</td><td class="rh-cell lvl-low">1.9</td><td class="rh-cell lvl-low">3.4</td><td class="rh-cell lvl-mid">9.7</td><td class="rh-cell lvl-low">4.8</td></tr>
            <tr><th scope="row" class="rh-org" style="cursor:pointer" onclick="demoToast('금융연수원 — 기관별 리스크 상세(데모)','info')">금융연수원</th><td class="rh-cell lvl-high">14.2</td><td class="rh-cell lvl-mid">7.8</td><td class="rh-cell lvl-high">18.5</td><td class="rh-cell lvl-low">2.3</td><td class="rh-cell lvl-high">11.4</td></tr>
            <tr><th scope="row" class="rh-org" style="cursor:pointer" onclick="demoToast('커피아카데미 — 기관별 리스크 상세(데모)','info')">커피아카데미</th><td class="rh-cell lvl-mid">6.9</td><td class="rh-cell lvl-low">3.2</td><td class="rh-cell lvl-mid">8.6</td><td class="rh-cell lvl-high">13.1</td><td class="rh-cell lvl-low">5.4</td></tr>
          </tbody>
        </table>
        <div class="rh-legend">
          <span class="lg" style="cursor:pointer" onclick="demoToast('낮음: 부적합률 5% 이하(데모)','info')"><span class="sw low"></span> 낮음 (≤5%)</span>
          <span class="lg" style="cursor:pointer" onclick="demoToast('중간: 부적합률 6~10%(데모)','warn')"><span class="sw mid"></span> 중간 (6~10%)</span>
          <span class="lg" style="cursor:pointer" onclick="demoToast('높음: 부적합률 10% 초과(데모)','warn')"><span class="sw high"></span> 높음 (&gt;10%)</span>
          <span class="txt-muted" style="margin-left:auto">부적합률 = AI 부적합 판정 건수 / 심사 대상 건수</span>
        </div>
      </div>
    </div>
  </div>

  <div class="panel">
    <div class="p-head">AI 처리 추이 (최근 6개월) · <span class="ai-tag" style="cursor:pointer" onclick="demoToast('AI 생성 통계 — 처리 건수 자동 집계(데모)','info')">AI 생성 통계</span></div>
    <div class="p-body">
      <div style="display:flex;align-items:flex-end;gap:18px;height:160px;padding:10px 0">
        <!-- 간단 막대그래프 (CSS) -->
        <div style="flex:1;text-align:center;cursor:pointer" onclick="demoToast('2월: AI 1차 검증 142건(데모)','info')"><div style="height:60%;background:#c3d6ea;border-radius:4px"></div><div style="font-size:11px;color:#6b7785;margin-top:6px">2월</div></div>
        <div style="flex:1;text-align:center;cursor:pointer" onclick="demoToast('3월: AI 1차 검증 168건(데모)','info')"><div style="height:72%;background:#c3d6ea;border-radius:4px"></div><div style="font-size:11px;color:#6b7785;margin-top:6px">3월</div></div>
        <div style="flex:1;text-align:center;cursor:pointer" onclick="demoToast('4월: AI 1차 검증 156건(데모)','info')"><div style="height:65%;background:#c3d6ea;border-radius:4px"></div><div style="font-size:11px;color:#6b7785;margin-top:6px">4월</div></div>
        <div style="flex:1;text-align:center;cursor:pointer" onclick="demoToast('5월: AI 1차 검증 198건(데모)','info')"><div style="height:84%;background:#c3d6ea;border-radius:4px"></div><div style="font-size:11px;color:#6b7785;margin-top:6px">5월</div></div>
        <div style="flex:1;text-align:center;cursor:pointer" onclick="demoToast('6월: AI 1차 검증 184건(데모)','info')"><div style="height:78%;background:#c3d6ea;border-radius:4px"></div><div style="font-size:11px;color:#6b7785;margin-top:6px">6월</div></div>
        <div style="flex:1;text-align:center;cursor:pointer" onclick="demoToast('7월: AI 1차 검증 224건(누적·현재일 기준)(데모)','ok')"><div style="height:95%;background:#2c7be5;border-radius:4px"></div><div style="font-size:11px;color:#00376b;font-weight:600;margin-top:6px">7월</div></div>
      </div>
      <div class="txt-muted" style="font-size:12px;margin-top:8px">단위: AI 1차 검증 건수 · 7월은 현재일 기준 누적</div>
    </div>
  </div>
</div>
