<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="당신의 연차는 할인 대상이 아닙니다 · 디자인 블루" />
</jsp:include>

    <header class="page-head">
        <div class="container">
            <h2>당신의 연차는 할인 대상이 아닙니다</h2>
            <p class="m-0">프리랜서로 설 준비가 된 디자이너를 위한 곳</p>
        </div>
    </header>
    <main class="container py-5">
      <div class="pointed"></div>  
      <div class="row g-4 mb-5">

            <div class="col-md-4">
                <div class="point">
                    <h5>값을 말하기 어려웠다면</h5>
                    <p>작업 항목과 단가를 적으면 견적서가 금액의 근거를 대신 설명합니다.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="point">
                    <h5>연차가 실력이 되었다면</h5>
                    <p>중급·고급 디자이너만 모입니다. 경력에 맞는 외주를 만나세요.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="point">
                    <h5>성과를 남기고 싶다면</h5>
                    <p>거래와 작업 이력이 다음 협상의 자료가 됩니다.</p>
                </div>
            </div>
        </div>

        

        <div class="text-center">
          <button type="button" class="btn btn-blue btn-lg px-5" onclick="window.open('/estimate','estimate','width=760,height=820,scrollbars=yes')">견적서 서비스 미리보기</button>
        </div>
    </main>
    

<jsp:include page="../common/footer.jsp" />
