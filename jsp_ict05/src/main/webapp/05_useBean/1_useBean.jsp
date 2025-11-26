<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="useBean.MemberInfo" %>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"> 
<title>자바빈을 이용한 객체 생성</title>
</head>
<body>
	<h3> 자바빈을 이용한 객체 생성 </h3>
	<%
		// 1. MemberInfo 클래스 인스턴스 생성
		// 클래스명 참조변수 = new 클래스명();
		MemberInfo member = new MemberInfo();
		Date date = new Date();
		
		// 2. setter로 값 전달(멤버변수로 값 전달하기 위함)
		member.setId("hyun");
		member.setPassword("1234");
		member.setName("현주");
		member.setAddress("서울시 성동구");
		member.setEmail("hyun@email.com");
		member.setRegisterDate(date);
		
		
		
		// 3. 출력 => 방법1. out 객체를 이용하여 getter로 출력
		out.print("[ backend단 => 3. 출력 => 방법1. out 객체를 이용하여 getter로 출력 ]<br>");
		out.print("아이디 : " + member.getId() + "<br>");
		out.print("비밀번호 : " + member.getPassword() + "<br>");
		out.print("이름 : " + member.getName() + "<br>");
		out.print("주소 : " + member.getAddress() + "<br>");
		out.print("이메일 : " + member.getEmail() + "<br>");
		out.print("등록일 : " + member.getRegisterDate() + "<br>");
		
		// request.setAttribute("속성명", 속성값) => "info", 값은 참조변수
		request.setAttribute("info", member);
	%>
	<hr>

	<%
		// 4. getAttribute()로 속성값을 전달받음, 표현식을 이용하여 getter로 출력
		MemberInfo info = (MemberInfo)request.getAttribute("info");
	%>
	[ frontend단 => 방법2. 표현식을 이용하여 getter로 출력 ]
	아이디 : <%= info.getId() %> <br>
	비밀번호 : <%= info.getPassword() %> <br>
	이름 : <%= info.getName() %> <br>
	주소 : <%= info.getAddress() %> <br>
	이메일 : <%= info.getEmail() %> <br>
	등록일 : <%= info.getRegisterDate() %> <br>
	
</body>
</html>