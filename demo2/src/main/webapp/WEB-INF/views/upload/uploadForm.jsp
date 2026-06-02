<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>uploadForm.jsp</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <script>
    'use strict';

    let message = '${message}';
    if (message !== '') alert(message);

    const singleMaxSize = 1024 * 1024 * 20;
    const multiMaxSize = 1024 * 1024 * 40;
    const allowExts = ['jpg', 'jpeg', 'gif', 'png', 'hwp', 'zip', 'ppt', 'pptx', 'pdf'];

    function getExt(fileName) {
      return fileName.substring(fileName.lastIndexOf('.') + 1).toLowerCase();
    }

    function isAllowedExt(fileName) {
      return allowExts.includes(getExt(fileName));
    }

    function fCheck() {
      let sFile = document.getElementById('sFile');
      let fName = sFile.value;

      if (fName.trim() === '') {
        alert('업로드할 파일을 선택하세요.');
        return false;
      }

      let file = sFile.files[0];
      if (file.size > singleMaxSize) {
        alert('업로드할 파일의 최대 용량은 20MByte 입니다.');
        return false;
      }
      if (!isAllowedExt(file.name)) {
        alert("업로드 가능한 파일은 'jpg/jpeg/gif/png/hwp/zip/ppt/pptx/pdf'만 가능합니다.");
        return false;
      }

      document.uploadForm.submit();
    }

    function mfCheck() {
      let mFile = document.getElementById('mFile');
      let fName = mFile.value;
      let fileSize = 0;

      if (fName.trim() === '') {
        alert('업로드할 파일을 선택하세요.');
        return false;
      }

      for (let i = 0; i < mFile.files.length; i++) {
        let file = mFile.files[i];
        fileSize += file.size;

        if (!isAllowedExt(file.name)) {
          alert("업로드 가능한 파일은 'jpg/jpeg/gif/png/hwp/zip/ppt/pptx/pdf'만 가능합니다.");
          return false;
        }
      }

      if (fileSize > multiMaxSize) {
        alert('업로드할 전체 파일의 용량은 40MB 이하 입니다.');
        return false;
      }

      document.multiUploadForm.submit();
    }
  </script>
</head>
<body>
<p><br/></p>
<div class="container">
  <h2 class="text-center">파일 업로드 연습</h2>
  <hr/>
  <div class="row">
    <div class="col"><input type="button" value="돌아가기" onclick="location.href='/main'" class="btn btn-info"></div>
    <div class="col text-end"><input type="button" value="리스트보기" onclick="location.href='/upload/uploadList'" class="btn btn-primary"></div>
  </div>
  <hr/><br/>

  <form name="uploadForm" method="post" enctype="multipart/form-data">
    <h4>파일 업로드(싱글파일)</h4>
    <table class="table table-bordered">
      <tr>
        <td><input type="file" name="sFile" id="sFile" class="form-control" accept=".jpg,.jpeg,.gif,.png,.hwp,.zip,.ppt,.pptx,.pdf"></td>
      </tr>
      <tr>
        <td class="text-center">
          <input type="button" value="싱글파일업로드" onclick="fCheck()" class="btn btn-success"/>
          <input type="reset" value="다시입력" class="btn btn-warning"/>
        </td>
      </tr>
    </table>
  </form>

  <br/><hr/><br/>

  <form name="multiUploadForm" method="post" action="/upload/multiUpload" enctype="multipart/form-data">
    <h4>파일 업로드(멀티파일)</h4>
    <table class="table table-bordered">
      <tr>
        <td><input type="file" name="mFile" id="mFile" multiple class="form-control" accept=".jpg,.jpeg,.gif,.png,.hwp,.zip,.ppt,.pptx,.pdf"></td>
      </tr>
      <tr>
        <td class="text-center">
          <input type="button" value="멀티파일업로드" onclick="mfCheck()" class="btn btn-success"/>
          <input type="reset" value="다시입력" class="btn btn-warning"/>
        </td>
      </tr>
    </table>
  </form>
</div>
</body>
</html>
