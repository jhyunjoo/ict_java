<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	
	<h3>JSTL(JSP Standard Tag Library) - core 태그 - forEach 태그</h3>

	<%--
		forEach 태그는 배열, ArrayList, Map에 저장되어 있는 값들을 순차적으로 처리할 때 사용한다.
		자바의 for, do-while문을 대신해서 사용할 수 있다.
		
		<c:forEach var="개별변수명(=DTO의 참조변수)" items="${=ArrayList의 참조변수}" >  // var="개별항목" items="${복수항목}
		   ${참조변수.멤버변수}  또는 ${참조변수.멤버메서드}
		</c:forEach>   ==> 게시판 목록
		
		<c:forEach var="i" begin="1" end="10" [step="1"]>
		   ${i}
		</c:forEach>
	--%>
	
	<%
		String[] food = {"갈비찜", "치즈닭갈비", "슈프림양념치킨", "감자탕", "매운우삼겹파스타"};
	
		request.setAttribute("menu", food);		// key, value
		
		String viewPage = "6_next.jsp";
		RequestDispatcher dispatcher = request.getRequestDispatcher(viewPage);
		dispatcher.forward(request, response);
	%>

</body>
</html>