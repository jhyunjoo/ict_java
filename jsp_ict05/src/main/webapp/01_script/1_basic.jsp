<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>p176 스크립트 요소 => 중요</title>
</head>
<body>
	<h3> 스크립트 요소 </h3>
	<b> 1. 스크립트릿 - 자바코드를 삽입</b><br>
	- HTML 태그안에 JAVA 코드를 삽입<br><br>
	
	<%-- 주석 주의 (jsp 문법을 주석처리할때 JSP 주석을 해야 함, HTML 주석처리하면 안됨)
		<%
			자바코드1;
			자바코드2;
		%>
	--%>
	 
	<%
		String name = "아이유";
		int age = 30;
		String id = "iu";
		String password = "iu1234";
		int salary = 110100;
		String email = "iu1234@email.com";
	 	
		// out : 내장객체로서, 서블릿으로 변환시 컴파일 시점에 자동으로 객체 생성함
		out.print("[ 1. 실행결과(스트립트릿) ]" + "<br>");
		out.println("name : " + name + "<br>");	// JSP 출력
		out.println("나이 : " + age + "<br>");
		out.println("id : " + id + "<br>");
		out.println("password : " + password + "<br>");
		out.println("급여 : " + salary + "<br>");
		out.println("이메일 : " + email + "<br>");
	%>
	
	<br><br>
	<hr>
	<br><br>
	
	<b> 2. 표현식(Expression) </b><br>
	- html에서 값을 출력한다. 값은 변수나 메서드가 올 수 있다.<br>
	- 문장의 끝에 ';'을 붙이면 에러 발생<br>
	- 스크립트 안에서는 out.print(); 사용가능<br>
	
	<%-- <%= 변수 %> --%>
	<br><br>
	[ 2. 실행결과(Expression) ] <br>
	이름 : <%= name %> <br>
	나이 : <%= age %>세 <br>
	아이디 : <%= id %> <br>
	비밀번호 : <%= password %> <br>
	급여 : <%= salary %>원 <br>
	이메일 : <%= email %> <br>
	
	<br><br>
	<hr>
	<br><br>
	
	<b>	3. 선언부(Declaration) </b>
	- 변수, 자바메서드를 선언한다.<br>
	
	<%-- 
	<%!
		public 반환형 메서드명(매개변수) {
			자바코드1;
			자바코드2;
		}
	%> 
	--%>
	
	<%!
		public int divide(int n1, int n2) {
			return n1 / n2;
		}
	%>
	
	
	== 실행결과 == <br>
	8 / 4 = <%= divide(8,4) %>
	
</body>
</html>