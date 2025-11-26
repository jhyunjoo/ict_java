<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>내장객체 - request 객체(매우 중요)</title>
</head>
<body>
	<h3> 내장객체 - request 객체 </h3>
	<h3> 계산기 </h3>
	<hr>
	
	<form method="post" action="2_calc_next.jsp">
		<input type="text" name="input1" size="10px">
		<select name="opr">
			<option> + </option>
			<option> - </option>
			<option> * </option>
			<option> / </option>
		</select>
		<input type="text" name="input2" size="10px">
		<input type="submit" value="실행">
	</form>
	
</body>
</html>