<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>회원 수정</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
</head>
<body class="bg-light">
  <main class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <div>
        <h1 class="h3 fw-bold mb-1">회원 수정</h1>
        <p class="text-secondary mb-0">아이디로 회원을 찾은 뒤 정보를 수정합니다.</p>
      </div>
      <a class="btn btn-outline-secondary" href="/main"><i class="bi bi-house me-1"></i>메인</a>
    </div>

    <form method="get" class="card border-0 shadow-sm mb-3">
      <div class="card-body">
        <label for="searchMid" class="form-label">수정할 아이디</label>
        <div class="input-group">
          <input type="text" class="form-control" id="searchMid" name="mid" value="${mid}" required autofocus>
          <button type="submit" class="btn btn-primary"><i class="bi bi-search me-1"></i>검색</button>
        </div>
      </div>
    </form>

    <c:if test="${not empty mid and empty vo}">
      <div class="alert alert-warning mb-3">수정할 회원이 없습니다.</div>
    </c:if>

    <c:if test="${not empty vo}">
      <form method="post" class="card border-0 shadow-sm">
        <input type="hidden" name="mid" value="${vo.mid}">
        <div class="card-body">
          <div class="row g-3">
            <div class="col-md-6">
              <label class="form-label">아이디</label>
              <input type="text" class="form-control" value="${vo.mid}" readonly>
            </div>
            <div class="col-md-6">
              <label for="pwd" class="form-label">비밀번호</label>
              <input type="text" class="form-control" id="pwd" name="pwd" value="${vo.pwd}" required>
            </div>
            <div class="col-md-6">
              <label for="name" class="form-label">성명</label>
              <input type="text" class="form-control" id="name" name="name" value="${vo.name}" required>
            </div>
            <div class="col-md-6">
              <label for="age" class="form-label">나이</label>
              <input type="number" class="form-control" id="age" name="age" value="${vo.age}" min="0">
            </div>
            <div class="col-md-6">
              <label class="form-label d-block">성별</label>
              <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" id="genderMale" value="남자" ${vo.gender == '남자' ? 'checked' : ''}>
                <label class="form-check-label" for="genderMale">남자</label>
              </div>
              <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" id="genderFemale" value="여자" ${vo.gender == '여자' ? 'checked' : ''}>
                <label class="form-check-label" for="genderFemale">여자</label>
              </div>
            </div>
            <div class="col-md-6">
              <label for="address" class="form-label">주소</label>
              <input type="text" class="form-control" id="address" name="address" value="${vo.address}">
            </div>
          </div>
        </div>
        <div class="card-footer bg-white d-flex justify-content-end gap-2">
          <a class="btn btn-outline-primary" href="/user/userList"><i class="bi bi-list-ul me-1"></i>목록</a>
          <button type="submit" class="btn btn-primary"><i class="bi bi-check-lg me-1"></i>수정</button>
        </div>
      </form>
    </c:if>
  </main>
</body>
</html>
