<%@ page contentType="text/html; charset=UTF-8" %>

<%
   //post 방식에서 한글 깨짐 방지
   request.setCharacterEncoding("UTF-8");
/*
String s1 = request.getParameter("su1");
String s2 = request.getParameter("su2");

int sum=0;

int n1= Integer.parseInt(s1);
int n2= Integer.parseInt(s2);

sum = n1+n2;
*/

 String name = request.getParameter("name");
 int su1 = Integer.parseInt(request.getParameter("su1"));
 int su2 = Integer.parseInt(request.getParameter("su2"));
 
 int sum = su1+su2;
 
%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
</head>
<body>

이름: <%=name %><br/>
결과: <%=su1%>+ <%=su2 %>=<%=sum %>


</body>
</html>