<%@page import="java.net.URLEncoder"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
   request.setCharacterEncoding("UTF-8");
   String cp = request.getContextPath();
   
   
   Cookie c = new Cookie("productName2",
		   URLEncoder.encode("세탁기", "utf-8"));
   
   c.setMaxAge(10);
   
   response.addCookie(c);
   
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
</head>
<body>

잘돌아가 세탁기<br/>

<img alt="" src="./image/세탁기.jpg"/>
<a href="shop.jsp">돌아가기</a>


</body>
</html>