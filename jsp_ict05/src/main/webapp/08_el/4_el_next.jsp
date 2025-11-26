<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>list 출력</title>
</head>
<body>
	<h2> request의 list 출력 </h2>
	
	<h4> 방법1. 기존 표현식(Expression) </h4>
	<%
		request.setCharacterEncoding("UTF-8");

		// 값 받아온다.
		List<String> list = (List)request.getAttribute("fruit");
	%>
	표현식 : <br> 
	<%= list.get(0) %>	
	<%= list.get(1) %>	
	<%= list.get(2) %>	
	<%= list.get(3) %>
	<%= list.get(4) %>	
	
	<hr>
	<h4> 방법2. EL 태그 => 중요 </h4>
	
	EL 태그 : ${fruit} <br><br>	<!-- EL 태그 : [복숭아, 감, 메론, 귤, 홍시] -->
	
	<!-- 배열 -->
	배열 : ${fruit[0]} ${fruit[1]} ${fruit[2]} ${fruit[3]} ${fruit[4]} <br><br>	<!-- 배열 : 복숭아 감 메론 귤 홍시 -->
	
	<!-- scope 출력 -->
	scope : <br>
	${requestScope.fruit[0]} 
	${requestScope.fruit[1]} 
	${requestScope.fruit[2]} 
	${requestScope.fruit[3]} 
	${requestScope.fruit[4]} 
	
</body>
</html>