<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>2p</title>
</head>
<body>

	<%
		// 한글 안깨지게 처리
		request.setCharacterEncoding("UTF-8");
		
		// 이전 페이지로부터 값을 받아와서 변수에 담는다.
		String name = request.getParameter("user_name");
		String back = request.getParameter("back_color");
		String font = request.getParameter("font_color");
		String shadow = request.getParameter("shadow_color");
		
	%>
	
	<!-- include, param을 통해 위 변수에 들어있는 값 전달 -->
	<!-- 4_result.jsp?usr_name=name&back_color=back&font_color=font&shadow_color=shadow -->
	<jsp:include page="4_result.jsp">
		<jsp:param value="<%= name %>" name="user_name"/>
		<jsp:param value="<%= back %>" name="back_color"/>
		<jsp:param value="<%= font %>" name="font_color"/>
		<jsp:param value="<%= shadow %>" name="shadow_color"/>
	</jsp:include>
</body>
</html>