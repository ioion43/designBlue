<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="거래게시판 · 디자인 블루" />
</jsp:include>

    <header class="page-head">
        <div class="container">
            <h2>거래게시판</h2>
            <p class="m-0">외주 의뢰를 확인하고 지원하세요</p>
        </div>
    </header>
    <main class="container py-5">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>상태</th>
                        <th>제목</th>
                        <th>분야</th>
                        <th>예산</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>모집 중</td>
                        <td><a href="/post">카페 브랜드 BI 리뉴얼</a></td>
                        <td>브랜딩</td>
                        <td>350만 원</td>
                    </tr>
                    <tr>
                        <td>모집 중</td>
                        <td><a href="/post">화장품 상세페이지 5종</a></td>
                        <td>상세페이지</td>
                        <td>200만 원</td>
                    </tr>
                    <tr>
                        <td>협의 중</td>
                        <td><a href="/post">앱 UI 디자인 (20화면)</a></td>
                        <td>UI/UX</td>
                        <td>600만 원</td>
                    </tr>
                    <tr>
                        <td>마감</td>
                        <td><a href="/post">전시 포스터·리플렛</a></td>
                        <td>편집</td>
                        <td>120만 원</td>
                    </tr>
                    <tr>
                        <td>모집 중</td>
                        <td><a href="/post">카페 브랜드 BI 리뉴얼</a></td>
                        <td>브랜딩</td>
                        <td>350만 원</td>
                    </tr>
                    <tr>
                        <td>모집 중</td>
                        <td><a href="/post">화장품 상세페이지 5종</a></td>
                        <td>상세페이지</td>
                        <td>200만 원</td>
                    </tr>
                    <tr>
                        <td>협의 중</td>
                        <td><a href="/post">앱 UI 디자인 (20화면)</a></td>
                        <td>UI/UX</td>
                        <td>600만 원</td>
                    </tr>
                    <tr>
                        <td>마감</td>
                        <td><a href="/post">전시 포스터·리플렛</a></td>
                        <td>편집</td>
                        <td>120만 원</td>
                    </tr>
                    <tr>
                        <td>모집 중</td>
                        <td><a href="/post">카페 브랜드 BI 리뉴얼</a></td>
                        <td>브랜딩</td>
                        <td>350만 원</td>
                    </tr>
                    <tr>
                        <td>모집 중</td>
                        <td><a href="/post">화장품 상세페이지 5종</a></td>
                        <td>상세페이지</td>
                        <td>200만 원</td>
                    </tr>
                    <tr>
                        <td>협의 중</td>
                        <td><a href="/post">앱 UI 디자인 (20화면)</a></td>
                        <td>UI/UX</td>
                        <td>600만 원</td>
                    </tr>
                    <tr>
                        <td>마감</td>
                        <td><a href="/post">전시 포스터·리플렛</a></td>
                        <td>편집</td>
                        <td>120만 원</td>
                    </tr>
                </tbody>
            </table>
            <nav aria-label="Page navigation example">
                <ul class="pagination">
                <li class="page-item"><a class="page-link" href="#">Previous</a></li>
                <li class="page-item"><a class="page-link" href="#">1</a></li>
                <li class="page-item"><a class="page-link" href="#">2</a></li>
                <li class="page-item"><a class="page-link" href="#">3</a></li>
                <li class="page-item"><a class="page-link" href="#">4</a></li>
                <li class="page-item"><a class="page-link" href="#">5</a></li>
                <li class="page-item"><a class="page-link" href="#">Next</a></li>
                </ul>
            </nav>
        </div>
        <div class="text-end"><a class="btn btn-blue" href="/write">글쓰기</a></div>
    </main>
    

<jsp:include page="../common/footer.jsp" />
