<%@page import="java.sql.Connection"%>
<%@page import="com.score.ScoreDAO"%>
<%@page import="com.util.DBConn"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
   request.setCharacterEncoding("UTF-8");
   String cp = request.getContextPath();
   
   String hak = request.getParameter("hak");
   
   Connection conn = DBConn.getConnection();
   ScoreDAO dao = new ScoreDAO(conn);
   
   int result = dao.deleteData(hak);
   
   DBConn.close();
   
   response.sendRedirect("list.jsp");
   
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>