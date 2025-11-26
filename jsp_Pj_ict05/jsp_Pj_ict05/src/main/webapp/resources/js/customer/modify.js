/**
 * 
 */
// 회원가입, 수정시의 이메일 체크 => 과제

// 아이디 중복확인 버튼 클릭시
// 1. 아이디 중복확인 페이지 open
function modify_selectEmailChk(){
	if(document.inputform.hiddenUserid.value == "0"){
		alert("중복확인 해주세요!!");
		document.inputform.dobChk.focus();
		return false;
	}
}	

// 2. join.jsp - onSubmit시 - 회원가입페이지 필수 체크
function modifyCheck(){
		
	// 비밀번호 불일치 => 비밀번호가 일치하지 않습니다. => 과제
	if(!document.inputform.user_id.value){
		alert("비밀번호가 일치하지 않습니다!!");
		document.inputform.user_id.focus();
		return false;
	}
}

