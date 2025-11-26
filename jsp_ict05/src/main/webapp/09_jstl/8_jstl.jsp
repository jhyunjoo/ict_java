<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="useBean.BookDTO"%>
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
		// BookDTO에 2명의 정보를 추가하고, list에 담아 출력하기
		
		// 작은 바구니(dto) 생성 => 개별
		BookDTO dto1 = new BookDTO();
		BookDTO dto2 = new BookDTO();
		
		dto1.setBookId(101);
		dto1.setTitle("화요일");
		dto1.setAuthor("불");
		dto1.setPublisher("요일");
		dto1.setPrice(20000);
		dto1.setPubdate("2025-07-22");
		
		dto2.setBookId(102);
		dto2.setTitle("곰돌이");
		dto2.setAuthor("곰씨");
		dto2.setPublisher("꿀단지");
		dto2.setPrice(95000);
		dto2.setPubdate("2025-07-22");
		
		// 큰 바구니(Arraylist 즉 전체회원정보) 생성 후 작은밥구니(개별) 추가
		List<BookDTO> list = new ArrayList<BookDTO>();
		
		list.add(dto1);
		list.add(dto2);
		
		// jsp 페이지로 값 전달 - key => bookList
		request.setAttribute("bookList", list);
		
		// RequestDispatcher로 forward
		String viewPage = "8_next.jsp";
		RequestDispatcher dispatcher = request.getRequestDispatcher(viewPage);
		dispatcher.forward(request, response);
	%>

</body>
</html>