<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
   request.setCharacterEncoding("UTF-8");
   String cp = request.getContextPath();
   
   //JSP에서는 XML처럼 사용자 정의 태그를 만들어 사용할수있는데
   //이런 사용자 정의 태그를 커스텀 태그라고 한다.
   //이중에 자주 사용하는 것을 표준으로 만들어 배포해 놓은것을 
   //JSTL(JSP Standard Tag Library)라고 한다.
   //taglib prefix="c"는 CORE의 약자
   
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
</head>
<body>

<form action="" method="post">
수:<input type="text" name="su"/><br/>
<input type="submit" value="결과"/>
</form>
<br/>

<c:if test="${!empty param.su }">

   <c:if test="${param.su % 2 ==0 }">
       ${param.su }는 짝수<br/>
   </c:if>
   <c:if test="${param.su % 2 == 1 }">
       ${param.su }는 홀수<br/>
   </c:if>    
</c:if>

<br/><br/>


<table border="1" cellpadding="0" cellspacing="0">

<tr>
<c:forEach var="i" begin="1" end="9" step="1">
<tr align="center">
   <c:forEach var="j" begin="1" end="9" step="1">
   <td width="50">${i*j }</td>
   </c:forEach>
</tr>
</c:forEach>

</table>


</body>
</html>