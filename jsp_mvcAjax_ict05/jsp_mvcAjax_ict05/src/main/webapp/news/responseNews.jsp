<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <!-- lib 추가 -->
<c:set var="path" value="${pageContext.request.contextPath}"/>   <!-- path는 플젝명 -->
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<script src="${path}/resources/js/request.js"></script>

<script type="text/javascript">

// 3.
function load(url){
	// alert("load~~");
	
	// 4.
	sendRequest(loadNews_callback, url, "post", "");
}

// 6. 콜백함수 - 결과처리
function loadNews_callback(){
	let result = document.getElementById("news_result");
	
	if(httpRequest.readyState == 4){  // 4 : completed => 전체 데이터 취득 완료
		if(httpRequest.status == 200){	// 200 : 정상종료
			// 6-1. 응답결과가 html이면 responseText로 받고, xml이면 responseXML로 받는다.
			// result.innerHTML = "정상종료!!";
			result.innerHTML = httpRequest.responseText;
		} else {
			result.innerHTML = "status 상태 : " + httpRequest.status;
		}
	} else {
		result.innerHTML = "readyState 상태 : " + httpRequest.readyState;
	}
}
</script>
</head>
<body>
	<!-- 2. -->
	<h3> 오늘의 뉴스 </h3>
	
	<a onclick="load('${path}/news1.do')">[충북·세종 날씨] 낮 최고 36도 '폭염 절정'...자외선 주의</a><br>	
	<a onclick="load('${path}/news2.do')">오송참사 국정조사 공식화... 다음 달 4일 의결</a><br>	
	<a onclick="load('${path}/news3.do')">김건희 특검, 김선교·최은순 등 압수수색 ···'양평 공흥지구 의혹' 강제수사</a><br>	
	<hr>
	
	<div id="news_result">
		<!-- 결과 출력 위치 -->
	</div>

</body>
</html>