package com.jsp.ajax.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

import com.jsp.ajax.dto.SearchDTO;

public class SearchDAOImpl implements SearchDAO{

	DataSource dataSource = null;
	
	static SearchDAOImpl instance = new SearchDAOImpl();
	public static SearchDAOImpl getInstance() {
		if(instance == null) {
			instance = new SearchDAOImpl();
		}
		return instance;
	}
	
	private SearchDAOImpl() {
		try {
			Context context = new InitialContext();
			dataSource = (DataSource)context.lookup("java:comp/env/jdbc/jsp_pj_ict05");
		} catch(NamingException e) {
			e.printStackTrace();
		}
	}
	@Override
	public List<SearchDTO> searchList(String keyword) {
		System.out.println("SearchDAOImpl - searchList()");
		
		Connection conn = null; // 오라클 연결
		PreparedStatement pstmt = null; // SQL 문장
		ResultSet rs = null;			// SELECT 결과
		
		List<SearchDTO> list = new ArrayList<SearchDTO>();
		try {
			conn = dataSource.getConnection();
			
			String sql = "SELECT * FROM mvc_search_tbl "
					+ "WHERE keyword LIKE '%' || ? || '%'";
			
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, keyword);
			
			rs = pstmt.executeQuery();
			
			while(rs.next()) {
				SearchDTO dto = new SearchDTO();
				
				dto.setKeyword(rs.getString("keyword"));
				
				list.add(dto);
			}
		} catch(SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				if(rs != null) rs.close();
				if(pstmt != null) pstmt.close();
				if(conn != null) conn.close();
			} catch(SQLException e) {
				e.printStackTrace();
			}
		}
		
		return list;
	}

}
