<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<h2> Comment </h2>
	
	<table border="1" cellspacing="0" cellpadding="10">
		<tr>
			<th> 일련번호 </th>
			<th> 게시글번호 </th>
			<th> 작성자 </th>
			<th> 글내용 </th>
			<th> 작성일 </th>
		</tr>
		<c:forEach var="dto" items="${commentList}">
			<tr>
				<td>${dto.getC_comment_num()}</td>
				<td>${dto.getC_board_num()}</td>
				<td>${dto.getC_writer()}</td>
				<td>${dto.getC_content()}</td>
				<td>${dto.getC_regDate()}</td>
			</tr>
		</c:forEach>
	</table>

</body>
</html>