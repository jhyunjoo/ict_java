-- SYSTEM_05 관리자 계정은 (SYSTEM/비밀번호 oracle)로 연결
-- SYSTEM 계정에서 계정 생성

-- 1. 사용자 계정생성 : madong 계정생성 .. 1,2,3번
-- create user <계정이름> identified by <계정암호> default tablespace users;
create user jsp_pj_ict05 identified by tiger default tablespace users; 
-- User madong이(가) 생성되었습니다.

-- 2. 사용자 권한 부여
-- grant [시스템 권한] to [계정];
grant connect, resource, create VIEW TO jsp_pj_ict05;

-- 3. 락 해제
-- alter user <계정이름> account unlock;
alter user jsp_pj_ict05 account unlock;
-- User SCOTT_05이(가) 변경되었습니다.

//////////////////////////////////////////////////////

-- 7. 테이블 생성
-- jsp_pj_ict05 계정에서 작업
-- 회원정보 테이블
DROP TABLE mvc_customer_tbl  CASCADE CONSTRAINTS;
CREATE TABLE mvc_customer_tbl(
    user_id         VARCHAR2(20)    PRIMARY KEY,   	   -- ID
	user_password   VARCHAR2(20)    NOT NULL,          -- 비밀번호
	user_name   	VARCHAR2(50)    NOT NULL,          -- 이름
	user_birthday   DATE            NOT NULL,          -- 생년월일    
	user_address    VARCHAR2(50)    NOT NULL,          -- 주소
	user_hp         VARCHAR2(13),                      -- 핸드폰      
	user_email      VARCHAR2(50)    NOT NULL,          -- 이메일
	user_regdate    TIMESTAMP       DEFAULT sysdate    -- 가입일
); 

/* 왼쪽 스키마 새로고침하면 테이블 목록이 보인다. */
SELECT * FROM mvc_customer_tbl;

///////////////////////////////////////////////////////
-- jsp_pj_ict05 계정에서 작업
-- 게시판 테이블
DROP TABLE mvc_board_tbl CASCADE CONSTRAINTS;

CREATE TABLE mvc_board_tbl(
	b_num  NUMBER(7) PRIMARY KEY,     -- 글번호
	b_title varchar2(50) NOT NULL,    -- 글제목
	b_content clob NOT NULL,	      -- 글내용
	b_writer varchar2(30) NOT NULL,   -- 작성자
	b_password varchar2(30) NOT NULL, -- 수정,삭제용 비밀번호
	b_readCnt NUMBER(6) DEFAULT 0,    -- 조회수
	b_regDate DATE  DEFAULT sysdate,  -- 작성일
	b_comment_count NUMBER(6) DEFAULT 0 -- 댓글갯수
);

SELECT * FROM mvc_board_tbl
 ORDER BY b_num DESC;

-- 게시글 입력(다건) => DECLARE ~ END 까지 블록잡아서 실행
DECLARE -- 선언문
	i   NUMBER := 1; -- 변수 i에 1을 대입
BEGIN 
	WHILE i<=991 LOOP
		INSERT INTO mvc_board_tbl(b_num, b_title, b_content, b_writer, b_password, b_readCnt, b_regDate, b_comment_count)
		VALUES(i, '글제목'||i, '글내용'||i, '작성자'||i, '1234', 0, sysdate, 0);
		i := i+1;
	END LOOP;
END;
COMMIT;

SELECT count(*) AS cnt FROM mvc_board_tbl; -- 991건

-- 게시글 목록
SELECT * 
  FROM 
  	(SELECT A.*
	 , rownum AS rn
  		FROM (SELECT * FROM mvc_board_tbl
 			  ORDER BY b_num DESC) A
 	)
 WHERE rn BETWEEN 21 AND 30; -- 1p => rn 1~10
 
 -- 조회수
 UPDATE mvc_board_tbl 
 	SET b_readCnt = b_readCnt + 1
  WHERE b_num = 991;
 COMMIT;
 
 -- 게시글 상세페이지
 SELECT * FROM mvc_board_tbl
  WHERE b_num = 991;
 
 -- 게시글 수정삭제 버튼 클릭시 - 비밀번호 인증처리
SELECT count(*) FROM mvc_board_tbl
  WHERE b_num = 991
  AND b_password = 1234;
  
-- 게시글 수정
UPDATE mvc_board_tbl
   SET b_password = '12345'
   	 , b_title = '글제목991_u'
   	 , b_content = '글내용991_u'
 WHERE b_num = 991;
COMMIT;
 
-- 게시글 삭제
DELETE FROM mvc_board_tbl
 WHERE b_num = 991;
 
 ---------- comment_tbl 테이블 -----------------------
 ----------- [ 댓글 ] ------------------------------

-- 게시판 댓글테이블
DROP TABLE mvc_comment_tbl  CASCADE CONSTRAINTS;
CREATE TABLE mvc_comment_tbl(  
    c_comment_num     NUMBER(7)  PRIMARY KEY,      -- PK, 댓글 일련번호
   c_board_num       NUMBER(7)  REFERENCES   mvc_board_tbl(b_num),   -- FK, 게시글 번호
    c_writer          VARCHAR2(30)  NOT NULL,       -- 작성자
    c_content         CLOB  NOT NULL,              -- 글내용
   c_regDate         Date  DEFAULT sysdate       -- 등록일
);

SELECT * FROM mvc_comment_tbl;
 -- 댓글 작성페이지
INSERT INTO mvc_comment_tbl(c_comment_num, c_board_num, c_writer, c_content, c_regDate)
 VALUES((SELECT NVL(MAX(c_comment_num)+1, 1) FROM mvc_comment_tbl), 991, '작성자1', '글내용1', sysdate);
COMMIT;  

 ----------scott_ict05계정에서 작업
 -------Ajax mvc_search_tbl 테이블
 DROP TABLE mvc_search_tbl CASCADE CONSTRAINTS;
 CREATE TABLE mvc_search_tbl()