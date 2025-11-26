<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>좋아하는 과일(중요)</title>
</head>
<body>

	<h3> 좋아하는 과일 </h3>
	
	<%
		// list 생성, 과일들 추가(add 메서드)
		// List<자료형> list = new ArrayList<자료형>();
		List<String> list = new ArrayList<String>();
		list.add("복숭아");
		list.add("감");
		list.add("메론");
		list.add("귤");
		list.add("홍시");
		
		// 속성값을 jsp로 전달
		request.setAttribute("fruit", list);
		
		String viewPage = "4_el_next.jsp";
		
		RequestDispatcher dispatcher = request.getRequestDispatcher(viewPage);
		dispatcher.forward(request, response);
	%>

</body>
</html>