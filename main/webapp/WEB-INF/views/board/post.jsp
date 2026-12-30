<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="글 상세 | 디자인 블루" />
</jsp:include>

<main class="container py-5" style="max-width:820px">
  <h2 class="board-head pb-3">브랜드 리뉴얼 로고 디자인 구합니다</h2>
  <p class="text-secondary">작성자 blue01, 2026.12.27, 조회 24</p>
  <div class="py-4" style="min-height:240px">카페 브랜드 로고와 간판 시안이 필요합니다.<br>예산과 일정은 협의 가능합니다.</div>
  <div class="d-flex gap-2 justify-content-end border-top pt-3">
    <a class="btn btn-outline-secondary me-auto" href="/trade">목록</a>
    <a class="btn btn-blue" href="/write">수정</a>
    <button type="button" class="btn btn-outline-danger" onclick="if(confirm('이 글을 삭제할까요?')) location.href='/trade'">삭제</button>
  </div>
</main>

<jsp:include page="../common/footer.jsp" />
