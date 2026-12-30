<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="디자인 블루" />
</jsp:include>

<div id="hero" class="carousel slide carousel-fade" data-bs-ride="carousel">
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#hero" data-bs-slide-to="0" class="active" aria-label="1번 이미지"></button>
    <button type="button" data-bs-target="#hero" data-bs-slide-to="1" aria-label="2번 이미지"></button>
    <button type="button" data-bs-target="#hero" data-bs-slide-to="2" aria-label="3번 이미지"></button>
  </div>
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="/images/vi01.jpg" class="hero-img" alt="파란색과 흰색의 유화 질감 추상화">
      <div class="carousel-caption"><h3>실력에는 정당한 값이 있습니다</h3></div>
    </div>
    <div class="carousel-item">
      <img src="/images/vi02.jpg" class="hero-img" alt="남색과 보랏빛이 섞인 추상화">
      <div class="carousel-caption"><h3>경력 있는 디자이너끼리</h3></div>
    </div>
    <div class="carousel-item">
      <img src="/images/vi03.jpg" class="hero-img" alt="어두운 배경 위의 푸른 물결">
      <div class="carousel-caption"><h3>견적부터 거래까지 한곳에서</h3></div>
    </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#hero" data-bs-slide="prev">
    <span class="carousel-control-prev-icon"></span><span class="visually-hidden">이전</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#hero" data-bs-slide="next">
    <span class="carousel-control-next-icon"></span><span class="visually-hidden">다음</span>
  </button>
</div>

<main class="container py-5">
  <div class="row g-5">
    <section class="col-md-6 board" id="trade">
      <div class="board-head d-flex justify-content-between align-items-end pb-2">
        <h2 class="m-0">거래게시판</h2><a href="/trade" class="small">더보기</a>
      </div>
      <ul class="list-unstyled">
        <li class="d-flex justify-content-between py-3"><a href="/post">카페 브랜드 BI 리뉴얼</a><span class="small text-secondary">350만 원</span></li>
        <li class="d-flex justify-content-between py-3"><a href="/post">화장품 상세페이지 5종</a><span class="small text-secondary">200만 원</span></li>
        <li class="d-flex justify-content-between py-3"><a href="/post">앱 UI 디자인 (20화면)</a><span class="small text-secondary">600만 원</span></li>
        <li class="d-flex justify-content-between py-3"><a href="/post">전시 포스터·리플렛</a><span class="small text-secondary">120만 원</span></li>
      </ul>
    </section>
    <section class="col-md-6 board" id="tips">
      <div class="board-head d-flex justify-content-between align-items-end pb-2">
        <h2 class="m-0">팁 공유 게시판</h2><a href="/tips" class="small">더보기</a>
      </div>
      <ul class="list-unstyled">
        <li class="py-3"><a href="/post">수정 횟수, 견적서에 이렇게 적어요</a></li>
        <li class="py-3"><a href="/post">단가 올려 달라고 말할 때 쓴 문장</a></li>
        <li class="py-3"><a href="/post">계약금 없이 시작하면 생기는 일</a></li>
        <li class="py-3"><a href="/post">저작권 양도와 이용 허락의 차이</a></li>
      </ul>
    </section>
  </div>
</main>

<jsp:include page="../common/footer.jsp" />
