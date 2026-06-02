<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>uploadList.jsp</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
  <script>
    'use strict';

    let message = '${message}';
    if (message !== '') alert(message);

    $(function() {
      $('#allCheck').on('change', function() {
        $('.fileCheck').prop('checked', this.checked);
      });

      $('.fileCheck').on('change', function() {
        let total = $('.fileCheck').length;
        let checked = $('.fileCheck:checked').length;
        $('#allCheck').prop('checked', total === checked);
      });
    });

    function fileDelete(btn) {
      let fileName = $(btn).data('name');
      if (!confirm(fileName + ' 파일을 삭제하시겠습니까?')) return;

      $.ajax({
        type: 'post',
        url: '/upload/fileDelete',
        data: {file: fileName},
        success: function(res) {
          if (res != '0') {
            alert('파일이 삭제되었습니다.');
            location.reload();
          }
          else {
            alert('파일 삭제를 실패했습니다.');
          }
        },
        error: function() {
          alert('전송 오류가 발생했습니다.');
        }
      });
    }

    function checkedDelete() {
      let files = [];
      $('.fileCheck:checked').each(function() {
        files.push($(this).val());
      });

      if (files.length === 0) {
        alert('삭제할 파일을 선택하세요.');
        return;
      }
      if (!confirm(files.length + '개 파일을 삭제하시겠습니까?')) return;

      $.ajax({
        type: 'post',
        url: '/upload/filesDelete',
        traditional: true,
        data: {files: files},
        success: function(res) {
          if (Number(res) > 0) {
            alert(res + '개 파일이 삭제되었습니다.');
            location.reload();
          }
          else {
            alert('파일 삭제를 실패했습니다.');
          }
        },
        error: function() {
          alert('전송 오류가 발생했습니다.');
        }
      });
    }
  </script>
</head>
<body>
<p><br/></p>
<div class="container">
  <h2 class="text-center">전체 파일 리스트(총 : <b>${fn:length(files)}</b>)</h2>
  <div>파일 경로 : 설정된 업로드 폴더</div>
  <hr/>
  <div class="row mb-3">
    <div class="col">
      <input type="button" value="돌아가기" onclick="location.href='/upload/uploadForm'" class="btn btn-info">
    </div>
    <div class="col text-end">
      <input type="button" value="선택삭제" onclick="checkedDelete()" class="btn btn-danger">
    </div>
  </div>
  <table class="table table-bordered text-center align-middle">
    <tr>
      <th><input type="checkbox" id="allCheck"></th>
      <th>번호</th>
      <th>파일명</th>
      <th>속성</th>
      <th>비고</th>
    </tr>
    <c:choose>
      <c:when test="${not empty files}">
        <c:forEach var="file" items="${files}" varStatus="st">
          <c:set var="fileArray" value="${fn:split(file, '.')}" />
          <c:set var="fileLength" value="${fn:length(fileArray)-1}" />
          <c:set var="ext" value="${fn:toLowerCase(fileArray[fileLength])}" />
          <c:url var="fileUrl" value="/upload/file">
            <c:param name="name" value="${file}" />
          </c:url>
          <tr>
            <td><input type="checkbox" class="fileCheck" value="<c:out value='${file}'/>"></td>
            <td>${st.count}</td>
            <td class="text-start"><c:out value="${file}" /></td>
            <td>
              <c:if test="${ext == 'jpg' or ext == 'jpeg' or ext == 'gif' or ext == 'png'}"><img src="${fileUrl}" width="100px" alt="${file}"/></c:if>
              <c:if test="${ext == 'hwp'}">한글파일</c:if>
              <c:if test="${ext == 'zip'}">압축파일</c:if>
              <c:if test="${ext == 'ppt' or ext == 'pptx'}">파워포인트 파일</c:if>
              <c:if test="${ext == 'pdf'}">PDF 파일</c:if>
              <c:if test="${ext != 'jpg' and ext != 'jpeg' and ext != 'gif' and ext != 'png' and ext != 'hwp' and ext != 'zip' and ext != 'ppt' and ext != 'pptx' and ext != 'pdf'}">일반파일</c:if>
            </td>
            <td>
              <a href="${fileUrl}" target="_blank" class="btn btn-primary btn-sm">열기</a>
              <input type="button" value="삭제" onclick="fileDelete(this)" data-name="<c:out value='${file}'/>" class="btn btn-danger btn-sm">
            </td>
          </tr>
        </c:forEach>
      </c:when>
      <c:otherwise>
        <tr>
          <td colspan="5" class="text-center text-secondary">업로드된 파일이 없습니다.</td>
        </tr>
      </c:otherwise>
    </c:choose>
  </table>
</div>
</body>
</html>
