<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>직업훈련 AI 심사평가시스템</title>
<link rel="stylesheet" href="css/common.css">
</head>
<body>
<a href="#content" class="skip">본문 바로가기</a>

<header class="app-header">
  <button class="btn sm ghost menu-toggle" style="color:#fff;border-color:rgba(255,255,255,.3);background:rgba(255,255,255,.1)" aria-label="메뉴 열기" onclick="$('.sidebar').toggleClass('open')">☰ 메뉴</button>
  <h1>
    <span class="pi-brand">
      <span class="pi-emblem" aria-hidden="true">인공</span>
      <span class="pi-wordmark">
        <span class="wm-org">한국산업인력공단</span>
        <span class="wm-sys">직업훈련 AI 심사평가시스템</span>
      </span>
    </span>
  </h1>
  <div class="user">
    <span class="name">김심사 <span style="opacity:.7">심사1팀 / 심사담당자</span></span>
    <select id="roleSwitch" aria-label="역할 전환" style="background:rgba(255,255,255,.15);border:1px solid rgba(255,255,255,.35);color:#fff;border-radius:4px;padding:5px 8px;font-size:12px">
      <option value="reviewer" selected style="color:#222">심사담당자</option>
      <option value="admin" style="color:#222">관리자</option>
    </select>
    <span style="opacity:.75;font-size:11px">마지막 로그인 2026-07-25 14:32 / IP 10.20.3.4</span>
    <button class="btn-logout" onclick="location.href='index.jsp'">로그아웃</button>
  </div>
</header>

<!-- ===== 심사 진행 파이프라인 (11단계, 스티키) ===== -->
<nav class="review-pipeline" id="reviewPipeline" aria-label="심사 진행 단계">
  <button class="rp-step" data-stage="course-basic"><span class="rp-num">1</span>기본정보</button>
  <button class="rp-step" data-stage="course-classify"><span class="rp-num">2</span>구분</button>
  <button class="rp-step" data-stage="trainee"><span class="rp-num">3</span>대상</button>
  <button class="rp-step" data-stage="ncs"><span class="rp-num">4</span>NCS</button>
  <button class="rp-step" data-stage="job-relevance"><span class="rp-num">5</span>직무</button>
  <button class="rp-step" data-stage="infra"><span class="rp-num">6</span>인프라</button>
  <button class="rp-step" data-stage="capacity"><span class="rp-num">7</span>정원</button>
  <button class="rp-step" data-stage="doc-analysis"><span class="rp-num">8</span>문서</button>
  <button class="rp-step" data-stage="report"><span class="rp-num">9</span>실시신고</button>
  <button class="rp-step" data-stage="completion"><span class="rp-num">10</span>수료</button>
  <button class="rp-step" data-stage="attendance"><span class="rp-num">11</span>출결</button>
</nav>

