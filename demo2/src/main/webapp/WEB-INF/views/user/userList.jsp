<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>회원 목록</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
</head>
<body class="bg-light">
  <nav class="navbar navbar-expand-lg bg-white border-bottom">
    <div class="container">
      <a class="navbar-brand fw-semibold" href="/main">Demo2</a>
      <div class="d-flex gap-2">
        <a class="btn btn-sm btn-outline-secondary" href="/main"><i class="bi bi-house me-1"></i>메인</a>
        <a class="btn btn-sm btn-primary" href="/user/userInput"><i class="bi bi-person-plus me-1"></i>등록</a>
      </div>
    </div>
  </nav>

  <main class="container py-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
      <div>
        <h1 class="h3 fw-bold mb-1">회원 목록</h1>
        <p class="text-secondary mb-0">등록된 회원 정보를 확인합니다.</p>
      </div>
      <div class="btn-group">
        <a class="btn btn-outline-primary" href="/user/userSearch"><i class="bi bi-search me-1"></i>조회</a>
        <a class="btn btn-outline-primary" href="/user/userUpdate"><i class="bi bi-pencil-square me-1"></i>수정</a>
        <a class="btn btn-outline-danger" href="/user/userDelete"><i class="bi bi-trash me-1"></i>삭제</a>
      </div>
    </div>

    <div class="card border-0 shadow-sm">
      <div class="card-body p-0">
        <div class="table-responsive">
          <table class="table table-hover align-middle mb-0">
            <thead class="table-light">
              <tr>
                <th>번호</th>
                <th>아이디</th>
                <th>비밀번호</th>
                <th>성명</th>
                <th>나이</th>
                <th>성별</th>
                <th>주소</th>
              </tr>
            </thead>
            <tbody>
              <c:choose>
                <c:when test="${not empty vos}">
                  <c:forEach var="vo" items="${vos}">
              <tr>
                <td>${vo.idx}</td>
                <td class="fw-semibold"><c:out value="${vo.mid}" /></td>
                <td><c:out value="${vo.pwd}" /></td>
                <td><c:out value="${vo.name}" /></td>
                <td>${vo.age}</td>
                <td><c:out value="${vo.gender}" /></td>
                <td><c:out value="${vo.address}" /></td>
              </tr>
                  </c:forEach>
                </c:when>
                <c:otherwise>
              <tr>
                <td colspan="7" class="text-center text-secondary py-5">등록된 회원이 없습니다.</td>
              </tr>
                </c:otherwise>
              </c:choose>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </main>
</body>
</html>
