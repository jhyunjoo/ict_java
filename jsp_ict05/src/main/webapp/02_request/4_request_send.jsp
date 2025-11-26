<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.net.URLEncoder" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>나이 인증(2p)</title>
</head>
<body>

	<!-- 
		뭐리스트링 => http://localhost/jsp_ict05/02_request/4_request_send.jsp?user_age=24&user_name=현주&user_email=hyun@email.com
		1. 이전페이지에서 입력받은 나이,이름,이메일을 넘겨받는다.
		2. 나이가 20살 이상이면 4_request_pass.jsp 페이지로 이동한다.(age, 이름, 이메일도 같이)
		3. 나이가 20살 미만이면 4_request_ng.jsp 페이지로 이동한다.(age, 이름, 이메일도 같이)
		4. 페이지 이동방법 => submit말고, response.sendRedirect("이동할페이지?input명=값");
	 -->

	<%
		request.setCharacterEncoding("UTF-8");
		// http://localhost/jsp_ict05/02_request/4_request_send.jsp?user_age=24&user_name=현주&user_email=hyun@email.com
	
		// 1. 이전페이지에서 입력받은 나이,이름,이메일을 넘겨받는다.
		int iAge = Integer.parseInt(request.getParameter("user_age"));
		String strName = URLEncoder.encode(request.getParameter("user_name"));
		String strEmail = URLEncoder.encode(request.getParameter("user_email"));
		
		// 2. 나이가 20살 이상이면 4_request_pass.jsp 페이지로 이동한다.(age, 이름, 이메일도 같이)
		if(iAge >= 20) {
			response.sendRedirect("4_request_pass.jsp?u_age=" + iAge + "&u_name=" + strName + "&u_email=" + strEmail);
		}
		// 3. 나이가 20살 미만이면 4_request_ng.jsp 페이지로 이동한다.(age, 이름, 이메일도 같이)
		else {
			response.sendRedirect("4_request_ng.jsp?u_age=" + iAge + "&u_name=" + strName + "&u_email=" + strEmail);
		}
	%>
	
</body>
</html>