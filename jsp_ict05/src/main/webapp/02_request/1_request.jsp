<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>클라이언트 정보 및 서버 정보 읽기</title>
</head>
<body>

	<h3> 내장객체 - request 객체 </h3>
	request 란 내장객체로서, 자료형이 HttpServletRequest 이다. <br>
	생성하지 않아도 컴파일 시점에 자동으로 객체생성을 한다. <br>  
	선언 : HttpServletRequest request = null; <br>
	클라이언트의 요청정보를 저장한다. <br><br>
	
	<%
		out.print("서버 : " + request.getServerName() + "<br>");	
		out.print("서버포트 : " + request.getServerPort() + "<br>");
		out.print("요청방식 : " + request.getMethod() + "<br>");
		out.print("서버프로토콜 : " + request.getProtocol() + "<br>");
		
		/* 
		서버 : localhost
		서버포트 : 80
		요청방식 : GET
		서버프로토콜 : HTTP/1.1
		*/
		
		// URL => 전체경로
		// URL => http://localhost/jsp_ict05/02_request/1_request.jsp
		out.print("URL => " + request.getRequestURL() + "<br>");
		
		// 컨텍스트 패스 => 프로젝트명 : 매우 중요 
		// 컨텍스트 패스 => /jsp_ict05
		out.print("컨텍스트 패스 => " + request.getContextPath() + "<br>");
		
		// URI => 				  /jsp_ict05/02_request/1_request.jsp
		// URI =>				  /컨텍스트명/webapp의 하위폴터/1_request.jsp
		out.print("URI => " + request.getRequestURI() + "<br>");
		
	%>
</body>
</html>