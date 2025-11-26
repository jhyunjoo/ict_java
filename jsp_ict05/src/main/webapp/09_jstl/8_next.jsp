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

	<%
		request.setCharacterEncoding("UTF-8");
	%>
	
	<h2> BookDTO </h2>
	
	<table border="1" cellspacing="0" cellpadding="10">
		<tr>
			<th> 도서번호 </th>
			<th> 도서명 </th>
			<th> 저자 </th>
			<th> 출판사 </th>
			<th> 가격 </th>
			<th> 출판일 </th>
		</tr>
		<c:forEach var="dto" items="${bookList}">
			<tr>
				<td> ${dto.getBookId()} </td>
				<td> ${dto.getTitle()} </td>
				<td> ${dto.getAuthor()} </td>
				<td> ${dto.getPublisher()} </td>
				<td> ${dto.getPrice()} </td>
				<td> ${dto.getPubdate()} </td>
			</tr>
		</c:forEach>
	</table>

</body>
</html>