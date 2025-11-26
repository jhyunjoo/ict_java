<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>표현식을 활용(배열)</title>
</head>
<body>
	<%!
		String dream[] = {"고양이키우기"
						, "피아노사기"
						, "혼자해외여행"
						, "독립"
						, "패러글라이딩"};
	%>
	
	<table border="1" cellspacing="0" cellpadding="10">
		<tr>
			<th>번호</th>
			<th>꿈</th>
		</tr>
		<%-- 
		<%
			for(int i = 0; i < dream.length; i++) {
				out.println("<tr>");
				out.println("<td>" + (i + 1) + "</td>");
				out.println("<td>" + dream[i] + "</td>");
				out.println("</tr>");
			}
		%> --%>
		<%
			for(int i = 0; i < dream.length; i++) {
		%>
			<tr>
				<td><%= i + 1 %></td>
				<td><%= dream[i] %></td>
			</tr>
		<%		
			}
		%>
	</table>
</body>
</html>