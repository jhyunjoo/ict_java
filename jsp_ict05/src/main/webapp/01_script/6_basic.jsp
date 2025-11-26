<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<%
		// 현재시간
		Date date = new Date();
		int hours = date.getHours();
		int minutes = date.getMinutes();
		int seconds = date.getSeconds();
		
		// 현재시간 오후 12:51
		if(hours >= 12) {
			out.println("현재시간 오후 " + (hours - 12) + "시 " + minutes + "분 " + seconds + "초");
		} else {
			out.println("현재시간 오전 " + hours + "시 " + minutes + "분 " + seconds + "초");
		}
	%>
	
	<hr>
	
	<!-- 3항 연산자 => 결과 = (조건식) ? 참값 : 거짓값; -->
	<%
		String result = (hours >= 12) 
				  ? ("현재시간 오후 " + (hours-12) + "시 " + minutes + "분 " + seconds + "초") 
				  : ("현재시간 오전 " + hours + "시" + minutes + "분 " + seconds + "초");
		out.println(result);
	
	%>
	
	<hr>
	
	<%!
		public int getBigNumber(int n1, int n2) {
			return (n1> n2) ? n1 : n2;
		}
	%>
	
	두개의 숫자 중에 큰 숫자는? <%= getBigNumber(3,5) %>

</body>
</html>