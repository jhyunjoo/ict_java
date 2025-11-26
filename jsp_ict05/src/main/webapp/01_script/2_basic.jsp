<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>1부터 10까지의 합을 스크립트릿으로 출력</title>
</head>
<body>
	[1부터 10까지의 합] <br>

	*** 방법1. 스크립트릿으로 출력 *** <br>
	
	<%
		int sum = 0;
		for(int i = 1; i <= 10; i++) {
			sum += i;
		}
		out.println("1부터 10까지의 합 : " + sum + "<br>");
	%>
	<br>
	<hr>
	
	*** 방법2. 표현식으로 출력 *** <br>
	1부터 10까지의 합 : <%= sum %> <br>
	
	<br>
	<hr>
	
	*** 방법3. 선언부로 선언후 표현식으로 출력 *** <br>
	<%!
		public int sum(int n1, int n2){
			int result = 0;
			for(int i = n1; i <= n2; i++) {
				result += i;
			}
			return result;
		}
	%>
	1부터 10까지의 합 : <%= sum(1,10) %>
</body>
</html>