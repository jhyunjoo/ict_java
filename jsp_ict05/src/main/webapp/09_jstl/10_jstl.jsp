<%@page import="java.sql.Date"%>
<%@page import="java.util.*"%>
<%@page import="useBean.BoardCommentDTO"%>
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
		BoardCommentDTO dto1 = new BoardCommentDTO();
		BoardCommentDTO dto2 = new BoardCommentDTO();
		
		dto1.setC_comment_num(1);
		dto1.setC_board_num(101);
		dto1.setC_writer("현주");
		dto1.setC_content("안녕하세요");
		dto1.setC_regDate(Date.valueOf("2025-07-23"));
		
		dto2.setC_comment_num(2);
		dto2.setC_board_num(101);
		dto2.setC_writer("하민");
		dto2.setC_content("반가워요");
		dto2.setC_regDate(Date.valueOf("2025-07-23"));
		
		List<BoardCommentDTO> list = new ArrayList<BoardCommentDTO>();
		
		list.add(dto1);
		list.add(dto2);
		
		request.setAttribute("commentList", list);
		
		String viewPage = "10_next.jsp";
		RequestDispatcher dispatcher = request.getRequestDispatcher(viewPage);
		dispatcher.forward(request, response);
	%>

</body>
</html>