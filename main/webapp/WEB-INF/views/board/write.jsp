<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="글쓰기 | 디자인 블루" />
</jsp:include>

<main class="container py-5" style="max-width:820px">
  <h2 class="board-head pb-3">글쓰기</h2>
  <form action="/post">
    <label class="w-100 mb-3">게시판
      <select class="form-select" name="boardType"><option value="trade">거래 게시판</option><option value="tip">팁 공유 게시판</option></select></label>
    <label class="w-100 mb-3">제목<input class="form-control" name="title" maxlength="100" required></label>
    <label class="w-100 mb-3">내용<textarea class="form-control" name="content" rows="12" required></textarea></label>
    <div class="d-flex justify-content-end gap-2">
      <a class="btn btn-outline-secondary" href="/trade">취소</a>
      <button class="btn btn-blue">저장</button>
    </div>
  </form>
</main>

<jsp:include page="../common/footer.jsp" />
