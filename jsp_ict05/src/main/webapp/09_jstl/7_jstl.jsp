<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Date"%>
<%@page import="useBean.MemberInfo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>forEach - 매우 중요</title>
</head>
<body>

	<%
		// MemberInfo에 2명의 정보를 추가하고, list에 담아 출력하기
		
		// 작은 바구니(dto) 생성 => 개별
		MemberInfo hyun = new MemberInfo();
		MemberInfo min = new MemberInfo();
		
		// setter
		hyun.setId("hyun");
		hyun.setPassword("1101");
		hyun.setName("현주");
		hyun.setAddress("서울시");
		hyun.setEmail("hyun@email.com");
		hyun.setRegisterDate(new Date());
		
		min.setId("min");
		min.setPassword("9999");
		min.setName("하민");
		min.setAddress("아스테룸");
		min.setEmail("min@email.com");
		min.setRegisterDate(new Date());
		
		// 큰 바구니(Arraylist 즉 전체회원정보) 생성 후 작은밥구니(개별) 추가
		List<MemberInfo> list = new ArrayList<MemberInfo>();
		list.add(hyun);
		list.add(min);
		
		// jsp 페이지로 값 전달 - key => memberList
		request.setAttribute("memberList", list);
		
		// RequestDispatcher로 forward
		String viewPage = "7_next.jsp";
		RequestDispatcher dispatcher = request.getRequestDispatcher(viewPage);
		dispatcher.forward(request, response);
	%>

</body>
</html>