<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>견적서 작성</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link href="/css/style.css" rel="stylesheet">
<style>@media print { .no-print { display:none !important; } body { background:#fff; } }</style></head>
<body class="p-4">
<h2 class="brand border-bottom border-2 pb-2">견적서 작성</h2>
<form>
<div class="row g-2 my-2">
  <label class="col-12">프로젝트명<input type="text" name="" class="form-control" required></label>
  <label class="col-6">받는 분(회사명)<input type="text" name="" class="form-control" required></label>
  <label class="col-6">담당자<input type="text" name="" class="form-control" ></label>
  <label class="col-6">작성자<input type="text" name="" class="form-control" required></label>
  <label class="col-6">연락처 / 이메일<input type="text" name="" class="form-control" ></label>
  <label class="col-6">견적 유효기간<input type="date" name="" class="form-control" ></label>
  <label class="col-6">작업 기간<input type="text" name="" class="form-control" placeholder="예) 착수 후 3주"></label>
</div>
<table class="table"><thead><tr><th>작업 항목</th><th>상세 내용</th><th style="width:70px">수량</th><th style="width:130px">단가(원)</th><th></th></tr></thead><tbody id="rows"></tbody></table>
<button type="button" class="btn btn-outline-secondary btn-sm" onclick="addRow()">항목 추가</button>
<div class="row g-2 my-2">
  <label class="col-6">세금<select name="" class="form-select"><option value="vat">부가세 10% 별도</option><option value="wht">원천징수 3.3% 공제</option><option value="none">없음</option></select></label>
  <label class="col-6">수정 횟수<input type="text" name="" class="form-control" placeholder="예) 2회 포함, 초과 시 협의"></label>
  <label class="col-6">지급 조건<input type="text" name="" class="form-control" placeholder="예) 계약금 50%, 잔금 50%"></label>
  <label class="col-6">납품 파일<input type="text" name="" class="form-control" placeholder="예) AI, PDF"></label>
  <label class="col-12">저작권·이용 범위<input type="text" name="" class="form-control" ></label>
  <label class="col-12">비고<textarea name="memo" class="form-control" rows="3"></textarea></label>
</div>
<button class="btn btn-blue w-100">발행하기</button>
</form>
<script>

function addRow(item) {
  const tr = rows.insertRow();
  ['text', 'text', 'number', 'number'].forEach(function (type, n) {
    const i = document.createElement('input');
    i.type = type; i.className = 'form-control'; i.required = n !== 1;
    if (type === 'number') { i.min = 0; i.value = n === 2 ? 1 : 0; }
    if (item) i.value = item[n];
    tr.insertCell().append(i);
  });
  const x = document.createElement('button');
  x.type = 'button'; x.className = 'btn-close'; x.ariaLabel = '항목 삭제';
  x.onclick = function () { if (rows.rows.length > 1) tr.remove(); };
  tr.insertCell().append(x);
}

</script>
</body></html>
