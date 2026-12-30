<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>견적서_<c:out value="${estimate.projectName}"/></title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="/css/style.css" rel="stylesheet">
<style>
@media print { .no-print { display:none !important; } body { background:#fff; } }
.doc { max-width:800px; margin:auto; background:#fff; padding:32px; }
</style>
</head>
<body class="p-4">
<div class="doc">
<c:choose>
  <c:when test="${empty estimate}">
    <p>견적서를 찾을 수 없습니다.</p>
  </c:when>
  <c:otherwise>
    <h2 class="brand text-center border-bottom border-2 pb-3">견적서</h2>
    <p class="text-end small">견적번호 DB-${estimate.estimateId}</p>

    <table class="table mt-3">
      <tr><td>프로젝트명</td><td><c:out value="${estimate.projectName}"/></td></tr>
      <tr><td>받는 분</td><td><c:out value="${estimate.clientName}"/> <c:out value="${estimate.managerName}"/></td></tr>
      <tr><td>작성자</td><td><c:out value="${estimate.writerName}"/></td></tr>
      <tr><td>연락처</td><td><c:out value="${estimate.contact}"/></td></tr>
      <tr><td>유효기간</td><td>${estimate.validUntil}</td></tr>
      <tr><td>작업 기간</td><td><c:out value="${estimate.workPeriod}"/></td></tr>
    </table>

    <table class="table mt-3">
      <tr><th>작업 항목</th><th>상세 내용</th><th>수량</th><th>단가</th><th>금액</th></tr>
      <c:forEach var="estimateItem" items="${estimate.items}">
        <tr>
          <td><c:out value="${estimateItem.itemName}"/></td>
          <td><c:out value="${estimateItem.itemDetail}"/></td>
          <td>${estimateItem.quantity}</td>
          <td><fmt:formatNumber value="${estimateItem.unitPrice}"/>원</td>
          <td><fmt:formatNumber value="${estimateItem.quantity * estimateItem.unitPrice}"/>원</td>
        </tr>
      </c:forEach>
    </table>

    <p class="text-end m-0">공급가액 <fmt:formatNumber value="${estimate.supplyAmount}"/>원</p>
    <p class="text-end m-0">
      <c:choose>
        <c:when test="${estimate.taxType == 'vat'}">부가세</c:when>
        <c:when test="${estimate.taxType == 'wht'}">원천징수</c:when>
        <c:otherwise>세금</c:otherwise>
      </c:choose>
      <fmt:formatNumber value="${estimate.taxAmount}"/>원
    </p>
    <p class="text-end fs-4 fw-bold">
      ${estimate.taxType == 'wht' ? '실수령액' : '합계'}
      <fmt:formatNumber value="${estimate.totalAmount}"/>원
    </p>

    <table class="table mt-3">
      <tr><td>수정 횟수</td><td><c:out value="${estimate.revisionTerms}"/></td></tr>
      <tr><td>지급 조건</td><td><c:out value="${estimate.paymentTerms}"/></td></tr>
      <tr><td>납품 파일</td><td><c:out value="${estimate.deliveryFiles}"/></td></tr>
      <tr><td>저작권·이용 범위</td><td><c:out value="${estimate.licenseScope}"/></td></tr>
      <tr><td>비고</td><td style="white-space:pre-line"><c:out value="${estimate.memo}"/></td></tr>
    </table>
  </c:otherwise>
</c:choose>
<button type="button" class="btn btn-blue w-100 mt-4 no-print" onclick="window.print()">인쇄 / PDF 저장</button>
</div>
</body>
</html>
