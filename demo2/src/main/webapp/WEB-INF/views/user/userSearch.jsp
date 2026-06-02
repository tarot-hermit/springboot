<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>회원 조회</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
</head>
<body class="bg-light">
  <main class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <div>
        <h1 class="h3 fw-bold mb-1">회원 조회</h1>
        <p class="text-secondary mb-0">아이디로 회원 정보를 검색합니다.</p>
      </div>
      <a class="btn btn-outline-secondary" href="/main"><i class="bi bi-house me-1"></i>메인</a>
    </div>

    <form method="get" class="card border-0 shadow-sm mb-3">
      <div class="card-body">
        <label for="mid" class="form-label">아이디</label>
        <div class="input-group">
          <input type="text" class="form-control" id="mid" name="mid" value="${mid}" required autofocus>
          <button type="submit" class="btn btn-primary"><i class="bi bi-search me-1"></i>검색</button>
        </div>
      </div>
    </form>

    <c:if test="${not empty mid and empty vo}">
      <div class="alert alert-warning mb-3">검색한 회원이 없습니다.</div>
    </c:if>

    <c:if test="${not empty vo}">
      <div class="card border-0 shadow-sm">
        <div class="card-body">
          <dl class="row mb-0">
            <dt class="col-sm-3">번호</dt>
            <dd class="col-sm-9">${vo.idx}</dd>
            <dt class="col-sm-3">아이디</dt>
            <dd class="col-sm-9"><c:out value="${vo.mid}" /></dd>
            <dt class="col-sm-3">비밀번호</dt>
            <dd class="col-sm-9"><c:out value="${vo.pwd}" /></dd>
            <dt class="col-sm-3">성명</dt>
            <dd class="col-sm-9"><c:out value="${vo.name}" /></dd>
            <dt class="col-sm-3">나이</dt>
            <dd class="col-sm-9">${vo.age}</dd>
            <dt class="col-sm-3">성별</dt>
            <dd class="col-sm-9"><c:out value="${vo.gender}" /></dd>
            <dt class="col-sm-3">주소</dt>
            <dd class="col-sm-9"><c:out value="${vo.address}" /></dd>
          </dl>
        </div>
        <div class="card-footer bg-white d-flex justify-content-end gap-2">
          <a class="btn btn-outline-primary" href="/user/userUpdate?mid=${vo.mid}"><i class="bi bi-pencil-square me-1"></i>수정</a>
          <a class="btn btn-outline-danger" href="/user/userDelete?mid=${vo.mid}"><i class="bi bi-trash me-1"></i>삭제</a>
          <a class="btn btn-primary" href="/user/userList"><i class="bi bi-list-ul me-1"></i>목록</a>
        </div>
      </div>
    </c:if>
  </main>
</body>
</html>
