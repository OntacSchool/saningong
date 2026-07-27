<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SLA/성능 대시보드 (P2-2): 가용성·RTO·RPO·동시처리·응답시간 분포·백업복구·알람 --%>
<div id="page-content" data-ai-page="true">
  <nav class="breadcrumb" aria-label="경로"><ol><li>홈</li><li>데이터·품질</li><li aria-current="page">SLA/성능 관리</li></ol></nav>

  <div class="page-head">
    <div>
      <h2>SLA / 성능 관리 대시보드</h2>
      <div class="desc">서비스 가용성 · RTO/RPO · 처리량 · 응답시간 분포 · 백업/복구 · 성능 임계치 알람</div>
    </div>
    <div class="actions">
      <span class="cert-badge" style="cursor:pointer" onclick="event.stopPropagation();demoToast('SLA 준수 인증 · 가용성 99.5%+ · RTO 30분 · RPO 1시간 (데모)','ok')">
        <span class="cb-icon" aria-hidden="true">✓</span>
        <span class="cb-text"><span class="cb-title">SLA 준수 인증</span><span class="cb-sub">가용성 99.5%+ · RTO 30분 · RPO 1시간</span></span>
      </span>
      <button class="btn" onclick="event.stopPropagation();demoToast('SLA 보고서 PDF 생성 중… (가용성·RTO·RPO·처리량·알람 포함, 데모)','info')">📋 SLA 보고서</button>
    </div>
  </div>

  <div class="model-meta" style="margin-bottom:16px">
    <span class="mm-item" style="cursor:pointer" onclick="event.stopPropagation();demoToast('모니터링 도구: Prometheus · 메트릭 수집·시계열 저장 (데모)','info')"><span class="mm-label">모니터링</span><span class="mm-value">Prometheus</span></span>
    <span class="mm-item" style="cursor:pointer" onclick="event.stopPropagation();demoToast('알림 도구: AlertManager · 임계 초과 시 알림 발송 (데모)','info')"><span class="mm-label">알림</span><span class="mm-value">AlertManager</span></span>
    <span class="mm-item" style="cursor:pointer" onclick="event.stopPropagation();demoToast('로그 수집: ELK Stack (Elasticsearch·Logstash·Kibana) (데모)','info')"><span class="mm-label">로그</span><span class="mm-value">ELK Stack</span></span>
    <span class="mm-item" style="cursor:pointer" onclick="event.stopPropagation();demoToast('측정 구간: 2026-07-01 ~ 07-25 · 25일간 데이터 기준 (데모)','info')"><span class="mm-label">측정구간</span><span class="mm-value">2026-07-01 ~ 07-25</span></span>
  </div>

  <!-- SLA 준수 현황 (4 big stat with gauges) -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-shield"></span> SLA 준수 현황 · <span class="ai-tag">인프라 모니터링</span></div>
    <div class="p-body">
      <div class="grid cols-4">
        <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('가용성 99.7% · 목표 99.5% 초과 준수 · 월 다운타임 1.2h (데모)','ok')">
          <div class="label">가용성</div><div class="value">99.7%</div><div class="sub">목표 99.5% · 준수</div>
          <div class="gauge" style="margin-top:8px"><div class="bar"><i style="width:99.7%"></i></div><div class="score"><span>목표 99.5%</span><b>99.7%</b></div></div>
        </div>
        <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('월 다운타임 1.2h · 한도 3.6h 이내 준수 (데모)','ok')">
          <div class="label">월 다운타임</div><div class="value">1.2h</div><div class="sub">한도 3.6h · 준수</div>
          <div class="gauge" style="margin-top:8px"><div class="bar"><i style="width:33%"></i></div><div class="score"><span>한도 3.6h</span><b>1.2h</b></div></div>
        </div>
        <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('RTO 18분 · 목표 30분 이내 준수 · 최근 장애 복구 시간 (데모)','ok')">
          <div class="label">RTO (최근 장애)</div><div class="value">18분</div><div class="sub">목표 30분 · 준수</div>
          <div class="gauge" style="margin-top:8px"><div class="bar"><i style="width:60%"></i></div><div class="score"><span>목표 30분</span><b>18분</b></div></div>
        </div>
        <div class="stat ok" style="cursor:pointer" onclick="event.stopPropagation();demoToast('RPO 45분 · 목표 1시간 이내 준수 · 데이터 손실 허용 범위 (데모)','ok')">
          <div class="label">RPO</div><div class="value">45분</div><div class="sub">목표 1시간 · 준수</div>
          <div class="gauge" style="margin-top:8px"><div class="bar"><i style="width:75%"></i></div><div class="score"><span>목표 60분</span><b>45분</b></div></div>
        </div>
      </div>
    </div>
  </div>

  <div class="grid cols-2">
    <!-- 처리량 지표 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-graph"></span> 처리량 지표 · <span class="ai-tag">처리량</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>동시 세션·일일 처리·피크 시간당 처리량 (히트맵 셀)</caption>
          <thead><tr><th>지표</th><th>현재</th><th>목표</th><th>달성률</th><th>상태</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('동시 세션 · 현재 42건 / 목표 50건 · 달성률 84% — 주의 (데모)','warn')">
              <td>동시 세션</td><td class="num">42건</td><td class="num">50건</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:84%"></i></div><div class="hc-score warn">84%</div></div></td>
              <td><span class="badge warn">주의</span></td>
            </tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('일일 처리 건수 · 현재 9,847건 / 목표 10,000건 · 달성률 98% — 준수 (데모)','ok')">
              <td>일일 처리 건수</td><td class="num">9,847건</td><td class="num">10,000건</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:98%"></i></div><div class="hc-score ok">98%</div></div></td>
              <td><span class="badge ok">준수</span></td>
            </tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('피크 시간당 처리 · 현재 872건 / 목표 1,000건 · 달성률 87% — 준수 (데모)','ok')">
              <td>피크 시간당 처리</td><td class="num">872건</td><td class="num">1,000건</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:87%"></i></div><div class="hc-score ok">87%</div></div></td>
              <td><span class="badge ok">준수</span></td>
            </tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('평균 추론 QPS · 현재 11.4 / 목표 14.0 · 달성률 81% — 주의 (데모)','warn')">
              <td>평균 추론 QPS</td><td class="num">11.4</td><td class="num">14.0</td>
              <td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:81%"></i></div><div class="hc-score warn">81%</div></div></td>
              <td><span class="badge warn">주의</span></td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- 응답시간 분포 -->
    <div class="panel">
      <div class="p-head"><span class="icon icon-graph"></span> 응답시간 분포 (백분위)</div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>API 응답시간 백분위 분포 및 임계 초과 비율</caption>
          <thead><tr><th>구분</th><th>값</th><th>임계</th><th>상태</th></tr></thead>
          <tbody>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('평균 응답시간 842ms · 임계 1,000ms · 준수 (데모)','ok')"><td>평균</td><td class="num">842ms</td><td class="num">1,000ms</td><td><span class="badge ok">준수</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('p50 중앙값 720ms · 임계 800ms · 준수 (데모)','ok')"><td>p50 (중앙값)</td><td class="num">720ms</td><td class="num">800ms</td><td><span class="badge ok">준수</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('p95 응답시간 1.9s · 임계 2.5s · 준수 (데모)','ok')"><td>p95</td><td class="num">1.9s</td><td class="num">2.5s</td><td><span class="badge ok">준수</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('p99 응답시간 3.4s · 임계 3.0s · 초과 — 오토스케일링 검토 중 (데모)','warn')"><td>p99</td><td class="num warn">3.4s</td><td class="num">3.0s</td><td><span class="badge warn">초과</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('3초 초과 비율 1.8% · 임계 2.0% · 주의 (데모)','warn')"><td>3초 초과 비율</td><td class="num warn">1.8%</td><td class="num">2.0%</td><td><span class="badge warn">주의</span></td></tr>
            <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('10초 초과 비율 0.02% · 임계 0.1% · 준수 (데모)','ok')"><td>10초 초과 비율</td><td class="num ok">0.02%</td><td class="num">0.1%</td><td><span class="badge ok">준수</span></td></tr>
          </tbody>
        </table>
        <div class="txt-muted xs" style="padding:8px 12px">p99·3초 초과 비율 모니터링 강화 — 오토스케일링 임계 조정 검토 중</div>
      </div>
    </div>
  </div>

  <!-- 백업/복구 상태 -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-shield"></span> 백업 / 복구 상태</div>
    <div class="p-body">
      <table class="tbl">
        <caption>백업 정책·보관·복구 테스트 현황</caption>
        <thead><tr><th>항목</th><th>내용</th><th>상태</th></tr></thead>
        <tbody>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('전체 백업 · 주 1회 · 일요일 02:00 · 정상 (데모)','ok')"><td>전체 백업</td><td>주 1회 · 일요일 02:00</td><td><span class="badge ok">정상</span></td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('증분 백업 · 일 1회 · 매일 03:00 · 정상 (데모)','ok')"><td>증분 백업</td><td>일 1회 · 매일 03:00</td><td><span class="badge ok">정상</span></td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('트랜잭션 로그 · 1시간 단위 백업 · 정상 (데모)','ok')"><td>트랜잭션 로그</td><td>1시간 단위 백업</td><td><span class="badge ok">정상</span></td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('보관 기간 30일 · 정책 준수 (데모)','ok')"><td>보관 기간</td><td>30일 (정책 준수)</td><td><span class="badge ok">준수</span></td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('저장 위치 · 로컬 + 원격(DR) 이중화 · 정상 (데모)','ok')"><td>저장 위치</td><td>로컬 + 원격(DR) 이중화</td><td><span class="badge ok">정상</span></td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('암호화 AES-256 · 저장/전송 구간 적용 (데모)','ok')"><td>암호화</td><td>AES-256 (저장/전송)</td><td><span class="badge ok">적용</span></td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('분기 복구 테스트 · 2026 Q2 완료 (2026-06-12) · 완료 (데모)','ok')"><td>분기 복구 테스트</td><td>2026 Q2 완료 (2026-06-12)</td><td><span class="badge ok">완료</span></td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('연 1회 DR 테스트 · 2026-09 예정 · 미실시 (데모)','info')"><td>연 1회 DR 테스트</td><td>예정: 2026-09</td><td><span class="badge neutral">예정</span></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- 성능 임계치 알람 -->
  <div class="panel">
    <div class="p-head"><span class="icon icon-warn"></span> 성능 임계치 알람 (최근 7일) · <span class="ai-tag">AlertManager</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>최근 성능 임계치 초과 알람 이력</caption>
        <thead><tr><th>발생 시각</th><th>지표</th><th>임계값</th><th>초과값</th><th>조치 상태</th></tr></thead>
        <tbody>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('2026-07-24 14:32 알람 · p99 응답시간 임계 3.0s 초과 3.4s · 오토스케일 아웃으로 해결 (데모)','warn')"><td>2026-07-24 14:32</td><td>p99 응답시간</td><td class="num">3.0s</td><td class="num warn">3.4s</td><td><span class="badge ok">해결</span> 오토스케일 아웃</td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('2026-07-23 10:18 알람 · 동시 세션 임계 50 초과 52 · 세션 릴리스로 해결 (데모)','warn')"><td>2026-07-23 10:18</td><td>동시 세션</td><td class="num">50</td><td class="num warn">52</td><td><span class="badge ok">해결</span> 세션 릴리스</td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('2026-07-22 09:05 알람 · CPU 사용률 임계 85% 초과 88% · 컨테이너 확장으로 해결 (데모)','warn')"><td>2026-07-22 09:05</td><td>CPU 사용률</td><td class="num">85%</td><td class="num warn">88%</td><td><span class="badge ok">해결</span> 컨테이너 확장</td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('2026-07-21 16:47 알람 · 메모리 사용률 임계 85% 초과 86% · GC 튜닝으로 해결 (데모)','warn')"><td>2026-07-21 16:47</td><td>메모리 사용률</td><td class="num">85%</td><td class="num">86%</td><td><span class="badge ok">해결</span> GC 튜닝</td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('2026-07-20 11:22 알람 · 3초 초과 비율 임계 2.0% 초과 2.3% · 진행 중 · 모델 부하 분산 검토 (데모)','warn')"><td>2026-07-20 11:22</td><td>3초 초과 비율</td><td class="num">2.0%</td><td class="num warn">2.3%</td><td><span class="badge warn">진행</span> 모델 부하 분산 검토</td></tr>
          <tr style="cursor:pointer" onclick="event.stopPropagation();demoToast('2026-07-19 08:40 알람 · 디스크 I/O 지연 임계 20ms 초과 23ms · 캐시 적용으로 해결 (데모)','warn')"><td>2026-07-19 08:40</td><td>디스크 I/O 지연</td><td class="num">20ms</td><td class="num">23ms</td><td><span class="badge ok">해결</span> 캐시 적용</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>
