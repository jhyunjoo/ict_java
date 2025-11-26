<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>약관동의 화면</title>
<style type="text/css">
	fieldset {
		max-width : 400px;
		margin : 15px 10px;
	}
	
	legend {
		font-size : 18px;
		font-weight : bold;
		color : navy;
	}
</style>
</head>
<body>

	<%
		// 한글 안 꺠지게 처리
		request.setCharacterEncoding("UTF-8");
	
		// 이전 화면에서 입력받은 값을 받아온다.
		String strID = request.getParameter("user_id");
		String strPwd = request.getParameter("user_password");
		String strName = request.getParameter("user_name");
		
		// out으로 출력
		out.print("== 회원가입 정보 ==<br>");
		out.print("아이디 : " + strID + "<br>");
		out.print("비밀번호 : " + strPwd + "<br>");
		out.print("이름 : " + strName + "<br>");
		
		// 세션에 값저장 : session.setAttribute("속성", "값");
		session.setAttribute("session_id", strID);
		session.setAttribute("session_pwd", strPwd);
		session.setAttribute("session_name", strName);
		
	%>
	
	<form action="3_signIn.jsp" method="post">
		<fieldset>
			<legend> 회원 약관 동의 </legend>
			===================================================<br>
			&nbsp;&nbsp;&nbsp;&nbsp;1. 회원정보는 웹사이트의 운영정보를 위해서만 사용됩니다.<br>
			&nbsp;&nbsp;&nbsp;&nbsp;2. 웹사이트의 정상운영을 방해하는 회원은 회원탈퇴됩니다.<br>
			===================================================<br>
			위의 약관에 동의하시겠습니까?
			
			<input type="radio" name="agree" value="YES">동의함
			<input type="radio" name="agree" value="NO">동의안함
			
			<input type="submit" value="전송">
		</fieldset>
	</form>

</body>
</html>