<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Arrays" %>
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
	
		// String 변수 = request.getParameter("input명");
		// String[] 배열명 = request.getParameterValues("input명");
	
		// 이전 화면에서 넘어온 값을 받아서 대입
		String strId = request.getParameter("user_id");
		String strPwd = request.getParameter("user_password");
		String strEmail = request.getParameter("user_email");
		String strMajor = request.getParameter("user_major");
		String strJob = request.getParameter("user_job");
		String[] strHobby = request.getParameterValues("user_hobby");
		String hobby = "";
		
		// 방법1. out 으로 출력
		out.println("아이디 : " + strId + "<br>");
		out.println("비밀번호 : " + strPwd + "<br>");
		out.println("이메일 : " + strEmail + "<br>");
		out.println("전공 : " + strMajor + "<br>");
		out.println("직업 : " + strJob + "<br>");
		
		if(strHobby == null) {
			hobby = "취미가 없습니다";
			out.println(hobby);
		} else {
			for(int i = 0; i < strHobby.length; i++) {
				hobby += strHobby[i] + " ";
			}
			out.println("취미 : " + hobby + "<br>");
		}
	%>
	<hr>
	<!-- 방법2. 표현식으로 출력 -->
	아이디 : <%= strId %> <br>
	비밀번호 : <%= strPwd %> <br>
	이메일 : <%= strEmail %> <br>
	전공 : <%= strMajor %><br>
	직업 : <%= strJob %> <br>
	취미 : <%= hobby %> <br>
	취미 : <%= Arrays.toString(strHobby) %> <br>

</body>
</html>