<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- PM/KPI/위험 대시보드 (P2-3, G8): WBS 진척도 · KPI · 위험 등록부 · 이슈 · 투입인력 · 하자보수 · 산출물 --%>
<div id="page-content" data-ai-page="true">
  <nav class="breadcrumb" aria-label="경로"><ol><li>홈</li><li>관리자</li><li aria-current="page">PM/위험 관리</li></ol></nav>

  <div class="page-head">
    <div>
      <h2>PM / KPI / 위험 관리 대시보드</h2>
      <div class="desc">WBS 진척도 · KPI 현황 · 위험 등록부 · 이슈 · 투입인력 · 하자보수 이력 · 산출물 제출 현황 (사업일정 D-87)</div>
    </div>
    <div class="actions">
      <button class="btn" onclick="event.stopPropagation();demoToast('주간 진척 보고서 PDF 생성 중… (WBS·KPI·위험·이슈·투입인력·하자보수·산출물 포함, 데모)','info')">📋 주간 진척 보고서</button>
      <button class="btn primary" onclick="event.stopPropagation();demoToast('위험 등록 폼 — ID·내용·영향·가능성·대응·담당자 입력 (데모)','info')">+ 위험 등록</button>
    </div>
  </div>

  <!-- WBS 진척도 (150일) -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-graph"></span> WBS 진척도 (총 150일 · 7단계) · <span class="ai-tag" style="cursor:pointer" onclick="demoToast('AI 진척 자동 집계 — 각 단계별 산출물·커밋 기반 진척률 자동 산출 (데모)','info')">진척 자동 집계</span></div>
    <div class="p-body">
      <div class="wbs-bar">
        <div class="wb-phase wb-done" style="cursor:pointer" onclick="event.stopPropagation();demoToast('요구분석 · 진척 100% · D1-15 · 완료 (데모)','ok')"><div class="wb-name">요구분석</div><div class="wb-fill"><i style="width:100%"></i></div><div class="wb-pct">100%</div><div class="wb-days">D1-15</div></div>
        <div class="wb-phase wb-done" style="cursor:pointer" onclick="event.stopPropagation();demoToast('설계 · 진척 85% · D16-40 · 완료 (데모)','ok')"><div class="wb-name">설계</div><div class="wb-fill"><i style="width:85%"></i></div><div class="wb-pct">85%</div><div class="wb-days">D16-40</div></div>
        <div class="wb-phase wb-active" style="cursor:pointer" onclick="event.stopPropagation();demoToast('AI 구축 · 진척 40% · D30-90 · 진행 중 (데모)','info')"><div class="wb-name">AI 구축</div><div class="wb-fill"><i style="width:40%"></i></div><div class="wb-pct">40%</div><div class="wb-days">D30-90</div></div>
        <div class="wb-phase wb-active" style="cursor:pointer" onclick="event.stopPropagation();demoToast('화면 개발 · 진척 35% · D45-100 · 진행 중 (데모)','info')"><div class="wb-name">화면 개발</div><div class="wb-fill"><i style="width:35%"></i></div><div class="wb-pct">35%</div><div class="wb-days">D45-100</div></div>
        <div class="wb-phase wb-pending" style="cursor:pointer" onclick="event.stopPropagation();demoToast('시험 · 진척 0% · D95-120 · 대기 (데모)','info')"><div class="wb-name">시험</div><div class="wb-fill"><i style="width:0%"></i></div><div class="wb-pct">0%</div><div class="wb-days">D95-120</div></div>
        <div class="wb-phase wb-pending" style="cursor:pointer" onclick="event.stopPropagation();demoToast('교육 · 진척 0% · D120-130 · 대기 (데모)','info')"><div class="wb-name">교육</div><div class="wb-fill"><i style="width:0%"></i></div><div class="wb-pct">0%</div><div class="wb-days">D120-130</div></div>
        <div class="wb-phase wb-pending" style="cursor:pointer" onclick="event.stopPropagation();demoToast('안정화 · 진척 0% · D130-150 · 대기 (데모)','info')"><div class="wb-name">안정화</div><div class="wb-fill"><i style="width:0%"></i></div><div class="wb-pct">0%</div><div class="wb-days">D130-150</div></div>
      </div>
      <div class="txt-muted xs" style="margin-top:8px">전체 진척률: 37% · 진행 단계: AI 구축·화면 개발 (병렬) · 잔여 일정: 87일</div>
    </div>
  </div>

  <!-- KPI stat cards -->
  <div class="grid cols-4">
    <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('일정 준수율 96% · 목표 95% 초과 준수 (데모)','ok')"><div class="label">일정 준수율</div><div class="value">96%</div><div class="sub">목표 95% · 준수</div></div>
    <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('산출물 제출률 92% · 23/25건 제출 · 목표 준수 (데모)','ok')"><div class="label">산출물 제출률</div><div class="value">92%</div><div class="sub">23/25건 제출</div></div>
    <div class="stat warn" style="cursor:pointer" onclick="event.stopPropagation();demoToast('품질검사 통과율 88% · 목표 90% 미달 · 주의 (데모)','warn')"><div class="label">품질검사 통과율</div><div class="value">88%</div><div class="sub">목표 90% · 주의</div></div>
    <div class="stat warn" style="cursor:pointer" onclick="event.stopPropagation();demoToast('위험 발생 3건 · 해결 2건 · 진행 1건 (데모)','warn')"><div class="label">위험 발생</div><div class="value">3건</div><div class="sub">해결 2건 · 진행 1건</div></div>
  </div>

  <div class="grid cols-2">
    <!-- 위험 등록부 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-warn"></span> 위험 등록부</div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>프로젝트 위험 등록부 — 위험ID·내용·영향도·가능성·대응전략·담당자·상태</caption>
          <thead><tr><th>ID</th><th>위험 내용</th><th>영향</th><th>가능성</th><th>대응</th><th>담당</th><th>상태</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('R-01 · AI 신뢰성 부족 (저신뢰 판정 다수) · 영향 상 · 가능성 중 · 완화(XAI·HITL) · 담당 AI엔지 · 진행 (데모)','warn')"><td>R-01</td><td>AI 신뢰성 부족 (저신뢰 판정 다수)</td><td><span class="badge bad">상</span></td><td>중</td><td>완화 (XAI·HITL)</td><td>AI엔지</td><td><span class="badge warn">진행</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('R-02 · 폐쇄망 LLM 성능 한계 · 영향 상 · 완화(파인튜닝) · 담당 AI엔지 · 해결 (데모)','ok')"><td>R-02</td><td>폐쇄망 LLM 성능 한계</td><td><span class="badge bad">상</span></td><td>중</td><td>완화 (파인튜닝)</td><td>AI엔지</td><td><span class="badge ok">해결</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('R-03 · 일정 지연 (AI 구축·화면 병목) · 영향 중 · 가능성 상 · 완화(병렬 수행) · 담당 PM · 진행 (데모)','warn')"><td>R-03</td><td>일정 지연 (AI 구축·화면 병목)</td><td><span class="badge warn">중</span></td><td>상</td><td>완화 (병렬 수행)</td><td>PM</td><td><span class="badge warn">진행</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('R-04 · 개인정보 침해 (심사데이터 누출) · 영향 상 · 전가(PIA·보험) · 담당 보안 · 해결 (데모)','ok')"><td>R-04</td><td>개인정보 침해 (심사데이터 누출)</td><td><span class="badge bad">상</span></td><td>하</td><td>전가 (PIA·보험)</td><td>보안</td><td><span class="badge ok">해결</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('R-05 · 외부 연계 API 변경 (HRD-Net) · 영향 중 · 완화(버전 합의) · 담당 백엔드 · 해결 (데모)','ok')"><td>R-05</td><td>외부 연계 API 변경 (HRD-Net)</td><td><span class="badge warn">중</span></td><td>중</td><td>완화 (버전 합의)</td><td>백엔드</td><td><span class="badge ok">해결</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('R-06 · 훈련교사 부재 시 심사 품질 저하 · 영향 중 · 수용(모니터링) · 담당 도메인 · 관찰 (데모)','info')"><td>R-06</td><td>훈련교사 부재 시 심사 품질 저하</td><td><span class="badge warn">중</span></td><td>중</td><td>수용 (모니터링)</td><td>도메인</td><td><span class="badge neutral">관찰</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('R-07 · 운영 인력 숙련도 부족 · 영향 하 · 완화(교육 강화) · 담당 PM · 관찰 (데모)','info')"><td>R-07</td><td>운영 인력 숙련도 부족</td><td><span class="badge neutral">하</span></td><td>중</td><td>완화 (교육 강화)</td><td>PM</td><td><span class="badge neutral">관찰</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- 이슈 현황 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-warn"></span> 이슈 현황 (최근)</div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>최근 이슈 목록 — 이슈·등록일·담당자·상태·우선순위</caption>
          <thead><tr><th>이슈</th><th>등록일</th><th>담당</th><th>우선</th><th>상태</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('이슈 · NCS 직종 분류 정확률 82% (임계 85% 미달) · 07-24 · 담당 AI엔지 · 우선 상 · 진행 (데모)','warn')"><td>NCS 직종 분류 정확률 82% (임계 85% 미달)</td><td>07-24</td><td>AI엔지</td><td><span class="badge bad">상</span></td><td><span class="badge warn">진행</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('이슈 · 고용보험DB 월1회 배치 지연 (22분) · 07-23 · 담당 백엔드 · 우선 중 · 진행 (데모)','warn')"><td>고용보험DB 월1회 배치 지연 (22분)</td><td>07-23</td><td>백엔드</td><td><span class="badge warn">중</span></td><td><span class="badge warn">진행</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('이슈 · p99 응답시간 3.4s (임계 3.0s 초과) · 07-24 · 담당 인프라 · 우선 중 · 해결 (데모)','ok')"><td>p99 응답시간 3.4s (임계 3.0s 초과)</td><td>07-24</td><td>인프라</td><td><span class="badge warn">중</span></td><td><span class="badge ok">해결</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('이슈 · 행정처분정보 연계 타임아웃 반복 · 07-25 · 담당 백엔드 · 우선 중 · 진행 (데모)','warn')"><td>행정처분정보 연계 타임아웃 반복</td><td>07-25</td><td>백엔드</td><td><span class="badge warn">중</span></td><td><span class="badge warn">진행</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('이슈 · 문서 분석 환각률 5.2% (임계 초과) · 07-22 · 담당 AI엔지 · 우선 상 · 진행 (데모)','warn')"><td>문서 분석 환각률 5.2% (임계 초과)</td><td>07-22</td><td>AI엔지</td><td><span class="badge bad">상</span></td><td><span class="badge warn">진행</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('이슈 · 산출물(운영매뉴얼) 검수 지연 · 07-20 · 담당 PM · 우선 하 · 관찰 (데모)','info')"><td>산출물(운영매뉴얼) 검수 지연</td><td>07-20</td><td>PM</td><td><span class="badge neutral">하</span></td><td><span class="badge neutral">관찰</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 투입인력 현황 -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-log"></span> 투입인력 현황</div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>역할별 투입인원·투입률·투입기간</caption>
        <thead><tr><th>역할</th><th>투입인원</th><th>투입률</th><th>투입 기간</th><th>비고</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('PM · 1명 · 투입률 100% · 전 과정 (D1-150) · 책임자 (데모)','ok')"><td>PM</td><td class="num">1명</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:100%"></i></div><div class="hc-score ok">100%</div></div></td><td>전 과정 (D1-150)</td><td>책임자</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('AI 엔지니어 · 3명 · 투입률 80% · D20-130 · LLM/RAG/VLM (데모)','warn')"><td>AI 엔지니어</td><td class="num">3명</td><td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:80%"></i></div><div class="hc-score warn">80%</div></div></td><td>D20-130</td><td>LLM/RAG/VLM</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('백엔드 · 2명 · 투입률 90% · D16-130 · eGov 연동 (데모)','ok')"><td>백엔드</td><td class="num">2명</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:90%"></i></div><div class="hc-score ok">90%</div></div></td><td>D16-130</td><td>eGov 연동</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('프론트엔드 · 2명 · 투입률 70% · D30-120 · JSP 화면 (데모)','warn')"><td>프론트엔드</td><td class="num">2명</td><td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:70%"></i></div><div class="hc-score warn">70%</div></div></td><td>D30-120</td><td>JSP 화면</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('DBA · 1명 · 투입률 60% · D16-130 · 연계/정합성 (데모)','ok')"><td>DBA</td><td class="num">1명</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:60%"></i></div><div class="hc-score ok">60%</div></div></td><td>D16-130</td><td>연계/정합성</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('QA · 1명 · 투입률 40% · D80-140 · 시험/접근성 (데모)','ok')"><td>QA</td><td class="num">1명</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:40%"></i></div><div class="hc-score ok">40%</div></div></td><td>D80-140</td><td>시험/접근성</td></tr>
          </tbody>
      </table>
    </div>
  </div>

  <div class="grid cols-2">
    <!-- 하자보수 이력 (PSR-003) -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-check"></span> 하자보수 이력 (PSR-003) · 12개월 무상 보수</div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>하자보수 접수 이력 — 유형·내용·처리기한·완료일·SLA 준수</caption>
          <thead><tr><th>접수일</th><th>유형</th><th>내용</th><th>기한</th><th>완료</th><th>SLA</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('하자보수 · 07-22 접수 · 개선 · XAI 상세수준 토글 추가 · 기한 07-29 · 완료 07-26 · SLA 준수 (데모)','ok')"><td>07-22</td><td><span class="badge warn">개선</span></td><td>XAI 상세수준 토글 추가</td><td>07-29</td><td>07-26</td><td><span class="badge ok">준수</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('하자보수 · 07-18 접수 · 하자 · 대기목록 신뢰도 미표시 · 기한 07-21 · 완료 07-20 · SLA 준수 (데모)','ok')"><td>07-18</td><td><span class="badge bad">하자</span></td><td>대기목록 신뢰도 미표시</td><td>07-21</td><td>07-20</td><td><span class="badge ok">준수</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('하자보수 · 07-15 접수 · 개선 · SLA 위젯 대시보드 추가 · 기한 07-22 · 완료 07-21 · SLA 준수 (데모)','ok')"><td>07-15</td><td><span class="badge warn">개선</span></td><td>SLA 위젯 대시보드 추가</td><td>07-22</td><td>07-21</td><td><span class="badge ok">준수</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('하자보수 · 07-10 접수 · 하자 · 연계 오류 로그 누락 · 기한 07-13 · 완료 07-12 · SLA 준수 (데모)','ok')"><td>07-10</td><td><span class="badge bad">하자</span></td><td>연계 오류 로그 누락</td><td>07-13</td><td>07-12</td><td><span class="badge ok">준수</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('하자보수 · 07-05 접수 · 개선 · 리스크 히트맵 기관 추가 · 기한 07-12 · 미완료 · SLA 진행 (데모)','warn')"><td>07-05</td><td><span class="badge warn">개선</span></td><td>리스크 히트맵 기관 추가</td><td>07-12</td><td>-</td><td><span class="badge warn">진행</span></td></tr>
          </tbody>
        </table>
        <div class="txt-muted xs" style="padding:8px 12px">무상 보수 기간: 납품일로부터 12개월 (2026-08 ~ 2027-07)</div>
      </div>
    </div>

    <!-- 산출물 제출 현황 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-doc"></span> 산출물 제출 현황</div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>산출물 제출 및 검수 현황</caption>
          <thead><tr><th>산출물</th><th>제출 상태</th><th>검수 결과</th><th>비고</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('요구사항 분석서 · 제출 · 합격 · 07-10 승인 (데모)','ok')"><td>요구사항 분석서</td><td><span class="badge ok">제출</span></td><td><span class="badge ok">합격</span></td><td>07-10 승인</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('시스템 설계서 · 제출 · 보완 · 아키텍처 보완 필요 (데모)','warn')"><td>시스템 설계서</td><td><span class="badge ok">제출</span></td><td><span class="badge warn">보완</span></td><td>아키텍처 보완</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('AI 모델 설계서 · 제출 · 합격 · 07-18 승인 (데모)','ok')"><td>AI 모델 설계서</td><td><span class="badge ok">제출</span></td><td><span class="badge ok">합격</span></td><td>07-18 승인</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('소스 코드 · 부분 제출(70%) · 검수 대기 (데모)','info')"><td>소스 코드</td><td><span class="badge warn">부분</span></td><td><span class="badge neutral">대기</span></td><td>70% 제출</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('완료 보고서 · 미제출 · 예정 D150 (데모)','info')"><td>완료 보고서</td><td><span class="badge neutral">미제출</span></td><td><span class="badge neutral">-</span></td><td>예정 D150</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('운영 매뉴얼 · 부분 제출 · 검수 지연 (데모)','info')"><td>운영 매뉴얼</td><td><span class="badge warn">부분</span></td><td><span class="badge neutral">대기</span></td><td>검수 지연</td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('사용자 교육 자료 · 미제출 · 예정 D120 (데모)','info')"><td>사용자 교육 자료</td><td><span class="badge neutral">미제출</span></td><td><span class="badge neutral">-</span></td><td>예정 D120</td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>
