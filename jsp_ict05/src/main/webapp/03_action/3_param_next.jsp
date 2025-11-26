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
		// 이전 페이지로부터 값을 받아와서 변수에 담는다.
		
		String kind = request.getParameter("kind").toUpperCase();
		int review = Integer.parseInt(request.getParameter("review"));
		
		String r_kind = "";
		String r_review = "";
		
		// 파라미터 체크
		switch(kind) {
			case "R" :
				r_kind = "로맨스";
				break;
			case "A" :
				r_kind = "액션";
				break;
			case "C" :
				r_kind = "코미디";
				break;
			case "H" :
				r_kind = "호러";
				break;
			case "M" :
				r_kind = "뮤지컬";
				break;
			case "SF" :
				r_kind = "공상과학";
				break;
			default : 
				r_kind = "";
		}
		
		switch(review) {
			case 1 :
				r_review = "별로";
				break;
			case 2 :
				r_review = "그저그래요";
				break;
			case 3 :
				r_review = "보통";
				break;
			case 4 :
				r_review = "좋아요";
				break;
			case 5 :
				r_review = "매우좋아요";
				break;
			default : 
				r_review = "";
		}
	%>
	
	<!-- tr추가해서 변수의 값을 출력한다. -->
	<tr>
		<th> 장르 </th>
		<td> <%= r_kind %> </td>
	</tr>
	<tr>
		<th> 리뷰 </th>
		<td> <%= r_review %> </td>
	</tr>
</body>
</html>