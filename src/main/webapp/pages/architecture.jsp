<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 폐쇄망/클라우드 아키텍처 (P2-4, G3): 레이어 다이어그램 · 보안 정책 · 컨테이너/배포 · 국가클라우드 준수 --%>
<div id="page-content" data-ai-page="true">
  <nav class="breadcrumb" aria-label="경로"><ol><li>홈</li><li>관리자</li><li aria-current="page">시스템 아키텍처</li></ol></nav>

  <div class="page-head">
    <div>
      <h2>시스템 아키텍처</h2>
      <div class="desc">폐쇄망(AI) · 내부망(WEB/AP) · 전용망(연계) 분리 구조 · 보안 정책 · 컨테이너/배포 · 국가 클라우드 준수</div>
    </div>
    <div class="actions">
      <span class="cert-badge" style="cursor:pointer" onclick="event.stopPropagation();demoToast('국가 클라우드 컴퓨팅 보안 가이드라인 준수 · 대구센터 · 행안부 고시 (데모)','ok')">
        <span class="cb-icon" aria-hidden="true">✓</span>
        <span class="cb-text"><span class="cb-title">국가 클라우드 준수</span><span class="cb-sub">보안 가이드라인 준수 · 대구센터</span></span>
      </span>
      <button class="btn" onclick="event.stopPropagation();demoToast('아키텍처 도면 PDF 생성 중… (망 분리 다이어그램·보안 정책·컨테이너/배포 포함, 데모)','info')">🖨️ 아키텍처 도면</button>
    </div>
  </div>

  <!-- 성능/가용성 요약 -->
  <div class="grid cols-4">
    <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('가용성 99.5%+ · SLA 목표 준수 (데모)','ok')"><div class="label">가용성</div><div class="value">99.5%+</div><div class="sub">SLA 목표 준수</div></div>
    <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('RTO 30분 · 목표 복구 시간 (데모)','ok')"><div class="label">RTO</div><div class="value">30분</div><div class="sub">목표 복구 시간</div></div>
    <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('RPO 1시간 · 목표 복구 시점 (데모)','ok')"><div class="label">RPO</div><div class="value">1시간</div><div class="sub">목표 복구 시점</div></div>
    <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('동시 세션 50 / 일일 10,000건 처리 (데모)','ok')"><div class="label">동시/일 처리</div><div class="value">50 / 10,000</div><div class="sub">세션 / 일일 건수</div></div>
  </div>

  <!-- 아키텍처 다이어그램 -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-link"></span> 아키텍처 다이어그램 (망 분리 구조) · <span class="ai-tag" style="cursor:pointer" onclick="demoToast('폐쇄망 AI — 외부 인터넷 차단된 폐쇄망 AI 서비스 (데모)','info')">폐쇄망 AI</span></div>
    <div class="p-body">
      <div class="arch">

        <!-- 사용자층 -->
        <div class="arch-layer net-internal" style="cursor:pointer" onclick="event.stopPropagation();demoToast('사용자층 · 내부망 · 심사담당자/관리자/운영자 PC · RBAC 인증 (데모)','info')">
          <span class="al-tag">사용자층 · 내부망</span>
          <div class="arch-nodes">
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('심사담당자 PC · 내부망 접근 · RBAC 인증 (데모)','info')"><div class="an-title">심사담당자 PC</div><div class="an-sub">내부망 접근 · RBAC 인증</div></div>
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('관리자 PC · 내부망 · 관리자 권한 (데모)','info')"><div class="an-title">관리자 PC</div><div class="an-sub">내부망 · 관리자 권한</div></div>
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('운영자 PC · 내부망 · 모니터링 콘솔 (데모)','info')"><div class="an-title">운영자 PC</div><div class="an-sub">내부망 · 모니터링 콘솔</div></div>
          </div>
        </div>

        <div class="arch-flow" style="cursor:pointer" onclick="event.stopPropagation();demoToast('흐름 · HTTPS (TLS 1.3) · 사용자층 → WEB/AP (데모)','info')">▼<span class="af-label">HTTPS (TLS 1.3)</span></div>

        <!-- WEB/AP층 -->
        <div class="arch-layer net-internal" style="cursor:pointer" onclick="event.stopPropagation();demoToast('WEB/AP 층 · 내부망 · Nginx/Tomcat(eGov)/API Gateway (데모)','info')">
          <span class="al-tag">WEB / AP 층 · 내부망</span>
          <div class="arch-nodes">
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('Nginx (Reverse Proxy) · 로드밸런싱 · TLS 종단 · Rate Limit (데모)','info')"><div class="an-title">Nginx (Reverse Proxy)</div><div class="an-sub">로드밸런싱 · TLS 종단 · Rate Limit</div></div>
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('Tomcat (eGov) · 전자정부표준프레임워크 · JSP (데모)','info')"><div class="an-title">Tomcat (eGov)</div><div class="an-sub">전자정부표준프레임워크 · JSP</div></div>
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('API Gateway · 인증 · 권한 · 라우팅 (데모)','info')"><div class="an-title">API Gateway</div><div class="an-sub">인증 · 권한 · 라우팅</div></div>
          </div>
        </div>

        <div class="arch-flow" style="cursor:pointer" onclick="event.stopPropagation();demoToast('흐름 · 내부망 → 폐쇄망 게이트웨이 (단방향) (데모)','info')">▼<span class="af-label">내부망 → 폐쇄망 게이트웨이 (단방향)</span></div>

        <!-- AI 서비스층 (폐쇄망) -->
        <div class="arch-layer net-closed" style="cursor:pointer" onclick="event.stopPropagation();demoToast('AI 서비스층 · 폐쇄망(외부 인터넷 차단) · LLM/VLM/임베딩/RAG/XAI (데모)','info')">
          <span class="al-tag">AI 서비스층 · 폐쇄망 (외부 인터넷 차단)</span>
          <div class="arch-sideband"><span class="sb">외부망 분리</span><span class="sb">토큰수 제한</span></div>
          <div class="arch-nodes">
            <div class="arch-node ai-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('LLM 서빙 · KR-LLM-70B · vLLM (데모)','info')"><div class="an-title">LLM 서빙</div><div class="an-sub">KR-LLM-70B · vLLM</div></div>
            <div class="arch-node ai-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('VLM 서빙 · 문서/서명 이미지 분석 (데모)','info')"><div class="an-title">VLM 서빙</div><div class="an-sub">문서/서명 이미지 분석</div></div>
            <div class="arch-node ai-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('임베딩 서비스 · HRD-Embed-1B (데모)','info')"><div class="an-title">임베딩 서비스</div><div class="an-sub">HRD-Embed-1B</div></div>
            <div class="arch-node ai-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('RAG 게이트웨이 · 검색·재순위·컨텍스트 (데모)','info')"><div class="an-title">RAG 게이트웨이</div><div class="an-sub">검색·재순위·컨텍스트</div></div>
            <div class="arch-node ai-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('XAI 엔진 · 설명 생성 · 팩터 추출 (데모)','info')"><div class="an-title">XAI 엔진</div><div class="an-sub">설명 생성 · 팩터 추출</div></div>
          </div>
        </div>

        <div class="arch-flow" style="cursor:pointer" onclick="event.stopPropagation();demoToast('흐름 · 데이터 접근 (내부 호출) · AI서비스 → 데이터층 (데모)','info')">▼<span class="af-label">데이터 접근 (내부 호출)</span></div>

        <!-- 데이터층 (폐쇄망) -->
        <div class="arch-layer net-closed" style="cursor:pointer" onclick="event.stopPropagation();demoToast('데이터층 · 폐쇄망 · 통합DB/벡터DB/그래프DB/트리플스토어/파일 (데모)','info')">
          <span class="al-tag">데이터층 · 폐쇄망</span>
          <div class="arch-sideband"><span class="sb">AES-256 암호화</span><span class="sb">무결성 검증</span></div>
          <div class="arch-nodes">
            <div class="arch-node ai-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('통합DB · PostgreSQL (데모)','info')"><div class="an-title">통합DB</div><div class="an-sub">PostgreSQL</div></div>
            <div class="arch-node ai-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('벡터DB · 임베딩 청크 검색 (데모)','info')"><div class="an-title">벡터DB</div><div class="an-sub">임베딩 청크 검색</div></div>
            <div class="arch-node ai-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('그래프DB · 관계 엣지 (데모)','info')"><div class="an-title">그래프DB</div><div class="an-sub">관계 엣지</div></div>
            <div class="arch-node ai-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('트리플스토어 · 온톨로지 RDF (데모)','info')"><div class="an-title">트리플스토어</div><div class="an-sub">온톨로지 RDF</div></div>
            <div class="arch-node ai-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('파일스토리지 · 문서/이미지 객체 (데모)','info')"><div class="an-title">파일스토리지</div><div class="an-sub">문서/이미지 객체</div></div>
          </div>
        </div>

        <div class="arch-flow" style="cursor:pointer" onclick="event.stopPropagation();demoToast('흐름 · 전용망 연계 (방화벽 경유) · 데이터층 ↔ 연계층 (데모)','info')">◀ ▶<span class="af-label">전용망 연계 (방화벽 경유)</span></div>

        <!-- 연계층 (전용망) -->
        <div class="arch-layer net-dedicated" style="cursor:pointer" onclick="event.stopPropagation();demoToast('연계층 · 전용망 · HRD-Net/고용보험DB/한국고용정보원/표준연계모듈 (데모)','info')">
          <span class="al-tag">연계층 · 전용망</span>
          <div class="arch-nodes">
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('HRD-Net API GW · 일1회 배치 + 실시간 (데모)','info')"><div class="an-title">HRD-Net API GW</div><div class="an-sub">일1회 배치 + 실시간</div></div>
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('고용보험DB 배치 · 월1회 배치 연계 (데모)','info')"><div class="an-title">고용보험DB 배치</div><div class="an-sub">월1회 배치 연계</div></div>
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('한국고용정보원 API · 필요시 API 호출 (데모)','info')"><div class="an-title">한국고용정보원 API</div><div class="an-sub">필요시 API 호출</div></div>
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('표준연계모듈 · Airflow EL 파이프라인 (데모)','info')"><div class="an-title">표준연계모듈</div><div class="an-sub">Airflow EL 파이프라인</div></div>
          </div>
        </div>

        <!-- 보안층 (전 구간) -->
        <div class="arch-layer net-security" style="cursor:pointer" onclick="event.stopPropagation();demoToast('보안층 · 전 구간 적용 · API GW/방화벽/IDS·IPS/모니터링 (데모)','ok')">
          <span class="al-tag">보안층 · 전 구간 적용</span>
          <div class="arch-nodes">
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('API Gateway · 인증 · 토큰 · 권한 (데모)','info')"><div class="an-title">API Gateway</div><div class="an-sub">인증 · 토큰 · 권한</div></div>
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('방화벽 · 망간 접근 통제 (데모)','info')"><div class="an-title">방화벽</div><div class="an-sub">망간 접근 통제</div></div>
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('IDS / IPS · 침입 탐지·차단 (데모)','info')"><div class="an-title">IDS / IPS</div><div class="an-sub">침입 탐지·차단</div></div>
            <div class="arch-node" style="cursor:pointer" onclick="event.stopPropagation();demoToast('모니터링 · Prometheus · ELK (데모)','info')"><div class="an-title">모니터링</div><div class="an-sub">Prometheus · ELK</div></div>
          </div>
        </div>
      </div>
      <div class="flex" style="margin-top:6px;gap:14px;flex-wrap:wrap">
        <span class="lg flex" style="cursor:pointer;gap:5px;font-size:11px;color:var(--muted)" onclick="demoToast('내부망 · WEB/AP·사용자층 (데모)','info')"><span style="width:12px;height:12px;border-radius:3px;background:#f7fbff;border:1px solid #bcd6f0;display:inline-block"></span> 내부망</span>
        <span class="lg flex" style="cursor:pointer;gap:5px;font-size:11px;color:var(--muted)" onclick="demoToast('폐쇄망 (AI) · AI서비스·데이터층 · 외부 인터넷 차단 (데모)','info')"><span style="width:12px;height:12px;border-radius:3px;background:var(--ai-bg);border:1px solid #d8c9f7;display:inline-block"></span> 폐쇄망 (AI)</span>
        <span class="lg flex" style="cursor:pointer;gap:5px;font-size:11px;color:var(--muted)" onclick="demoToast('전용망 (연계) · 연계층 · 방화벽 경유 (데모)','info')"><span style="width:12px;height:12px;border-radius:3px;background:var(--warn-bg);border:1px solid #f1e3b3;display:inline-block"></span> 전용망 (연계)</span>
        <span class="lg flex" style="cursor:pointer;gap:5px;font-size:11px;color:var(--muted)" onclick="demoToast('보안층 · 전 구간 적용 (데모)','info')"><span style="width:12px;height:12px;border-radius:3px;background:var(--ok-bg);border:1px solid #bfe6cf;display:inline-block"></span> 보안층</span>
      </div>
    </div>
  </div>

  <div class="grid cols-2">
    <!-- 보안 정책 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-shield"></span> 보안 정책</div>
      <div class="p-body">
        <div class="tag-list">
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('보안 정책 · TLS 1.3 · 전 구간 통신 암호화 (데모)','info')">TLS 1.3</span>
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('보안 정책 · IP 화이트리스트 · WEB/AP·AI 서비스 (데모)','info')">IP 화이트리스트</span>
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('보안 정책 · Rate Limiting · API Gateway (데모)','info')">Rate Limiting</span>
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('보안 정책 · 외부망 분리 · 폐쇄망 AI 서비스 (데모)','info')">외부망 분리</span>
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('보안 정책 · 토큰수 제한 · LLM 추론 (데모)','info')">토큰수 제한</span>
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('보안 정책 · 개인정보 마스킹 · 심사데이터 전처리 (데모)','info')">개인정보 마스킹</span>
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('보안 정책 · 프롬프트 인젝션 방어 · RAG 게이트웨이 (데모)','info')">프롬프트 인젝션 방어</span>
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('보안 정책 · 모델 파일 무결성 검증 · LLM/VLM 서빙 (데모)','info')">모델 파일 무결성 검증</span>
        </div>
        <table class="tbl" style="margin-top:14px">
          <caption>보안 정책 적용 현황</caption>
          <thead><tr><th>정책</th><th>적용 구간</th><th>상태</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('TLS 1.3 암호화 · 전 구간 통신 · 적용 (데모)','ok')"><td>TLS 1.3 암호화</td><td>전 구간 통신</td><td><span class="badge ok">적용</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('IP 화이트리스트 · WEB/AP · AI 서비스 · 적용 (데모)','ok')"><td>IP 화이트리스트</td><td>WEB/AP · AI 서비스</td><td><span class="badge ok">적용</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('Rate Limiting · API Gateway · 적용 (데모)','ok')"><td>Rate Limiting</td><td>API Gateway</td><td><span class="badge ok">적용</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('외부망 분리 (폐쇄망) · AI 서비스·데이터층 · 적용 (데모)','ok')"><td>외부망 분리 (폐쇄망)</td><td>AI 서비스·데이터층</td><td><span class="badge ok">적용</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('토큰수 제한 · LLM 추론 · 적용 (데모)','ok')"><td>토큰수 제한</td><td>LLM 추론</td><td><span class="badge ok">적용</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('개인정보 마스킹 · 심사데이터 전처리 · 적용 (데모)','ok')"><td>개인정보 마스킹</td><td>심사데이터 전처리</td><td><span class="badge ok">적용</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('프롬프트 인젝션 방어 · RAG 게이트웨이 · 적용 (데모)','ok')"><td>프롬프트 인젝션 방어</td><td>RAG 게이트웨이</td><td><span class="badge ok">적용</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('모델 파일 무결성 검증 · LLM/VLM 서빙 · 적용 (데모)','ok')"><td>모델 파일 무결성 검증</td><td>LLM/VLM 서빙</td><td><span class="badge ok">적용</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- 컨테이너/배포 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-gear"></span> 컨테이너 / 배포</div>
      <div class="p-body">
        <div class="steps">
          <div class="step done" style="cursor:pointer" onclick="event.stopPropagation();demoToast('컨테이너 배포 1단계 · Docker 이미지 빌드 · 완료 (데모)','ok')"><span class="n">1</span>Docker 이미지 빌드</div>
          <div class="step done" style="cursor:pointer" onclick="event.stopPropagation();demoToast('컨테이너 배포 2단계 · 오케스트레이션 · 완료 (데모)','ok')"><span class="n">2</span>오케스트레이션</div>
          <div class="step active" style="cursor:pointer" onclick="event.stopPropagation();demoToast('컨테이너 배포 3단계 · 오토스케일링 · 진행 중 (데모)','info')"><span class="n">3</span>오토스케일링</div>
          <div class="step active" style="cursor:pointer" onclick="event.stopPropagation();demoToast('컨테이너 배포 4단계 · 헬스체크/복구 · 진행 중 (데모)','info')"><span class="n">4</span>헬스체크/복구</div>
          <div class="step" style="cursor:pointer" onclick="event.stopPropagation();demoToast('컨테이너 배포 5단계 · 롤링/블루그린 · 대기 (데모)','info')"><span class="n">5</span>롤링/블루그린</div>
        </div>
        <table class="tbl" style="margin-top:14px">
          <caption>컨테이너/배포 정책 현황</caption>
          <thead><tr><th>항목</th><th>내용</th><th>상태</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('Docker 오케스트레이션 · Kubernetes 클러스터 · 운영 (데모)','ok')"><td>Docker 오케스트레이션</td><td>Kubernetes 클러스터</td><td><span class="badge ok">운영</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('오토스케일링 · HPA (CPU 70% 임계) · 운영 (데모)','ok')"><td>오토스케일링</td><td>HPA (CPU 70% 임계)</td><td><span class="badge ok">운영</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('헬스체크/자동복구 · Liveness/Readiness Probe · 운영 (데모)','ok')"><td>헬스체크/자동복구</td><td>Liveness/Readiness Probe</td><td><span class="badge ok">운영</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('롤링업데이트 · 무중단 배포 · 운영 (데모)','ok')"><td>롤링업데이트</td><td>무중단 배포</td><td><span class="badge ok">운영</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('블루그린 배포 · 프로덕션 전환 · 검증 중 (데모)','info')"><td>블루그린 배포</td><td>프로덕션 전환</td><td><span class="badge neutral">검증</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('이미지 서명 · Cosign 서명 검증 · 운영 (데모)','ok')"><td>이미지 서명</td><td>Cosign 서명 검증</td><td><span class="badge ok">운영</span></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 국가 클라우드 준수 -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-shield"></span> 국가 클라우드 컴퓨팅 준수</div>
    <div class="p-body">
      <div class="flex between" style="flex-wrap:wrap;gap:14px">
        <span class="cert-badge" style="cursor:pointer;padding:10px 16px" onclick="event.stopPropagation();demoToast('국가 클라우드 컴퓨팅 보안 가이드라인 v2.0 준수 · 대구센터 · DR 이중화 (데모)','ok')">
          <span class="cb-icon" aria-hidden="true">✓</span>
          <span class="cb-text"><span class="cb-title" style="font-size:13px">국가 클라우드 컴퓨팅 보안 가이드라인 준수</span><span class="cb-sub">대구센터 · 행안부 고시 준수</span></span>
        </span>
        <div class="tag-list">
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('국가 클라우드 · 대구센터 배포 (데모)','info')">대구센터</span>
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('DR 센터 이중화 · 재해 대비 (데모)','info')">DR 이중화</span>
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('백업 정책 · 30일 보관 (데모)','info')">30일 백업</span>
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('분기 복구 테스트 · 2026 Q2 완료 (데모)','info')">분기 복구테스트</span>
          <span class="kw" style="cursor:pointer" onclick="event.stopPropagation();demoToast('연 1회 DR 훈련 · 2026-09 예정 (데모)','info')">연 1회 DR 훈련</span>
        </div>
      </div>
      <div class="txt-muted xs" style="margin-top:10px">모든 인프라는 국가 클라우드 대구센터에 배포되며, DR 센터 이중화로 재해 대비합니다. (국가 클라우드 컴퓨팅 보안 가이드라인 v2.0 준수)</div>
    </div>
  </div>
</div>
