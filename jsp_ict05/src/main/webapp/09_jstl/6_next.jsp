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
		// 한글 안깨지게 처리
		request.setCharacterEncoding("UTF-8");
	%>

	 <%-- var="개별항목" items="${복수항목} --%>

	<!-- 전체 메뉴 출력 -->
	<c:forEach var="dish" items="${menu}">
		${dish}		<!-- 갈비찜 치즈닭갈비 슈프림양념치킨 감자탕 매운우삼겹파스타 -->
	</c:forEach>
	
	<br>
	<!-- 2,3번째 메뉴 출력 -->
	<c:forEach var="dish" items="${menu}" begin="2" end="3">
		${dish}		<!-- 슈프림양념치킨 감자탕 -->
	</c:forEach>
	
</body>
</html>