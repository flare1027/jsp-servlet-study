<%@ page contentType="text/html; charset=UTF-8" %>
<%
   request.setCharacterEncoding("UTF-8");

   session.removeAttribute("userId"); //변수내용을 삭제(suzi)
   session.invalidate(); //세션의 모든것을 초기화 
   
   response.sendRedirect("login.jsp");


%>