<div class="app-wrap">
  <!-- ===================== SIDEBAR ===================== -->
  <nav class="sidebar" id="sidebar" aria-label="주 메뉴">
    <div class="menu-title">심사 업무</div>
    <ul>
      <li><a href="#" data-page="dashboard" data-key="dashboard"><span class="icon icon-check" aria-hidden="true"></span> 심사 현황(대시보드)</a></li>
      <li><a href="#" data-page="course-basic" data-key="course-basic"><span class="icon icon-doc" aria-hidden="true"></span> 과정심사 기본정보</a></li>
      <li><a href="#" data-page="course-classify" data-key="course-classify"><span class="icon icon-doc" aria-hidden="true"></span> 과정 구분 분류</a></li>
      <li><a href="#" data-page="trainee" data-key="trainee"><span class="icon icon-doc" aria-hidden="true"></span> 훈련대상 적정성</a></li>
      <li><a href="#" data-page="ncs" data-key="ncs"><span class="icon icon-doc" aria-hidden="true"></span> NCS 직종 분류</a></li>
      <li><a href="#" data-page="job-relevance" data-key="job-relevance"><span class="icon icon-doc" aria-hidden="true"></span> 해당 직무 관련성</a></li>
      <li><a href="#" data-page="infra" data-key="infra"><span class="icon icon-doc" aria-hidden="true"></span> 인프라 적정성</a></li>
      <li><a href="#" data-page="capacity" data-key="capacity"><span class="icon icon-doc" aria-hidden="true"></span> 훈련시간·정원 요건</a></li>
      <li><a href="#" data-page="doc-analysis" data-key="doc-analysis"><span class="icon icon-doc" aria-hidden="true"></span> 문서 분석·품질 판별</a></li>
      <li><a href="#" data-page="report" data-key="report"><span class="icon icon-doc" aria-hidden="true"></span> 훈련 실시신고 통합</a></li>
      <li><a href="#" data-page="completion" data-key="completion"><span class="icon icon-doc" aria-hidden="true"></span> 수료보고·비용지급</a></li>
      <li><a href="#" data-page="attendance" data-key="attendance"><span class="icon icon-doc" aria-hidden="true"></span> 출결 관리</a></li>
    </ul>
    <div class="menu-title">AI 서비스</div>
    <ul>
      <li><a href="#" data-page="chatbot" data-key="chatbot"><span class="icon icon-chat" aria-hidden="true"></span> AI 챗봇(RAG)</a></li>
      <li><a href="#" data-page="ontology" data-key="ontology"><span class="icon icon-graph" aria-hidden="true"></span> 온톨로지-LLM 지식추론</a></li>
      <li><a href="#" data-page="admin-genai" data-key="admin-genai"><span class="icon icon-robot" aria-hidden="true"></span> 생성형AI Playground</a></li>
      <li><a href="#" data-page="admin-preprocess" data-key="admin-preprocess"><span class="icon icon-gear" aria-hidden="true"></span> 전처리 파이프라인</a></li>
    </ul>
    <div class="menu-title">데이터·품질</div>
    <ul>
      <li><a href="#" data-page="admin-data-link" data-key="admin-data-link"><span class="icon icon-link" aria-hidden="true"></span> 데이터 연계 현황</a></li>
      <li><a href="#" data-page="admin-rag" data-key="admin-rag"><span class="icon icon-graph" aria-hidden="true"></span> RAG 지식베이스</a></li>
      <li><a href="#" data-page="admin-vlm" data-key="admin-vlm"><span class="icon icon-robot" aria-hidden="true"></span> VLM 관리</a></li>
      <li><a href="#" data-page="quality" data-key="quality"><span class="icon icon-check" aria-hidden="true"></span> AI 품질관리</a></li>
      <li><a href="#" data-page="admin-sla" data-key="admin-sla"><span class="icon icon-shield" aria-hidden="true"></span> SLA/성능</a></li>
    </ul>
    <div class="menu-title" data-role-group="admin">관리자</div>
    <ul data-role="admin">
      <li><a href="#" data-page="admin-model" data-key="admin-model"><span class="icon icon-gear" aria-hidden="true"></span> AI 모델 관리</a></li>
      <li><a href="#" data-page="admin-api" data-key="admin-api"><span class="icon icon-link" aria-hidden="true"></span> AI API 관리</a></li>
      <li><a href="#" data-page="admin-log" data-key="admin-log"><span class="icon icon-log" aria-hidden="true"></span> 접속·활동 로그</a></li>
      <li><a href="#" data-page="pm-dashboard" data-key="pm-dashboard"><span class="icon icon-shield" aria-hidden="true"></span> PM/위험 관리</a></li>
      <li><a href="#" data-page="architecture" data-key="architecture"><span class="icon icon-shield" aria-hidden="true"></span> 아키텍처</a></li>
    </ul>
  </nav>

  <!-- ===================== CONTENT ===================== -->
  <main class="content" id="content">
    <div id="pageHost">로딩 중…</div>
  </main>
</div>

<script src="vendor/jquery-3.7.1.min.js"></script>
<script src="js/common.js"></script>
<script>
// 심사 단계 매핑 (페이지 → 파이프라인 단계)
var PIPELINE_STAGE = {
  'course-basic':'course-basic','course-classify':'course-classify','trainee':'trainee',
  'ncs':'ncs','job-relevance':'job-relevance','infra':'infra','capacity':'capacity',
  'doc-analysis':'doc-analysis','report':'report','completion':'completion','attendance':'attendance'
};

// RBAC: 프로토타입은 기본 노출, role=admin 일 때만 관리자 메뉴 강조(구조 준비)
var role = 'reviewer';
function applyRole(r){
  role = r;
  // 프로토타입에서는 관리자 메뉴를 항상 보이되(데모 편의), 구조는 data-role 로 보존
  if(r === 'admin'){
    $('.sidebar [data-role="admin"]').addClass('role-active');
  } else {
    $('.sidebar [data-role="admin"]').removeClass('role-active');
  }
}

// SPA-like 페이지 로드 (jQuery $.load)
function loadPage(name){
  $('#pageHost').load('pages/' + name + '.jsp #page-content > *', function(resp, status){
    if(status === 'error'){
      $('#pageHost').html('<div class="panel"><div class="p-body">해당 페이지를 불러올 수 없습니다: pages/'+name+'.jsp</div></div>');
    }
    $(document).trigger('pageLoaded', name);
  });
  $('.sidebar a').removeClass('active').removeAttr('aria-current');
  var $active = $('.sidebar a[data-page="'+name+'"]');
  $active.addClass('active').attr('aria-current','page');
  // 문서 제목 갱신
  var label = $active.text().trim();
  document.title = label ? (label + ' | 직업훈련 AI 심사평가시스템') : '직업훈련 AI 심사평가시스템';
  // 파이프라인 활성 단계 하이라이트
  var stage = PIPELINE_STAGE[name];
  if(stage && typeof bindReviewPipeline === 'function'){
    bindReviewPipeline(stage);
  }
  // 모바일에서 메뉴 닫기
  $('.sidebar').removeClass('open');
}

$(function(){
  $('.sidebar a[data-page]').on('click', function(e){
    e.preventDefault();
    loadPage($(this).data('page'));
  });
  // 파이프라인 단계 클릭 → 해당 페이지 로드
  $('#reviewPipeline .rp-step').on('click', function(){
    var stage = $(this).data('stage');
    loadPage(stage);
  });
  // 역할 전환
  $('#roleSwitch').on('change', function(){
    applyRole($(this).val());
  });
  applyRole('reviewer');
  // 진입 시 대시보드
  loadPage('dashboard');
});
</script>
</body>
</html>
