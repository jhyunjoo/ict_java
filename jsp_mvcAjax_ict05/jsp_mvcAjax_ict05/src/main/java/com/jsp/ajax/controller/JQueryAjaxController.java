package com.jsp.ajax.controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.json.simple.parser.ParseException;

import com.jsp.ajax.service.SearchServiceImpl;

import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;

@WebServlet("*.jq")
public class JQueryAjaxController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public JQueryAjaxController() {
        super();
    }

 // 1단계. 웹브라우저가 전송한 HTTP 전송을 받음
 	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
 			throws ServletException, IOException {
 		action(request, response);
 	}

 	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
 			throws ServletException, IOException {
 		doGet(request, response);
 	}
 	
 	public void action(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException{
 		
		// 2단계. 클라이언트 요청 분석
		// 한글 안깨지게 처리
	    request.setCharacterEncoding("UTF-8");
	      
	    String uri = request.getRequestURI();
	    String contextPath = request.getContextPath();
	    String url = uri.substring(contextPath.length());
	    String viewPage = "";
	    
	    
	    // 첫페이지
	    // 1. dataType: 'text'인 경우
	    if(url.equals("/basic1.jq") || url.equals("/*.jq")) {
	    	System.out.println("<<< url => /basic1.jq >>>");
	    	
	    	viewPage = "/jquery/basic1.jsp";
	    }
	    
	    // 4.
	    else if(url.equals("/basic1_next.jq")){
	    	System.out.println("<<< url => /basic1_next.jq >>>");
	    	
	    	// 5.
	    	viewPage = "/jquery/basic1_next.jsp"; // 해당 결과를 콜백함수로 전달한다.
	    }
	    
	    // 2. data: 'param'인 경우 (주의 : dataType 아님) ----------------------------------
	    else if(url.equals("/basic2.jq")) {
	    	System.out.println("<<< url => /basic2.jq >>>");
	    	
	    	viewPage = "/jquery/basic2.jsp";
	    }
	    
	    // 4.
	    else if(url.equals("/basic2_next.jq")){
	    	System.out.println("<<< url => /basic2_next.jq >>>");
	    	
	    	viewPage = "/jquery/basic2_next.jsp"; // 해당 결과를 콜백함수로 전달한다.
	    }
	    
	    // 3. dataType : 'xml'인 경우----------------------------------
	    else if(url.equals("//basic3.jq")){
	    	System.out.println("<<< url => /basic3.jq >>>");
	    	
	    	viewPage = "/jquery/basic3.jsp"; // 해당 결과를 콜백함수로 전달한다.
	    }
	    
	    // 4. dataType : 'json'인 경우 => 매우 중요 ----------------------------------
	    // 1. 
	    else if(url.equals("/basic4.jq")){
	    	System.out.println("<<< url => /basic4.jq >>>");
	    	
	    	viewPage = "/jquery/basic4.jsp"; // 해당 결과를 콜백함수로 전달한다.
	    }
	    
	    // 1.
	    else if(url.equals("/basic5.jq")){
	    	System.out.println("<<< url => /basic5.jq >>>");
	    	
	    	viewPage = "/jquery/basic5.jsp"; // 해당 결과를 콜백함수로 전달한다.
	    }
	    
	    else if(url.equals("/basic5_next.jq")){
	    	System.out.println("<<< url => /basic5_next.jq >>>");
	    	
	    	String jsonInfo = request.getParameter("jsonInfo");
	    	
	    	// https://mvnrepository.com/ 접속 => json.simple 검색 => Google 선택 => 1.1.1 선택 => 
	    	//		Files - view all >  json.simple-1.1.1.jar => WEB/lib 폴더에 붙여넣기 => import
	    	// import org.json.simple.parser.JSONParser;
	    	JSONParser jsonParser = new JSONParser();
	    	
	    	try {
	    		
	    		// import org.json.simple.JSONObject;
	    		JSONObject jsonObject = (JSONObject)jsonParser.parse(jsonInfo);
	    		System.out.println("--- 회원정보 ---");
	    		
	    		// 콘솔에 출력 
	    		System.out.println("이름 : " + jsonObject.get("name"));
	    		System.out.println("전화 : " + jsonObject.get("tel"));
	    		System.out.println("주소 : " + jsonObject.get("address"));
	    		System.out.println("이메일 : " + jsonObject.get("email"));
	    		
	    		request.setAttribute("name", jsonObject.get("name"));
	    		request.setAttribute("tel", jsonObject.get("tel"));
	    		request.setAttribute("address", jsonObject.get("address"));
	    		request.setAttribute("email", jsonObject.get("name"));
	    		
	    	// import org.json.simple.parser.JSONParser;
	    	} catch(ParseException e) {
	    		e.printStackTrace();
	    	}
	    	viewPage = "/jquery/basic5_next.jsp"; // 해당 결과를 콜백함수로 전달한다.
	    }
	    
	 // ----------------------- 실시간 검색(중요) ----------------------------------
	    else if(url.equals("/search.jq")){
	    	System.out.println("<<< url => /search.jq >>>");
	    	
	    	viewPage = "/search/search.jsp"; // 해당 결과를 콜백함수로 전달한다.
	    }
	    
	    else if(url.equals("/search_next.jq")){
	    	System.out.println("<<< url => /search_next.jq >>>");
	    	
	    	SearchServiceImpl service = new SearchServiceImpl();
	    	service.searchList(request, response);
	    	viewPage = "/search/search_next.jsp"; // 해당 결과를 콜백함수로 전달한다.
	    }
	    
	   RequestDispatcher dispatcher = request.getRequestDispatcher(viewPage);
	   dispatcher.forward(request, response); // forward url은 그대로고 화면만 바뀜
 	}

}
