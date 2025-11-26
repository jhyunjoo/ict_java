<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<%
		int ival1 = Integer.parseInt(request.getParameter("input1"));
		int ival2 = Integer.parseInt(request.getParameter("input2"));
		String opr = request.getParameter("opr");
		int result = 0;
		
		switch(opr) {
			case "+" :
				result = ival1 + ival2;
				break;
			case "-" :
				result = ival1 - ival2;
				break;
			case "*" :
				result = ival1 * ival2;
				break;
			case "/" :
				result = ival1 / ival2;
				break;
			default :
				result = 0;
		}
	%>
	
	ival1 => <%= ival1 %> <br>
	ival2 => <%= ival2 %> <br>
	
	<%= ival1 + opr + ival2 + "=" + result%> 

</body>
</html>