<%@page import="java.net.URLDecoder"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
   request.setCharacterEncoding("UTF-8");
   String cp = request.getContextPath();
   
   Cookie[] c = request.getCookies();
   
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
</head>
<body>

<table border="1" width="400" cellpadding="0" cellspacing="0">
<tr>

   <th>상품명</th>
   <th>가 격 </th>
</tr>
<tr>
    <td><a href="pro1.jsp">냉장고</a></td>
    <td>1000</td>
</tr>
<tr>
    <td><a href="pro2.jsp">세탁기</a></td>
    <td>1000</td>
</tr>
<tr>
    <td><a href="pro3.jsp">LCDTV</a></td>
    <td>1000</td>
</tr>
</table>

<hr align="left" width="400" color="red"/>

<h2>오늘 본 상품 목록</h2>

<%
if(c!=null){
	
	for(int i=c.length-1;i>=0;i--){
		
		if(c[i].getName().indexOf("productName")!=-1){
%>
  
  <img src="./image/<%=URLDecoder.decode(c[i].getValue(),"UTF-8") %>.jpg"
   width="100" height="100"/>
  	<br/>
<%
	
			
		}
		
	}
}

%>



</body>
</html>