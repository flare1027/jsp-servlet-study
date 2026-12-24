<%@page import="com.hw.ScoreDTO"%>
<%@page import="com.hw.ScoreDAO"%>
<%@page import="java.util.List"%>
<%@page import="com.util.DBConn"%>
<%@page import="java.sql.Connection"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();

	Connection conn = DBConn.getConnection();
	ScoreDAO dao = new ScoreDAO(conn);
	
	List<ScoreDTO> lists = dao.getLists();

	DBConn.close();	

%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>네이버</title>

<style type="text/css">
a {
	cursor: hand;
	color: #000000;
	text-decoration: none;
	font-size: 9pt;
	line-height: 150%;
}

a:hover, a:active {
	font-size: 9pt;
	color: #F28011;
	text-decoration: underline;
}

body {
	font-size: 10pt;
}

td{
	font-size: 10pt;
}

.btn{
	font-size: 10pt;
	background: #e6e6e6;
}

</style>

</head>
<body>
<br/><br/>

<table width="700" cellpadding="0" cellspacing="3" align="center"
bgcolor="#e4e4e4">
<tr height="50">
	<td bgcolor="#ffffff" style="padding-left: 10px;">
	<b>네이버 아이디 리스트 화면 </b>
	</td>
</tr>
</table>
<br/>

<table width="650" cellpadding="0" cellspacing="3" align="center">
<tr height="35">
	<td align="right">
	<input type="button" class="btn" value="가입하기"
	onclick="javascript:location.href='<%=cp%>/hw/reg.jsp';"/>
	</td>
</tr>
</table>

<table width="650" cellpadding="0" cellspacing="1" align="center"
bgcolor="#cccccc">

<tr height="30">
	<td align="center" bgcolor="#e6e6e6" width="80">아이디</td>
	<td align="center" bgcolor="#e6e6e6" width="80">비번</td>
	<td align="center" bgcolor="#e6e6e6" width="60">이름</td>
	<td align="center" bgcolor="#e6e6e6" width="60">생일</td>
	<td align="center" bgcolor="#e6e6e6" width="60">성별</td>
	<td align="center" bgcolor="#e6e6e6" width="60">전화번호</td>
	<td align="center" bgcolor="#e6e6e6" width="130">수정</td>
</tr>

<%for(ScoreDTO dto : lists){ %>
<tr height="30">
	<td align="center" bgcolor="#ffffff"><%=dto.getId() %></td>
	<td align="center" bgcolor="#ffffff"><%=dto.getPwd() %></td>
	<td align="center" bgcolor="#ffffff"><%=dto.getName() %></td>
	<td align="center" bgcolor="#ffffff"><%=dto.getBirth() %></td>
	<td align="center" bgcolor="#ffffff"><%=dto.getGender() %></td>
	<td align="center" bgcolor="#ffffff"><%=dto.getPhone() %></td>
	<td align="center" bgcolor="#ffffff">
	<a href="<%=cp%>/score/update.jsp?id=<%=dto.getId() %>">수정</a>
	<a href="<%=cp%>/score/delete_ok.jsp?id=<%=dto.getId() %>">삭제</a>
	</td>		
</tr>
<%} %>



</table>




</body>
</html>




