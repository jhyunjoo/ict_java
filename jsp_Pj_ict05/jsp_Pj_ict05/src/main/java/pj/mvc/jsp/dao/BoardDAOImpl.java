package pj.mvc.jsp.dao;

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

import pj.mvc.jsp.dto.BoardCommentDTO;
import pj.mvc.jsp.dto.BoardDTO;

public class BoardDAOImpl implements BoardDAO{
	
	// 커넥션 풀 객체를 보관
	DataSource dataSource = null;
	
	// 싱글톤 객체 생성
	static BoardDAOImpl instance = new BoardDAOImpl();
	public static BoardDAOImpl getInstance() {
		if(instance == null) {
			instance = new BoardDAOImpl();
		}
		return instance;
	}
	
	// 디폴트 생성자 
	// 커넥션풀(DBCP: DataBase Connection Pool 방식) - context.xml에 설정 - Resource name으로 lookup
	private BoardDAOImpl() {
		try {
			Context context = new InitialContext();
			dataSource = (DataSource)context.lookup("java:comp/env/jdbc/jsp_pj_ict05"); // 오른쪽이 Object형이기 때문에 형 맞춰서 다운캐스팅 해줘야함
		} catch(NamingException e) {
			e.printStackTrace();
		}
	}
	
	// 게시글 목록
	@Override
	public List<BoardDTO> boardList(int start, int end) {
		
		System.out.println("BoardDAOImpl - boardList()");
		
		Connection conn = null; // 오라클 연결
		PreparedStatement pstmt = null; // SQL 문장
		ResultSet rs = null;			// SELECT 결과
		
		// 1. list 생성
		List<BoardDTO> list = new ArrayList<BoardDTO>();
		try {
			conn = dataSource.getConnection();
			
			String sql = "SELECT *"
					+ "  FROM "
					+ "  	(SELECT A.*"
					+ "	 	    	, rownum AS rn"
					+ "  		FROM "
					+ "           (SELECT * FROM mvc_board_tbl"
					+ "				WHERE b_show = 'Y' "	// 삭제안된 것만 조회
					+ " 			  ORDER BY b_num DESC) A"
					+ " 	)"
					+ " WHERE rn BETWEEN ? AND ?";
			
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, start);
			pstmt.setInt(2, end);
			
			rs = pstmt.executeQuery();
			
			// 데이터가 존재하면 
			while(rs.next()) {
				// 2. dto 생성
				BoardDTO dto = new BoardDTO();
				
				// 3. dto에 1건의 rs게시글 정보를 담는다.
				dto.setB_num(rs.getInt("b_num"));
				dto.setB_title(rs.getString("b_title"));
				dto.setB_content(rs.getString("b_content"));
				dto.setB_writer(rs.getString("b_writer"));
				dto.setB_password(rs.getString("b_password"));
				dto.setB_readCnt(rs.getInt("b_readCnt"));
				dto.setB_regDate(rs.getDate("b_regDate"));
				dto.setB_comment_count(rs.getInt("b_comment_count"));
				
				// 4. list에 dto를 추가한다. 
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
		// 4. list를 리턴
		return list;
	}

	// 게시글 갯수 구하기
	@Override
	public int boardCnt() {
		System.out.println("BoardDAOImpl - boardCnt()");
		
		Connection conn = null; // 오라클 연결
		PreparedStatement pstmt = null; // SQL 문장
		ResultSet rs = null;			// SELECT 결과
		int total = 0;
		
		try {
			conn = dataSource.getConnection();
			
			String sql = "SELECT count(*) AS cnt FROM mvc_board_tbl";
			
			pstmt = conn.prepareStatement(sql);

			rs = pstmt.executeQuery();
			
			// 데이터가 존재하면 
			if(rs.next()) {		// 반복문아니고 한건만 가져올때는 while X if O
				total = rs.getInt("cnt");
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
		// 4.리턴
		return total;

	}

	// 조회수 증가
	@Override
	public void plusReadCnt(int board_num) {
		System.out.println("BoardDAOImpl - boardCnt()");
		
		Connection conn = null; // 오라클 연결
		PreparedStatement pstmt = null; // SQL 문장
		
		try {
			conn = dataSource.getConnection();
			
			String sql = "UPDATE mvc_board_tbl "
					+ " 	SET b_readCnt = b_readCnt + 1"
					+ "  WHERE b_num = ?";
			
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, board_num);

			pstmt.executeUpdate();
		} catch(SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				if(pstmt != null) pstmt.close();
				if(conn != null) conn.close();
			} catch(SQLException e) {
				e.printStackTrace();
			}
		}
	}

	// 게시글 상세 처리
	@Override
	public BoardDTO getBoardDetail(int board_num) {
		System.out.println("BoardDAOImpl - getBoardDetail()");
		
		// 1. DTO 생성
		BoardDTO dto = new BoardDTO();
		
		Connection conn = null; // 오라클 연결
		PreparedStatement pstmt = null; // SQL 문장
		ResultSet rs = null;			// SELECT 결과
		
		try {
			conn = dataSource.getConnection();
			
			String sql = "SELECT * FROM mvc_board_tbl"
					+ "  WHERE b_num = ?";
			
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, board_num);
			rs = pstmt.executeQuery();
			
			// 데이터가 존재하면 
			// 2. dto의 setter에 결과를 담는다.
			// 3. dto에 1건의 rs 게시글 결과를 담는다.
			if(rs.next()) {		// 반복문아니고 한건만 가져올때는 while X if O
				dto.setB_num(rs.getInt("b_num"));
				dto.setB_title(rs.getString("b_title"));
				dto.setB_content(rs.getString("b_content"));
				dto.setB_writer(rs.getString("b_writer"));
				dto.setB_password(rs.getString("b_password"));
				dto.setB_readCnt(rs.getInt("b_readCnt"));
				dto.setB_regDate(rs.getDate("b_regDate"));
				dto.setB_comment_count(rs.getInt("b_comment_count"));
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
		// 4. dto를 리턴한다.
		return dto;

	}


	// [게시글 수정삭제 버튼] 클릭시 - 비밀번호 인증처리
	@Override
	public int password_chk(int num, String password) {
		
		Connection conn = null; // 오라클 연결
		PreparedStatement pstmt = null; // SQL 문장
		ResultSet rs = null;			// SELECT 결과
		
		int selectCnt = 0;
		
		try {
			conn = dataSource.getConnection();
			
			String sql = "SELECT count(*) AS cnt FROM mvc_board_tbl"
					+ "  WHERE b_num = ?"
					+ "  AND b_password = ?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, num);
			pstmt.setString(2, password);
			
			rs = pstmt.executeQuery();
			
			if(rs.next()) {
				selectCnt = rs.getInt("cnt"); // 컬럼명에는 "" 붙인다.
			}
		} catch (SQLException e) {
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
		return selectCnt;
	}

	// 게시글 수정처리
	@Override
	public void updateBoard(BoardDTO dto) {
		Connection conn = null; // 오라클 연결
		PreparedStatement pstmt = null; // SQL 문장
		
		
		try {
			conn = dataSource.getConnection();
			
			String sql = "UPDATE mvc_board_tbl"
					+ "   SET b_password = ?"
					+ "   	 , b_title = ?"
					+ "   	 , b_content = ?"
					+ " WHERE b_num = ?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, dto.getB_password());
			pstmt.setString(2, dto.getB_title());
			pstmt.setString(3, dto.getB_content());
			pstmt.setInt(4, dto.getB_num());
			
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				if(pstmt != null) pstmt.close();
				if(conn != null) conn.close();
			} catch(SQLException e) {
				e.printStackTrace();
			}
		}

	}

	// 게시글 삭제처리
	@Override
	public void deleteBoard(int board_num) {
		Connection conn = null; // 오라클 연결
		PreparedStatement pstmt = null; // SQL 문장
		
		try {
			conn = dataSource.getConnection();
			
			String sql = "UPDATE mvc_board_tbl "
					+ "	SET b_show = 'N' "
					+ " where b_num = ? ";
			
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, board_num);

			
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				if(pstmt != null) pstmt.close();
				if(conn != null) conn.close();
			} catch(SQLException e) {
				e.printStackTrace();
			}
		}
	}

