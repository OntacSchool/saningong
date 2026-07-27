<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>직업훈련 AI 심사평가시스템 - 로그인</title>
<link rel="stylesheet" href="css/common.css">
<style>
  .login-wrap{min-height:100vh;display:flex;align-items:center;justify-content:center;background:linear-gradient(135deg,#00376b 0%,#00a0af 60%,#0f8a5a 100%);padding:20px}
  .login-card{background:#fff;border-radius:12px;width:100%;max-width:420px;padding:40px 36px;box-shadow:0 20px 60px rgba(0,0,0,.25)}
  .login-card .brand{display:flex;align-items:center;gap:12px;margin-bottom:6px}
  .login-card h1{font-size:20px;margin:0;color:var(--gov-blue-dark)}
  .login-card .sub{color:var(--muted);font-size:13px;margin:4px 0 28px}
  .login-card .fld{flex-direction:column;align-items:stretch;gap:6px}
  .login-card .fld label{width:auto}
  .login-card .fld input{width:100%;min-width:0;padding:11px 12px}
  .login-card .btn.primary{width:100%;justify-content:center;padding:11px;margin-top:10px}
  .sso{margin-top:18px;text-align:center;font-size:12px;color:var(--muted)}
  .sso a{color:var(--accent);font-weight:600}
  .login-foot{margin-top:24px;text-align:center;font-size:11px;color:var(--muted);line-height:1.7}
  .auth-bypass{background:var(--warn-bg);border:1px solid #f1e3b3;color:#7a5800;border-radius:6px;padding:8px 12px;font-size:11px;line-height:1.5;margin:0 0 20px}
  .auth-bypass b{font-weight:700}
</style>
</head>
<body>
<a href="#loginForm" class="skip">로그인 폼 바로가기</a>
<main class="login-wrap">
  <div class="login-card">
    <header class="brand">
      <span class="pi-brand">
        <span class="pi-emblem" aria-hidden="true">인공</span>
        <span class="pi-wordmark">
          <span class="wm-org">한국산업인력공단</span>
          <span class="wm-sys">직업훈련 AI 심사평가시스템</span>
        </span>
      </span>
    </header>
    <p class="sub">사업주 직업훈련 심사업무 지원</p>

    <div class="auth-bypass" role="note">
      <b>인증 우회 안내</b> — 본 화면은 프로토타입으로 인증을 우회합니다. 아이디/비밀번호 무관하게 로그인됩니다.
    </div>

    <form id="loginForm" autocomplete="off">
      <div class="fld">
        <label for="uid">아이디</label>
        <input type="text" id="uid" name="uid" placeholder="공단 SSO 아이디" required>
      </div>
      <div class="fld">
        <label for="upw">비밀번호</label>
        <input type="password" id="upw" name="upw" placeholder="비밀번호" required>
      </div>
      <button type="submit" class="btn primary">로그인</button>
    </form>

    <div class="sso">
      <a href="#" onclick="alert('공단 SSO(통합인증) 연동 예정 — 샘플에서는 바로 로그인됩니다.');return false;">공단 SSO 통합인증으로 로그인</a>
    </div>

    <div class="login-foot">
      본 시스템은 인공지능에 기반하여 운용됩니다 (인공지능기본법 시행령 제23조)<br>
      © 한국산업인력공단 기업지원부 · 샘플 프로토타입
    </div>
  </div>
</main>

<script src="vendor/jquery-3.7.1.min.js"></script>
<script>
$(function(){
  $('#loginForm').on('submit', function(e){
    e.preventDefault();
    location.href = 'main.jsp';
  });
});
</script>
</body>
</html>
