<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Demo2</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
</head>
<body class="bg-light">
  <nav class="navbar navbar-expand-lg bg-white border-bottom">
    <div class="container">
      <a class="navbar-brand fw-semibold" href="/main">Demo2</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav" aria-controls="mainNav" aria-expanded="false" aria-label="메뉴 열기">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="mainNav">
        <div class="navbar-nav ms-auto">
          <a class="nav-link" href="/user/userList">회원 목록</a>
          <a class="nav-link" href="/user/userInput">회원 등록</a>
          <a class="nav-link" href="/user/userSearch">회원 조회</a>
          <a class="nav-link" href="/user/userUpdate">회원 수정</a>
          <a class="nav-link" href="/user/userDelete">회원 삭제</a>
          <a class="nav-link" href="/upload/uploadForm">파일 업로드</a>
        </div>
      </div>
    </div>
  </nav>

  <main class="container py-5">
    <div class="row align-items-center g-4">
      <div class="col-lg-7">
        <p class="text-primary fw-semibold mb-2">Spring Boot + MyBatis</p>
        <h1 class="display-6 fw-bold mb-3">회원 CRUD 관리</h1>
        <p class="lead text-secondary mb-4">회원 정보와 파일 업로드 기능을 확인할 수 있습니다.</p>
        <div class="d-flex flex-wrap gap-2">
          <a class="btn btn-primary" href="/user/userList"><i class="bi bi-people me-1"></i>회원 목록</a>
          <a class="btn btn-outline-primary" href="/user/userInput"><i class="bi bi-person-plus me-1"></i>회원 등록</a>
          <a class="btn btn-outline-secondary" href="/upload/uploadForm"><i class="bi bi-upload me-1"></i>파일 업로드</a>
        </div>
      </div>
      <div class="col-lg-5">
        <img src="/images/2.jpg" class="img-fluid rounded shadow-sm" alt="메인 이미지">
      </div>
    </div>
  </main>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
