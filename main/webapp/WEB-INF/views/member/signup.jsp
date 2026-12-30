<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="회원가입 · 디자인 블루" />
</jsp:include>

<header class="page-head">
<div class="container">
	<h2>회원가입</h2>
	<p class="m-0">중급·고급 디자이너 전용</p>
</div>
</header>

<main class="container py-5">
	<form id="signUpForm" style="max-width:440px;margin:auto;">
		<label class="form-label w-100 mb-3">이름
			<input type="text" class="form-control mt-1" name="memberName" required>
			이름은 한글 2~6자로 입력해주세요.
		</label>
		<label class="form-label w-100 mb-3">이메일
			<input type="email" class="form-control mt-1" name="memberEmail" required>
		</label>
		<label class="form-label w-100 mb-3">비밀번호
			<input type="password" class="form-control mt-1" name="memberPwd" required>
			비밀번호는 영/숫자 4~20자로 입력해주세요.
		</label>
		<label class="form-label w-100 mb-3">경력
			<select class="form-select mt-1" name="memberExp" required>
				<option value="M">중급 (4~7년)</option>
				<option value="H">고급 (8년 이상)</option>
			</select>
		</label>
		<label class="form-label w-100 mb-3">포트폴리오 주소
			<input type="url" class="form-control mt-1" name="portfolio" required>
		</label>
		<button class="btn btn-blue w-100" type="submit">가입 신청하기</button>
	</form>
</main>
<script>
	const signUpForm = document.querySelector('#signUpForm');

	signUpForm.addEventListener('submit', async (event) => {
	    // 1. 폼의 기본 제출 동작(새로고침 및 415 에러 유발) 막기 - 핵심!
	    event.preventDefault();

	    // 2. 폼 데이터 추출 후 일반 JS 객체로 변환
	    const formData = new FormData(event.target);
	    const data = Object.fromEntries(formData.entries());

	    try {
	        // 3. fetch로 JSON 전송
	        const response = await fetch('/api/members/join', { 
	            method: 'POST',
	            headers: {
	                'Content-Type': 'application/json'
	            },
	            body: JSON.stringify(data)
	        });

			if (response.ok) {
			    window.location.href = "/";
				
			} else {
			    alert('요청 실패: ' + response.status);
				
			}
	    } catch (error) {
	        console.error('에러 발생:', error);
	    }
	});
	

</script>
<jsp:include page="../common/footer.jsp" />
