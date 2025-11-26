<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>3p</title>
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

	<!-- 표현식으로 css 속성값 출력, css 적용 -->
	<!-- p style="속성명 : 속성값(=표현식)" -->
	이름 :  <%= name %> <br>
	<p style="background :<%= back %>" >배경색 </p><br>
	<p style="color : <%= font %>">글자색 </p> <br>
	<p style="text-shadow : 10px 10px 2px <%= shadow %>">그림자색 </p> <br>

</body>
</html>