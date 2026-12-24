<%@ page contentType="text/html; charset=UTF-8" %>
<%
   request.setCharacterEncoding("UTF-8");

   String userId = request.getParameter("userId");
   String userPwd = request.getParameter("userPwd");
   String userName = request.getParameter("userName");
   String gender = request.getParameter("gender");
   String[] hobby = request.getParameterValues("hobby");
   String tel1 =request.getParameter("tel1");
   String tel2 =request.getParameter("tel2");
   String tel3 =request.getParameter("tel3");
   String chk =request.getParameter("chk");
   String memo =request.getParameter("memo");
   
   memo = memo.replaceAll("\r\n","<br/>");
   
   String str = "";
   if(hobby!=null) {
	   
	   for(String temp : hobby) {
		   str += temp + " ";
	   }
   }

%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
</head>
<body>

아이디:<%=userId %><br/>
패스워드:<%=userPwd %><br/>
이름:<%=userName %><br/>
성별:<%=gender %><br/>
취미:<%=str %><br/>
전화:<%=tel1 %>-<%=tel2 %>-<%=tel3 %><br/>
동의여부:<%=chk %><br/>
메모:<%=memo %><br/>


</body>
</html>