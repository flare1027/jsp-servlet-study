<%@page import="java.net.URLEncoder"%>
<%@page import="java.net.URLDecoder"%>
<%@page import="com.util.DBConn"%>
<%@page import="com.board.BoardDAO"%>
<%@page import="java.sql.Connection"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
   request.setCharacterEncoding("UTF-8");
   String cp = request.getContextPath();
%>

<jsp:useBean id="dto" class="com.board.BoardDTO" scope="page"/>
<jsp:setProperty property="*" name="dto"/>

<%
   String pageNum = request.getParameter("pageNum");

//검색--------------------------------------------------------
	String searchKey = request.getParameter("searchKey");
	   String searchValue = request.getParameter("searchValue");
	   
	   if(searchValue!= null){
		   
		   //넘어온 값이 get 방식이라면 반드시 인코딩, 디코딩을 한다.
		   if(request.getMethod().equalsIgnoreCase("GET")){
			   searchValue = URLDecoder.decode(searchValue, "UTF-8");
		   }
		   
	   }else{
		   searchKey = "subject";
		   searchValue = "";
		   
	   }
	 //검색--------------------------------------------------------

   Connection conn = DBConn.getConnection();
   BoardDAO dao = new BoardDAO(conn);
   
   dao.updateData(dto);
   
   String param = "";
     if(searchValue!=null && searchValue.equals("")){
	   
	   param = "&searchKey=" + searchKey;
	   param+= "&searchValue=" + URLEncoder.encode(searchValue, "UTF-8");
	   
   }
   
   DBConn.close();
   
   response.sendRedirect("list.jsp?pageNum=" + pageNum + param);

%>