	// 게시글 작성 처리
	@Override
	public void insertBoard(BoardDTO dto) {
		
		Connection conn = null; // 오라클 연결
		PreparedStatement pstmt = null; // SQL 문장
		
		try {
			conn = dataSource.getConnection();
			String sql = "INSERT INTO mvc_board_tbl(b_num, b_title, b_content, b_writer, b_password, b_readCnt, b_regDate, b_comment_count)"
					+ "		VALUES(SELECT NVL(MAX(b_num)+1,1) FROM mvc_board_tbl, ?, ?, ?, ?, 0, sysdate, 0)";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, dto.getB_title());
			pstmt.setString(2, dto.getB_content());
			pstmt.setString(3, dto.getB_writer());
			pstmt.setString(4, dto.getB_password());
			
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				if(pstmt != null) pstmt.close();
				if(conn != null) conn.close();
			} catch(SQLException e) {
				e.printStackTrace();
			}
		}
	}

	// 댓글 작성 처리
	@Override
	public void insertComment(BoardCommentDTO dto) {
		
		Connection conn = null; // 오라클 연결
		PreparedStatement pstmt = null; // SQL 문장
		
		try {
			conn = dataSource.getConnection();
			String sql = "INSERT INTO mvc_comment_tbl(c_comment_num, c_board_num, c_writer, c_content, c_regDate) "
					+ " VALUES((SELECT NVL(MAX(c_comment_num)+1, 1) FROM mvc_comment_tbl), ?, ?, ?, sysdate)";
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, dto.getC_board_num());
			pstmt.setString(2, dto.getC_writer());
			pstmt.setString(3, dto.getC_content());
			
			pstmt.executeUpdate();
			
			String sql1 = " UPDATE MVC_BOARD_TBL "
					+ "   SET B_COMMENT_COUNT = B_COMMENT_COUNT + 1"
					+ "  WHERE B_NUM = ?";
			pstmt = conn.prepareStatement(sql1);
			pstmt.setInt(1, dto.getC_board_num());
			
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			try {
				if(pstmt != null) pstmt.close();
				if(conn != null) conn.close();
			} catch(SQLException e) {
				e.printStackTrace();
			}
		}
	}

	// 댓글 목록
	@Override
	public List<BoardCommentDTO> commentList(int board_num) {
		System.out.println("BoardDAOImpl - boardList()");
		
		Connection conn = null; // 오라클 연결
		PreparedStatement pstmt = null; // SQL 문장
		ResultSet rs = null;			// SELECT 결과
		
		// 1. list 생성
		List<BoardCommentDTO> list = new ArrayList<BoardCommentDTO>();
		try {
			conn = dataSource.getConnection();
			
			String sql = "SELECT *"
					+ "  FROM "
					+ "  	(SELECT A.*"
					+ "	 	    	, rownum AS rn"
					+ "  		FROM "
					+ "           (SELECT * "
					+ "					FROM  mvc_comment_tbl c,"
					+ "						  MVC_BOARD_TBL b"
					+ "					WHERE b.b_num = c.C_BOARD_NUM"
					+ "					  AND b_num = ?"
					+ " 			  ORDER BY c_comment_num DESC) A"
					+ " 	)"
					+ " ORDER BY rn DESC";
			
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, board_num);
			
			rs = pstmt.executeQuery();
			
			// 데이터가 존재하면 
			while(rs.next()) {
				// 2. dto 생성
				BoardCommentDTO dto = new BoardCommentDTO();
				
				// 3. dto에 1건의 rs게시글 정보를 담는다.
				dto.setC_comment_num(rs.getInt("rn"));
				dto.setC_board_num(rs.getInt("c_board_num"));
				dto.setC_writer(rs.getString("c_writer"));
				dto.setC_content(rs.getString("c_content"));
				dto.setC_regDate(rs.getDate("c_regDate"));
				
				// 4. list에 dto를 추가한다. 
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
		// 4. list를 리턴
		return list;
	}
// -----------------------------------------------------------------------------------------------	
	// 댓글 갯수
	
	public int commentCnt() {
			System.out.println("BoardDAOImpl - commentCnt()");
			
			Connection conn = null; // 오라클 연결
			PreparedStatement pstmt = null; // SQL 문장
			ResultSet rs = null;			// SELECT 결과
			int total = 0;
			
			try {
				conn = dataSource.getConnection();
				
				String sql = "SELECT b_comment_count AS cnt FROM mvc_board_tbl";
				
				pstmt = conn.prepareStatement(sql);

				rs = pstmt.executeQuery();
				
				// 데이터가 존재하면 
				if(rs.next()) {		// 반복문아니고 한건만 가져올때는 while X if O
					total = rs.getInt("cnt");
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
			// 4.리턴
			return total;

		}
}
