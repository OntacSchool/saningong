<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 데이터 연계 현황 대시보드 (P1-15, 전문가 #6): HRD-Net/고용보험/한국고용정보원 연계 · 적재 파이프라인 · 정합성 검증 --%>
<div id="page-content" data-ai-page="true">
  <nav class="breadcrumb" aria-label="경로"><ol><li>홈</li><li>데이터·품질</li><li aria-current="page">데이터 연계 현황</li></ol></nav>

  <div class="page-head">
    <div>
      <h2>데이터 연계 현황 대시보드</h2>
      <div class="desc">외부 시스템 연계(HRD-Net · 고용보험DB · 한국고용정보원) · 적재 파이프라인 · 정합성 검증 · 오류 로그</div>
    </div>
    <div class="actions">
      <span class="cert-badge">
        <span class="cb-icon" aria-hidden="true">✓</span>
        <span class="cb-text"><span class="cb-title">연계 정합성</span><span class="cb-sub">종합 정합성률 99.6%</span></span>
      </span>
      <button class="btn">🔄 수동 동기화</button>
    </div>
  </div>

  <div class="model-meta" style="margin-bottom:16px">
    <span class="mm-item"><span class="mm-label">ETL</span><span class="mm-value">Apache Airflow</span></span>
    <span class="mm-item"><span class="mm-label">스테이징</span><span class="mm-value">PostgreSQL</span></span>
    <span class="mm-item"><span class="mm-label">API</span><span class="mm-value">표준연계모듈</span></span>
    <span class="mm-item"><span class="mm-label">마지막 동기화</span><span class="mm-value">2026-07-25 03:00</span></span>
  </div>

  <!-- 연계 대상 카드 (4) -->
  <div class="grid cols-4">
    <div class="stat ok">
      <div class="label">HRD-Net <span class="badge ok">정상</span></div>
      <div class="value" style="font-size:18px">일1회 + 실시간</div>
      <div class="sub">마지막 동기화: 07-25 03:00</div>
      <div class="txt-muted xs" style="margin-top:6px">처리 1,284건 · 실패 0건 · 지연 0분</div>
    </div>
    <div class="stat warn">
      <div class="label">고용보험DB <span class="badge warn">지연</span></div>
      <div class="value" style="font-size:18px">월1회 배치</div>
      <div class="sub">마지막 동기화: 07-01 02:30</div>
      <div class="txt-muted xs" style="margin-top:6px">처리 8,920건 · 실패 3건 · 지연 22분</div>
    </div>
    <div class="stat ok">
      <div class="label">한국고용정보원 <span class="badge ok">정상</span></div>
      <div class="value" style="font-size:18px">필요시 API</div>
      <div class="sub">마지막 동기화: 07-24 15:12</div>
      <div class="txt-muted xs" style="margin-top:6px">처리 312건 · 실패 0건 · 지연 0분</div>
    </div>
    <div class="stat bad">
      <div class="label">기타(행정처분·NCS포털·법령정보) <span class="badge bad">오류</span></div>
      <div class="value" style="font-size:18px">일1회</div>
      <div class="sub">마지막 동기화: 07-25 03:00</div>
      <div class="txt-muted xs" style="margin-top:6px">처리 96건 · 실패 7건 · 지연 41분</div>
    </div>
  </div>

  <!-- 데이터 적재 파이프라인 시각화 -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-link"></span> 데이터 적재 파이프라인 · <span class="ai-tag">ETL 파이프라인</span></div>
    <div class="p-body">
      <div class="flow-pipe">
        <div class="fp-stage fp-raw">
          <div class="fp-title">① 원시DB</div>
          <div class="fp-count">1,247,820</div>
          <div class="fp-sub">원천 수집 (외부 API)</div>
        </div>
        <div class="fp-arrow" aria-hidden="true">▶</div>
        <div class="fp-stage fp-raw">
          <div class="fp-title">② 스테이징</div>
          <div class="fp-count">1,247,820</div>
          <div class="fp-sub">PostgreSQL (정제 대기)</div>
        </div>
        <div class="fp-arrow" aria-hidden="true">▶</div>
        <div class="fp-stage">
          <div class="fp-title">③ 정제DB</div>
          <div class="fp-count">1,246,103</div>
          <div class="fp-sub">중복·오류 제거 (-1,717)</div>
        </div>
        <div class="fp-arrow" aria-hidden="true">▶</div>
        <div class="fp-stage">
          <div class="fp-title">④ 분석DB</div>
          <div class="fp-count">1,246,103</div>
          <div class="fp-sub">정형 분석용 마트</div>
        </div>
        <div class="fp-arrow" aria-hidden="true">▶</div>
        <div class="fp-stage fp-ai" style="flex:1.4">
          <div class="fp-title">⑤ AI 저장소 분기</div>
          <div class="fp-sub">벡터DB · 그래프DB · 트리플스토어</div>
        </div>
      </div>
      <div class="flow-pipe" style="margin-top:8px">
        <div style="flex:0 0 calc(20% - 6px)"></div><div style="flex:0 0 24px"></div><div style="flex:0 0 calc(20% - 6px)"></div><div style="flex:0 0 24px"></div><div style="flex:0 0 calc(20% - 6px)"></div><div style="flex:0 0 24px"></div><div style="flex:0 0 calc(20% - 6px)"></div><div style="flex:0 0 24px"></div>
        <div class="fp-branch" style="flex:1.4">
          <div class="fp-stage fp-ai"><div class="fp-title">벡터DB</div><div class="fp-count">486,210</div><div class="fp-sub">임베딩 청크</div></div>
          <div class="fp-stage fp-ai"><div class="fp-title">그래프DB</div><div class="fp-count">128,940</div><div class="fp-sub">관계 엣지</div></div>
          <div class="fp-stage fp-ai"><div class="fp-title">트리플스토어</div><div class="fp-count">52,770</div><div class="fp-sub">온톨로지 RDF</div></div>
        </div>
      </div>
      <div class="txt-muted xs" style="margin-top:10px">단위: 레코드 수 · Airflow DAG 기준 (매일 03:00 배치 + 실시간 스트림)</div>
    </div>
  </div>

  <div class="grid cols-2">
    <!-- 정합성 검증 결과 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-check"></span> 정합성 검증 결과</div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>연계 대상별 정합성 검증 — 연계건수·내부DB건수·불일치건수·정합성률</caption>
          <thead><tr><th>연계 대상</th><th>연계건수</th><th>내부DB건수</th><th>불일치</th><th>정합성률</th></tr></thead>
          <tbody>
            <tr>
              <td>HRD-Net</td><td class="num">1,284</td><td class="num">1,284</td><td class="num ok">0</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:100%"></i></div><div class="hc-score ok">100.0%</div></div></td>
            </tr>
            <tr>
              <td>고용보험DB</td><td class="num">8,920</td><td class="num">8,917</td><td class="num warn">3</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:99%"></i></div><div class="hc-score ok">99.97%</div></div></td>
            </tr>
            <tr>
              <td>한국고용정보원</td><td class="num">312</td><td class="num">312</td><td class="num ok">0</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:100%"></i></div><div class="hc-score ok">100.0%</div></div></td>
            </tr>
            <tr>
              <td>행정처분정보</td><td class="num">54</td><td class="num">52</td><td class="num bad">2</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:96%"></i></div><div class="hc-score warn">96.3%</div></div></td>
            </tr>
            <tr>
              <td>NCS포털</td><td class="num">28</td><td class="num">27</td><td class="num bad">1</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:96%"></i></div><div class="hc-score warn">96.4%</div></div></td>
            </tr>
            <tr>
              <td>국가법령정보센터</td><td class="num">14</td><td class="num">14</td><td class="num ok">0</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:100%"></i></div><div class="hc-score ok">100.0%</div></div></td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- AI 추론결과 저장소 현황 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-robot"></span> AI 추론결과 저장소 현황 · <span class="ai-tag">AI 추론</span></div>
      <div class="p-body">
        <div class="grid cols-2">
          <div class="stat"><div class="label">추론결과 레코드 수</div><div class="value">284,612</div><div class="sub">누적 AI 판정 건수</div></div>
          <div class="stat ok"><div class="label">평균 신뢰도</div><div class="value">87.4</div><div class="sub">0~100 스케일</div></div>
        </div>
        <h3 class="h3" style="margin-top:16px">신뢰도 분포</h3>
        <table class="tbl" style="margin-top:8px">
          <caption>AI 추론결과 신뢰도 구간별 분포 (히트맵 셀)</caption>
          <thead><tr><th>신뢰도 구간</th><th>건수</th><th>비율</th><th>시각화</th></tr></thead>
          <tbody>
            <tr><td>≥85 (ok)</td><td class="num">214,820</td><td class="num">75.5%</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:75%"></i></div><div class="hc-score ok">높음</div></div></td></tr>
            <tr><td>60~84 (warn)</td><td class="num">53,210</td><td class="num">18.7%</td><td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:19%"></i></div><div class="hc-score warn">중간</div></div></td></tr>
            <tr><td>&lt;60 (bad)</td><td class="num">16,582</td><td class="num">5.8%</td><td><div class="heat-cell"><div class="hc-bar"><i class="bad" style="width:6%"></i></div><div class="hc-score bad">저신뢰</div></div></td></tr>
          </tbody>
        </table>
        <div class="txt-muted xs" style="margin-top:8px">저신뢰도(&lt;70) 비율: 8.2% · 자동으로 담당자 재검토 큐 이관</div>
      </div>
    </div>
  </div>

  <!-- 최근 연계 오류 로그 -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-warn"></span> 최근 연계 오류 로그 · <span class="ai-tag">오류 모니터링</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>최근 데이터 연계 오류 발생 이력</caption>
        <thead><tr><th>발생 시각</th><th>연계 대상</th><th>오류 내용</th><th>조치 상태</th></tr></thead>
        <tbody>
          <tr><td>2026-07-25 03:02</td><td>행정처분정보</td><td>응답 타임아웃 (30초 초과)</td><td><span class="badge warn">진행</span> 재시도 큐 적재</td></tr>
          <tr><td>2026-07-25 03:01</td><td>NCS포털</td><td>스키마 불일치 (컬럼 누락: level3_cd)</td><td><span class="badge warn">진행</span> 매핑 룰 수정 검토</td></tr>
          <tr><td>2026-07-24 03:05</td><td>고용보험DB</td><td>NULL 제약 위반 (insured_no)</td><td><span class="badge ok">해결</span> 보정 후 재적재</td></tr>
          <tr><td>2026-07-23 03:00</td><td>행정처분정보</td><td>인증 토큰 만료</td><td><span class="badge ok">해결</span> 토큰 갱신</td></tr>
          <tr><td>2026-07-22 03:08</td><td>고용보험DB</td><td>레코드 중복 (PK 충돌 3건)</td><td><span class="badge ok">해결</span> 중복 제거</td></tr>
          <tr><td>2026-07-21 15:12</td><td>한국고용정보원</td><td>API Rate Limit (429)</td><td><span class="badge ok">해결</span> 백오프 재시도</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>
