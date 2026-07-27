<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-001 사용자 활동 로그 : 접속이력 + 개인정보조회 로그 + AI 호출 로그
     [Track D] AI 감사로그 섹션 · MAC/단말식별 · 마지막 로그인 · 노출수준 · 보관기간 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>시스템 관리</span><span>사용자 활동 로그</span></div>

  <div class="page-head">
    <div>
      <h2>사용자 활동 로그 (접속·개인정보조회·AI 호출)</h2>
      <div class="desc">SFR-001 · 접속이력 · 개인정보 조회 로그(3년 이상) · AI 호출 감사로그(1년) 별도 관리</div>
    </div>
    <div class="actions">
      <button class="btn sm">로그 내보내기</button>
      <button class="btn primary sm">검색</button>
    </div>
  </div>

  <!-- 마지막 로그인 정보 요약 -->
  <div class="ai-notice" style="background:var(--gov-blue-light);border-color:#c3d6ea;color:var(--gov-blue-dark)">
    <span class="icon icon-log" aria-hidden="true"></span>
    <b>현재 사용자 마지막 로그인</b> 2026-07-25 14:32 · IP 10.20.3.4 · MAC 00:1A:2B:3C:4D:5E · 클라이언트 Windows/Chrome
  </div>

  <!-- 보관기간 배지 -->
  <div class="flex" style="gap:8px;margin-bottom:14px;flex-wrap:wrap">
    <span class="cert-badge"><span class="cb-icon" style="background:var(--gov-blue)"><span class="icon icon-log" aria-hidden="true"></span></span><span class="cb-text"><span class="cb-title" style="color:var(--gov-blue-dark)">접속 로그</span><span class="cb-sub">보관기간 3년</span></span></span>
    <span class="cert-badge"><span class="cb-icon" style="background:var(--warn)"><span class="icon icon-warn" aria-hidden="true"></span></span><span class="cb-text"><span class="cb-title" style="color:#7a5800">개인정보조회 로그</span><span class="cb-sub">보관기간 3년 이상</span></span></span>
    <span class="cert-badge"><span class="cb-icon"><span class="icon icon-robot" aria-hidden="true"></span></span><span class="cb-text"><span class="cb-title">AI 호출 로그</span><span class="cb-sub">보관기간 1년</span></span></span>
  </div>

  <!-- 통계 -->
  <div class="grid cols-4">
    <div class="stat"><div class="label">일일 접속수</div><div class="value">1,284</div><div class="sub">2026-07-25 기준</div></div>
    <div class="stat warn"><div class="label">개인정보 조회 건수</div><div class="value">47</div><div class="sub">금일 · 사유입력 필수</div></div>
    <div class="stat bad"><div class="label">실패 로그인 수</div><div class="value">12</div><div class="sub">금일 · 5회 초과 계정 1건</div></div>
    <div class="stat"><div class="label">AI 호출 건수</div><div class="value">8,427</div><div class="sub">금일 · 평균응답 842ms</div></div>
  </div>

  <div class="tabs">
    <a class="active" data-tab="access">접속 로그</a>
    <a data-tab="privacy">개인정보조회 로그</a>
    <a data-tab="aicall">AI 호출 로그</a>
  </div>

  <!-- 검색바 -->
  <div class="panel">
    <div class="p-head">로그 검색</div>
    <div class="p-body">
      <div class="search-bar">
        <div class="fld" style="margin:0"><label for="logUser">사용자</label><input type="text" id="logUser" placeholder="ID/이름" /></div>
        <div class="fld" style="margin:0"><label for="logFrom">기간</label><input type="date" id="logFrom" value="2026-07-01" /> ~ <input type="date" id="logTo" value="2026-07-25" /></div>
        <div class="fld" style="margin:0"><label for="logType">활동유형</label>
          <select id="logType">
            <option>전체</option><option>로그인</option><option>화면조회</option><option>데이터조회</option><option>개인정보조회</option><option>AI호출</option><option>로그아웃</option>
          </select>
        </div>
        <button class="btn primary sm">검색</button>
        <button class="btn sm">초기화</button>
      </div>
    </div>
  </div>

  <!-- 접속 로그 -->
  <div class="panel" data-panel="access">
    <div class="p-head">접속 로그 (3년 보관 · 관리자 접속 시 IP+MAC 기록)</div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>접속 이력 — 일시, 사용자, IP, MAC/단말식별, 메뉴, 활동유형, 상태</caption>
        <thead><tr><th scope="col">일시</th><th scope="col">사용자</th><th scope="col">IP</th><th scope="col">MAC / 단말식별</th><th scope="col">메뉴</th><th scope="col">활동유형</th><th scope="col">상태</th></tr></thead>
        <tbody>
          <tr><td class="nowrap">2026-07-25 14:32:11</td><td>kim.inspector</td><td class="num">10.20.3.4</td><td class="nowrap">00:1A:2B:3C:4D:5E</td><td>과정 구분 분류</td><td>화면조회</td><td><span class="badge ok">정상</span></td></tr>
          <tr><td class="nowrap">2026-07-25 14:18:55</td><td>lee.admin</td><td class="num">10.20.3.1</td><td class="nowrap">00:1A:2B:3C:4D:9F <span class="badge warn">관리자</span></td><td>AI 모델 관리</td><td>데이터조회</td><td><span class="badge ok">정상</span></td></tr>
          <tr><td class="nowrap">2026-07-25 14:05:02</td><td>park.ta</td><td class="num">10.20.3.7</td><td class="nowrap">00:1A:2B:3C:4D:7A</td><td>로그인</td><td>로그인</td><td><span class="badge ok">성공</span></td></tr>
          <tr class="hl-bad"><td class="nowrap">2026-07-25 13:58:30</td><td>unknown</td><td class="num">203.0.113.55</td><td class="nowrap">— (외부) <span class="badge bad">의심</span></td><td>로그인</td><td>로그인</td><td><span class="badge bad">실패</span></td></tr>
          <tr><td class="nowrap">2026-07-25 13:41:22</td><td>choi.inspector</td><td class="num">10.20.3.12</td><td class="nowrap">00:1A:2B:3C:4D:3B</td><td>수료보고 심사</td><td>화면조회</td><td><span class="badge ok">정상</span></td></tr>
          <tr><td class="nowrap">2026-07-25 13:22:09</td><td>jung.ta</td><td class="num">10.20.3.9</td><td class="nowrap">00:1A:2B:3C:4D:8C</td><td>정원 요건 적정성</td><td>데이터조회</td><td><span class="badge ok">정상</span></td></tr>
          <tr><td class="nowrap">2026-07-25 12:50:44</td><td>kim.inspector</td><td class="num">10.20.3.4</td><td class="nowrap">00:1A:2B:3C:4D:5E</td><td>AI 챗봇</td><td>화면조회</td><td><span class="badge ok">정상</span></td></tr>
          <tr><td class="nowrap">2026-07-25 11:15:33</td><td>han.admin</td><td class="num">10.20.3.2</td><td class="nowrap">00:1A:2B:3C:4D:2D <span class="badge warn">관리자</span></td><td>사용자 활동 로그</td><td>데이터조회</td><td><span class="badge ok">정상</span></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- 개인정보 조회 로그 -->
  <div class="panel" data-panel="privacy" style="display:none">
    <div class="p-head">
      개인정보 조회 로그 (3년 이상 보관 · 사유입력 필수)
      <span class="badge warn" style="margin-left:auto">별도 관리</span>
    </div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>개인정보 조회 이력 — 일시, 조회자, 조회대상, 조회항목, 노출수준, 사유, IP</caption>
        <thead><tr><th scope="col">일시</th><th scope="col">조회자</th><th scope="col">조회대상</th><th scope="col">조회항목</th><th scope="col">노출수준</th><th scope="col">사유 (필수)</th><th scope="col">IP</th></tr></thead>
        <tbody>
          <tr class="hl-warn"><td class="nowrap">2026-07-25 14:20:18</td><td>kim.inspector</td><td>홍길동 (훈련생)</td><td>주민번호, 연락처</td><td><span class="badge bad">전체 노출</span></td><td>수료보고 심사를 위한 본인확인</td><td class="num">10.20.3.4</td></tr>
          <tr><td class="nowrap">2026-07-25 13:45:02</td><td>lee.admin</td><td>(주)테크엔 담당자</td><td>사업자번호, 대표자</td><td><span class="badge ok">마스킹</span></td><td>훈련기관 등록정보 정정 확인</td><td class="num">10.20.3.1</td></tr>
          <tr class="hl-warn"><td class="nowrap">2026-07-25 11:30:55</td><td>choi.inspector</td><td>김영희 (훈련생)</td><td>주민번호</td><td><span class="badge bad">전체 노출</span></td><td>출석부 서명 대조용 본인확인</td><td class="num">10.20.3.12</td></tr>
          <tr><td class="nowrap">2026-07-25 10:08:41</td><td>park.ta</td><td>이철수 (훈련생)</td><td>연락처, 주소</td><td><span class="badge ok">마스킹</span></td><td>수료증 반송 주소 확인</td><td class="num">10.20.3.7</td></tr>
          <tr class="hl-warn"><td class="nowrap">2026-07-25 09:22:17</td><td>jung.ta</td><td>박민수 (훈련생)</td><td>주민번호, 연락처</td><td><span class="badge bad">전체 노출</span></td><td>미수료자 이의제기 처리</td><td class="num">10.20.3.9</td></tr>
        </tbody>
      </table>
      <div style="padding:10px 12px;background:var(--warn-bg);font-size:12px;color:#7a5800;border-top:1px solid #f1e3b3">
        <span class="icon icon-warn" aria-hidden="true"></span> 개인정보 조회 시 사유 입력은 필수이며, 사유 없는 조회는 시스템에서 차단됩니다. <b>전체 노출</b> 조회는 하이라이트 표시되어 정기 감사 대상입니다. 모든 조회 이력은 3년 이상 보관됩니다.
      </div>
    </div>
  </div>

  <!-- AI 호출 로그 (감사로그) -->
  <div class="panel" data-panel="aicall" style="display:none">
    <div class="p-head">
      AI 호출 로그 (감사로그 · 1년 보관)
      <span class="ai-tag" style="margin-left:auto">AI 생성</span>
    </div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>AI API 호출 감사로그 — 일시, 사용자, 모델ID, 입력해시, 응답해시, 토큰(입력/출력), 응답시간, 신뢰도</caption>
        <thead><tr><th scope="col">일시</th><th scope="col">사용자</th><th scope="col">모델ID</th><th scope="col">입력해시</th><th scope="col">응답해시</th><th scope="col">토큰(입/출)</th><th scope="col">응답시간</th><th scope="col">신뢰도</th></tr></thead>
        <tbody>
          <tr><td class="nowrap">2026-07-25 14:32:44</td><td>kim.inspector</td><td class="nowrap">HRD-LLM-70B v1.2</td><td class="nowrap"><code>sha256:a1f9…3c21</code></td><td class="nowrap"><code>sha256:7d2b…e884</code></td><td class="num">512 / 1,284</td><td class="num">842ms</td><td class="num ok">0.92</td></tr>
          <tr><td class="nowrap">2026-07-25 14:30:11</td><td>park.ta</td><td class="nowrap">HRD-VLM-13B v0.9</td><td class="nowrap"><code>sha256:5c3e…9b17</code></td><td class="nowrap"><code>sha256:2a8f…1c03</code></td><td class="num">2,048 / 384</td><td class="num">1,204ms</td><td class="num ok">0.88</td></tr>
          <tr><td class="nowrap">2026-07-25 14:18:55</td><td>lee.admin</td><td class="nowrap">HRD-LLM-70B v1.3-rc</td><td class="nowrap"><code>sha256:b9d4…7e02</code></td><td class="nowrap"><code>sha256:f1a0…44cd</code></td><td class="num">768 / 2,048</td><td class="num">1,340ms</td><td class="num warn">0.79</td></tr>
          <tr><td class="nowrap">2026-07-25 13:58:30</td><td>jung.ta</td><td class="nowrap">HRD-Embed-1B v2.0</td><td class="nowrap"><code>sha256:e7c2…0a55</code></td><td class="nowrap"><code>sha256:33b8…9f12</code></td><td class="num">3,200 / —</td><td class="num">96ms</td><td class="txt-muted">—</td></tr>
          <tr><td class="nowrap">2026-07-25 13:41:22</td><td>choi.inspector</td><td class="nowrap">HRD-LLM-70B v1.2</td><td class="nowrap"><code>sha256:9a1f…2d8e</code></td><td class="nowrap"><code>sha256:6c4b…7a91</code></td><td class="num">1,024 / 1,792</td><td class="num">918ms</td><td class="num ok">0.91</td></tr>
          <tr><td class="nowrap">2026-07-25 12:50:44</td><td>kim.inspector</td><td class="nowrap">HRD-LLM-70B v1.2</td><td class="nowrap"><code>sha256:4f8d…1b23</code></td><td class="nowrap"><code>sha256:0e7a…5c44</code></td><td class="num">640 / 1,024</td><td class="num">786ms</td><td class="num ok">0.93</td></tr>
        </tbody>
      </table>
      <div style="padding:10px 12px;background:var(--ai-bg);font-size:12px;color:var(--ai);border-top:1px solid #cdb8f5">
        <span class="icon icon-shield" aria-hidden="true"></span> 민감정보는 해시만 기록(평문 미저장)합니다. 입력·응답 본문은 SHA-256으로 해시화되어 보관되며, 원문 복구가 불가능합니다. (AI 기본법 시행령 제23조)
      </div>
    </div>
  </div>
</div>
