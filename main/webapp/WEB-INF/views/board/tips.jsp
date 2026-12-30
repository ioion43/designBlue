<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="팁 공유 게시판 · 디자인 블루" />
</jsp:include>

    <header class="page-head">
        <div class="container">
            <h2>팁 공유 게시판</h2>
            <p class="m-0">견적, 계약, 협상 경험을 나눕니다</p>
        </div>
    </header>
    <main class="container py-5">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>분류</th>
                        <th>제목</th>
                        <th>작성자</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>견적</td>
                        <td><a href="/post">견적 보내고 답이 없어요.. 제가 너무 높게 불렀을까요</a></td>
                        <td>7년차 편집 · 프리 2개월</td>
                    </tr>
                    <tr>
                        <td>협상</td>
                        <td><a href="/post">깎아 달라는 말에 바로 "네" 해버렸어요. 다들 뭐라고 하세요?</a></td>
                        <td>5년차 브랜딩 · 프리 4개월</td>
                    </tr>
                    <tr>
                        <td>계약</td>
                        <td><a href="/post">계약금 얘기 꺼내기가 너무 어려워요 ㅠㅠ</a></td>
                        <td>6년차 UI · 프리 1개월</td>
                    </tr>
                    <tr>
                        <td>저작권</td>
                        <td><a href="/post">원본 파일도 달라고 하시는데 그냥 드려야 하나요?</a></td>
                        <td>4년차 패키지 · 프리 3개월</td>
                    </tr>
                    <tr>
                        <td>수정</td>
                        <td><a href="/post">수정이 9번째인데 그만하자는 말을 못 하겠어요</a></td>
                        <td>8년차 편집 · 프리 5개월</td>
                    </tr>
                    <tr>
                        <td>정산</td>
                        <td><a href="/post">입금일이 2주 지났는데 재촉하면 안 좋게 보실까요..</a></td>
                        <td>5년차 일러스트 · 프리 6개월</td>
                    </tr>
                    <tr>
                        <td>소통</td>
                        <td><a href="/post">밤 11시 카톡, 답 안 하면 일 끊길까 봐 무서워요</a></td>
                        <td>6년차 웹 · 프리 2개월</td>
                    </tr>
                    <tr>
                        <td>일정</td>
                        <td><a href="/post">욕심내서 두 건 받았다가 마감을 못 맞출 것 같아요</a></td>
                        <td>4년차 브랜딩 · 프리 3개월</td>
                    </tr>
                    <tr>
                        <td>영업</td>
                        <td><a href="/post">이번 달 일이 하나도 없는데 다들 어디서 구하세요?</a></td>
                        <td>9년차 패션 · 프리 4개월</td>
                    </tr>
                    <tr>
                        <td>계약</td>
                        <td><a href="/post">계약서 없이 시작해 버렸는데 지금 말해도 괜찮을까요</a></td>
                        <td>5년차 UX · 프리 1개월</td>
                    </tr>
                    <tr>
                        <td>세금</td>
                        <td><a href="/post">3.3% 떼고 받았는데 5월에 뭘 해야 하는지 모르겠어요</a></td>
                        <td>7년차 광고 · 프리 7개월</td>
                    </tr>
                    <tr>
                        <td>고민</td>
                        <td><a href="/post">시안 보내고 나면 제 실력이 들통날까 봐 떨려요</a></td>
                        <td>10년차 UI · 프리 2개월</td>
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
