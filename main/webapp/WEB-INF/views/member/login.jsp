<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="로그인 · 디자인 블루" />
</jsp:include>

<header class="page-head"><div class="container">
	<h2>로그인</h2>
	<p class="m-0">디자인 블루에 오신 것을 환영합니다</p>
</div>
</header>
<main class="container py-5">
<form id="loginForm" class="mx-auto" style="max-width:420px" method="post">
	<label class="form-label w-100 mb-3">이메일
		<input name="memberEmail" type="email" class="form-control mt-1" id="memberEmail" required>
	</label>
	<label class="form-label w-100 mb-3">비밀번호
		<input name="memberPwd" type="password" class="form-control mt-1" id="memberPwd" required>
	</label>
	<button type="submit" class="btn btn-blue w-100">로그인</button>
</form>
</main>

<script>
	const loginForm = document.querySelector('#loginForm');

	loginForm.addEventListener('submit', async (event) => {
	    event.preventDefault();
		console.log('2. submit 실행');
				
	    const memberEmail = document.querySelector('#memberEmail').value;
	    const memberPwd = document.querySelector('#memberPwd').value;

	    try {
	        const response = await fetch('/api/members/login', {
	            method: 'POST',
	            headers: {
	                'Content-Type': 'application/json'
	            },
	            body: JSON.stringify({
	                memberEmail: memberEmail,
	                memberPwd: memberPwd
	            })
	        });

	        if (!response.ok) {
	            alert('로그인에 실패했습니다. (상태 코드: ' + response.status + ')');
	            return;
	        }
			
			const data = await response.json();
			localStorage.setItem('jwt', data.accessToken);
			
			window.location.href = "/";
			
	    } catch (error) {
	        console.error('로그인 오류:', error);
	    }
	});
	
</script>

<jsp:include page="../common/footer.jsp" />
