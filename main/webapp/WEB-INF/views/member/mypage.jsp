<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="마이페이지 | 디자인 블루" />
</jsp:include>

<main class="container py-5" style="max-width:820px">
  <h2 class="board-head pb-3">마이페이지</h2>
  <form class="point mb-5" action="/mypage">
    <h2 class="fs-5">내 정보</h2>
    <label class="w-100 mb-3">이메일<input type="email" class="form-control" value="blue01@example.com" readonly></label>
    <label class="w-100 mb-3">닉네임<input class="form-control" name="nickname" value="blue01" required></label>
    <label class="w-100 mb-3">경력(년)<input type="number" min="0" class="form-control" name="career" value="5"></label>
    <button class="btn btn-blue">정보 저장</button>
  </form>
  <section class="point board">
    <h2>견적서 미리보기</h2>
    <ul class="list-unstyled">
      <li class="py-2"><a href="/estimate-edit">하이미디어 / 송미래 / 550000 / 2026.12.28</a></li>
      <li class="py-2"><a href="/estimate-edit">가람인쇄 / 이희정 / 150000 / 2026.12.31</a></li>
    </ul>
  </section>
</main>

<jsp:include page="../common/footer.jsp" />
