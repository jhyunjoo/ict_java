<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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

	<%@ include file="2_variable.jsp"%>
	날짜 : <%= date %>

	<fieldset>
		<legend> include 디렉티브 </legend>
		<%
			// 이전화면에서 입력한 값을 받아온다.
			String name = request.getParameter("user_name");
			int age = Integer.parseInt(request.getParameter("user_age"));
			String hp = request.getParameter("user_hp");
			
			out.print("== 방법1. out 객체로 출력 ==<br>");
			out.print("이름 : " + name + "<br>");
			out.print("나이 : " + age + "<br>");
			out.print("모바일 : " + hp + "<br>");
		%>
		<br>
		== 방법1. 표현식으로 출력 ==<br>
		이름 : <%= name %> <br>
		나이 : <%= age %> <br>
		모바일 : <%= hp %> <Br>
	</fieldset>

	<jsp:include page="2_footer.jsp"/>
	<%@ include file="2_footer.jsp" %>
	
</body>
</html>