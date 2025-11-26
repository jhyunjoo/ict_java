<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!-- 1. useBean 액션태그를 이용해서 객체 생성 -->
<%-- <jsp:useBean id="자바빈이름(참조변수)" class="패키지명.클래스명"/> --%>
<!-- 클래스명 참조변수 = new 클래스명() -->
<jsp:useBean id="member" class="useBean.MemberInfo"/>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h2> useBean 액션태그</h2>

	<!-- 2. setProperty => setter -->
	<%-- <jsp:setProperty property="멤버변수명" name="id명(즉, 참조변수)" value="값 또는 표현식"/> --%>
	<jsp:setProperty property="id" name="member" value="hyun"/>
	<jsp:setProperty property="password" name="member" value="1234"/>
	<jsp:setProperty property="name" name="member" value="현주"/>
	<jsp:setProperty property="address" name="member" value="서울시 성동구"/>
	<jsp:setProperty property="email" name="member" value="hyun@email.com"/>
	<jsp:setProperty property="registerDate" name="member" value="<%= new Date() %>"/>
	
	<!-- 3. getProperty => getter -->
	<%-- <jsp:getProperty property="멤버변수명" name="id명(즉, 참조변수)"/> --%>
	아이디 : <jsp:getProperty property="id" name="member"/> <br>
	비밀번호 : <jsp:getProperty property="password" name="member"/> <br>
	이름 : <jsp:getProperty property="name" name="member"/> <br>
	주소 : <jsp:getProperty property="address" name="member"/> <br>
	이메일 : <jsp:getProperty property="email" name="member"/> <br>
	등록일 : <jsp:getProperty property="registerDate" name="member"/> <br>
	
</body>
</html>