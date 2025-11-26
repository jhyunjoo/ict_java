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
		// 한글 안 깨지게 처리
		request.setCharacterEncoding("UTF-8");
	%>

	<h2> list에서 꺼내서 dto변수에 담아 출력하기 </h2>
	<table border="1" cellspacing="0" cellpadding="10">
		<tr>
			<th> 아이디 </th>
			<th> 비밀번호 </th>
			<th> 이름 </th>
			<th> 주소 </th>
			<th> 이메일 </th>
			<th> 등록일 </th>
		</tr>
		<%-- <c:forEach var="개별항목" items="${복수항목}"> --%>
		<c:forEach var="dto" items="${memberList}">
			<tr>
				<td> ${dto.getId()} </td>
				<td> ${dto.getPassword()} </td>
				<td> ${dto.getName()} </td>
				<td> ${dto.getAddress()} </td>
				<td> ${dto.getEmail()} </td>
				<td> ${dto.getRegisterDate()} </td>
			</tr>
		</c:forEach>
	</table>

</body>
</html>