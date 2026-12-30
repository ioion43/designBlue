<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${param.title}</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Gowun+Batang:wght@700&family=IBM+Plex+Sans+KR:wght@400;600&display=swap" rel="stylesheet">
<link href="/css/style.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg">
  <div class="container">
    <a class="navbar-brand brand" href="/">디자인 블루</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#menu" aria-label="메뉴 열기">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="menu">
      <ul class="navbar-nav me-auto">
        <li class="nav-item"><a class="nav-link" href="/start">시작하기</a></li>
        <li class="nav-item"><a class="nav-link" href="/trade">거래게시판</a></li>
        <li class="nav-item"><a class="nav-link" href="/tips">팁 공유 게시판</a></li>
      </ul>
	 <span id="guest-menu" class="align-items-center">
		<a class="nav-link me-3 py-2" href="/login">로그인</a>
		<a class="btn btn-blue me-3 btn-sm" href="/signup">회원가입</a>
	 </span>
	 <span id="user-menu" class="align-items-center">
  		<button class="nav-link me-3 py-2" onclick="handleLogout()">로그아웃</button>
		<a class="btn btn-blue me-3 btn-sm" href="/mypage">마이페이지</a>
	 </span>
    </div>
  </div>
</nav>
<script>
const jwt = localStorage.getItem('jwt');


if (jwt) {
	document.getElementById('user-menu').style.display = 'flex';
	document.getElementById('guest-menu').style.display = 'none';
} else {
    
	document.getElementById('guest-menu').style.display = 'flex';
	document.getElementById('user-menu').style.display = 'none';
}

  
async function handleLogout() {
  try {
      await fetch("/api/members/logout", {
        method: "POST",
		headers: {
		  "Authorization": "Bearer " + jwt,
		  "Content-Type": "application/json"
		}
      })

  } catch(error){
	console.error("로그아웃 요청 실패:", error);
	
  } finally {
    localStorage.removeItem('jwt');
	window.location.reload();
  }
}


</script>
