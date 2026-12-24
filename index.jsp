<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
   request.setCharacterEncoding("UTF-8");
   String cp = request.getContextPath();
   
   //CustomInfo info = (CustomInfo)session.getAttribute("customInfo");
   
   
%>
   
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>

<script type="text/javascript">

//var userAgent = navigator.userAgent; //모질라 창 확인 
//alert(userAgent); 

var smartPhones = [
	'iphone','android','ipod','windows ce','blackberry','nokia',
	'webos','opera mini','sonyericsson','opera mobi'
	
]

for(var i in smartPhones){
	
	if(navigator.userAgent.toLowerCase()
			.match(new RegExp(smartPhones[i]))){
		
		//alert("어머~ 너 핸드폰으로 접속했구나!");
		//document.location = 'https://m.naver.com';
	}
}


</script>

</head>
<body>

<c:choose>
   <c:when test="${empty sessionScope.customInfo.userId }">
      <b>로그인하면 새로운 세상이 보인다</b><br/><br/>
   </c:when>
   <c:otherwise>
   ${sessionScope.customInfo.userName }님 반가워요..<br/><br/>
   </c:otherwise>
</c:choose>

<c:choose>
   <c:when test="${empty sessionScope.customInfo.userId }">
      1.성적처리(JSP)<br/>
      2.게시판(JSP)<br/>
      3.방명록(JSP)<br/>
      4.성적처리(Servlet)<br/>
   </c:when>
   <c:otherwise>
      1. <a href="<%=cp%>/score/list.jsp">성적처리(JSP)</a><br/>
      2. <a href="<%=cp%>/board/list.jsp">게시판(JSP)</a><br/>
      3. <a href="<%=cp%>/guest/guest.jsp">방명록(JSP)</a><br/>
      4. <a href="<%=cp%>/score/list.jsp">성적처리(servlet)</a><br/>
   </c:otherwise>
</c:choose>
      5. <a href="<%=cp%>/sbbs/list.do">게시판(servlet)</a><br/>
<br/><br/>

<c:choose>
   <c:when test="${empty sessionScope.customInfo.userId }">
      <a href="<%=cp %>/join/created.do">회원가입</a><br/>
      <a href="<%=cp %>/join/login.do">로그인</a><br/>
   </c:when>
   <c:otherwise>
       <a href="<%=cp %>/member/updated.jsp">정보수정</a><br/>
        <a href="<%=cp %>/join/logout.do">로그아웃</a><br/>
   </c:otherwise>
</c:choose>




</body>
</html>