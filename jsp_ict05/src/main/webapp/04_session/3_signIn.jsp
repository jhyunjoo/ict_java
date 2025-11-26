<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.io.*" %>	<!-- io 하위에 있는 모든 걸 사용하겠다. -->
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원가입 처리 페이지</title>
</head>
<body>

	<%
		String strAgree = request.getParameter("agree");
		out.print("동의여부 : " + strAgree + "<br>");		// 동의함 : YES / 동의안함 : NO
	
		String result = "";
		// 동의한 경우
		if(strAgree.equals("YES")) {
			// 세션에서 입력한 값들을 받아온다.
			// 세션값 읽기 : session.getAttribute("속성");  // 리턴타입이 Object
			String s_id = (String)session.getAttribute("session_id");
			String s_pwd = (String)session.getAttribute("session_pwd");
			String s_name = (String)session.getAttribute("session_name");
			
			// out으로 출력
			out.print("== 회원가입 정보 ==<br>");
			out.print("s_id : " + s_id + "<br>");
			out.print("s_pwd : " + s_pwd + "<br>");
			out.print("s_name : " + s_name + "<br>");
			
			// 톰캣 기본 경로 : C:\apache-tomcat-9.0.97\wtpwebapps
	        // 나머지 세션 저장 경로 : \jsp_ict05\WEB-INF\저장한 이름.txt
	        // C:\apache-tomcat-9.0.97\wtpwebapps\jsp_ict05\WEB-INF
	         
	        /*
	        1) 톰캣환경 설정(톰캣 더블클릭) : Server Locations > 2번째 옵션 선택
	         Server Options > 2,3번째 옵션이 선택되어 있어야 위 경로로 설정됨
	         server path ==>  C:\apache-tomcat-9.0.97      deploy path ==> wtpwebapps
	        */
	        // cf) 톰캣 기본경로 :D:\Dev\workspace\.metadata\.plugins\org.eclipse.wst.server.core\tmp번호
			
			// 서버에 저장
			PrintWriter writer = null;
	        
	        try {
	        	String filepath = application.getRealPath("/WEB-INF/" + s_name + ".txt");
	        	writer = new PrintWriter(filepath);
	        	
	        	writer.println("=== 세션 정보 ===");
	        	writer.println("세션 아이디 : " + session.getId());
	        	writer.println("최초 세션 생성 시각 : " + new Date(session.getCreationTime()));
	        	writer.println("최초 세션 접근 시간 : " + new Date(session.getLastAccessedTime()));
	        	writer.println("최초 세션 유효 시간 ; " + session.getMaxInactiveInterval());		// 1800초, 즉 30분
	        	session.setMaxInactiveInterval(10 * 60);	// 세션의 유효시간을 10분으로 설정 (10분 * 60초)
	        	writer.println("수정된 세션 유효 시간 : " + session.getMaxInactiveInterval());
	        	
	        	if(session.isNew()) {
	        		writer.println("새 세션이 생성되었습니다.!!");
	        	}
	        	
	        	writer.println("== 가입정보 ==");
	        	writer.println("아이디 : " + s_id);
	        	writer.println("비밀번호 : " + s_pwd);
	        	writer.println("이름 : " + s_name);
	        	writer.println("--------------------------");
	        	
	        	result = "SUCCESS";
	        	
	        } catch(IOException e) {
	        	result = "FAIL";
	        } finally {
	        	try {
	        		writer.close();		// 닫아야 writer 작업이 끝남, 생략시 파일만 생성되고 내용은 안생김
	        	} catch(Exception e) {
	        		e.printStackTrace();
	        	}
	        }

		}
		// 동의안한 경우
		else {
			result = "FAIL";
		}
		
		out.print("result : " + result);
		
		// 세션 종료
		session.invalidate();
		
		// result 값을 가지고 4_result.jsp로 이동 => response.sendRedirect("이동할 페이지");
		// http://localhost/jsp_ict05/04_session/4_result.jsp?result=SUCCESS
		response.sendRedirect("4_result.jsp?result=" + result);
	%>

</body>
</html>