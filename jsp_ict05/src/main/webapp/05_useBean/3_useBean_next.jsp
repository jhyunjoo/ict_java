<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!-- 1. useBean 액션태그를 이용해서 객체 생성 -->
<!-- 클래스명 참조변수 = new 클래스명() -->
<jsp:useBean id="member" class="useBean.MemberInfo"></jsp:useBean>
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
	
		// 2. 이전 화면에서 넘어온 값을 변수에 담는자.
		String id = request.getParameter("id");
		String pwd = request.getParameter("password");
		String name = request.getParameter("name");
		String address = request.getParameter("address");
		String email = request.getParameter("email");
		
	%>

	<!-- 2. setProperty => setter -->
	<%-- <jsp:setProperty property="멤버변수명" name="id명(즉, 참조변수)" value="값 또는 표현식"/> --%>
	<%-- 
	<jsp:setProperty property="id" name="member" value="<%= id %>"/>
	<jsp:setProperty property="password" name="member" value="<%= pwd %>"/>
	<jsp:setProperty property="name" name="member" value="<%= name %>"/>
	<jsp:setProperty property="address" name="member" value="<%= address %>"/>
	<jsp:setProperty property="email" name="member" value="<%= email %>"/> 
	<jsp:setProperty property="registerDate" name="member" value="<%= new Date() %>"/>
	--%>
	
	<jsp:setProperty property="*" name="member" />
	<jsp:setProperty property="registerDate" name="member" value="<%= new Date() %>"/>
	
	<!-- 3. getProperty => getter -->
	<%-- <jsp:getProperty property="멤버변수명" name="id명(즉, 참조변수)"/> --%>
	<!-- <form action="3_useBean_next.jsp" method="post">
		<fieldset>
			<legend> 회원가입 </legend> -->
			<table border="1" cellspacing="0" cellpadding="10">
				<tr>
					<td align="right"> 아이디 </td>
					<td><jsp:getProperty property="id" name="member"/> </td>
				</tr>
				<tr>
					<td align="right"> 비밀번호 </td>
					<td><jsp:getProperty property="password" name="member"/> </td>
				</tr>
				<tr>
					<td align="right"> 이름 </td>
					<td><jsp:getProperty property="name" name="member"/> </td>
				</tr>
				<tr>
					<td align="right"> 주소 </td>
					<td><jsp:getProperty property="address" name="member"/> </td>
				</tr>
				<tr>
					<td align="right"> 이메일 </td>
					<td><jsp:getProperty property="email" name="member"/> </td>
				</tr>
				<tr>
					<td align="right"> 등록일 </td>
					<td><jsp:getProperty property="registerDate" name="member"/> </td>
				</tr>
			</table>
		<!-- </fieldset>
	</form> -->
		
	
	
	
</body>
</html>