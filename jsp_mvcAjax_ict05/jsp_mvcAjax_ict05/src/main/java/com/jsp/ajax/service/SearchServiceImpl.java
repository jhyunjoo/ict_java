package com.jsp.ajax.service;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jsp.ajax.dao.SearchDAO;
import com.jsp.ajax.dao.SearchDAOImpl;
import com.jsp.ajax.dto.SearchDTO;

public class SearchServiceImpl implements SearchService{

	@Override
	public void searchList(HttpServletRequest request, HttpServletResponse response) {
		System.out.println("서비스 - searchList()");
		
		// 3단계. 화면에서 입력받은 값을 가져온다.
		String keyword = request.getParameter("keyword");
		
		// 4단계. 싱글톤, 다형성 적용
		SearchDAO dao = SearchDAOImpl.getInstance();
		
		// 5단계. 검색처리
		List<SearchDTO> list =  dao.searchList(keyword);
		
		// 6단계. jsp에 값 전달
		request.setAttribute("list", list);
	}

}
