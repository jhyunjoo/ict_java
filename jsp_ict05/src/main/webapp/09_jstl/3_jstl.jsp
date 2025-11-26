<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h3> JSTL(JSP Standard Tag Library) - core 태그 - if </h3>
	<br><br>

	<%--
      <c:if test="조건"  var="변수명"   [scope="범위"]>
       ..
       </c:if>
       
       if(true) {}와 동일
    --%>

	<c:if test="${true}">
		조건식이 true이므로 무조건 실행<br>
	</c:if>
	
	<c:if test="${false}">
		조건식이 false이므로 무조건 실행안함<br>
	</c:if>
	
	<!-- 쿼리스트링 
	 	  => http://localhost/jsp_ict05/09_jstl/3_jstl.jsp?name=hong&age=30&kind=soju 
      	  쿼리스트링으로 URL 실행  -->
    
    [방법1. 표현식] <br>
    <%
    	String name = request.getParameter("name");
    	int age = Integer.parseInt(request.getParameter("age"));
    	String kind = request.getParameter("kind");
    %>
    이름 : <%= name %> <br>
    나이 : <%= age %> <br>
    kind : <%= kind %> <br>
    
	<hr>	
    [방법2. if + EL] <br>
    <!-- hong 출력 -->
    <c:if test="${param.name == 'hong'}">
    	이름 : ${param.name}<br>
    </c:if>
    
    <!-- 30 출력 -->
    <c:if test="${param.age == 30}">
    	나이 : ${param.age}<br>
    </c:if>
    
    <!-- soju 출력 -->
    <c:if test="${param.kind == 'soju'}">
    	kind : ${param.kind}<br>
    </c:if>
    
    <hr>
    <!-- hong은 15세이므로 bear를 살수 없습니다.-->
    <!-- 쿼리스트링 => http://localhost/jsp_ict05/09_jstl/3_jstl.jsp?name=hong&age=15&kind=bear -->
    
    <c:if test="${param.age < 19 }">
    	${param.name}은 ${param.age}세이므로 ${param.kind}를 살 수 없습니다.
    </c:if>
    
</body>
</html>