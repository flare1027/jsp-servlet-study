<%@page import="com.hw.ScoreDTO"%>
<%@page import="com.hw.ScoreDAO"%>
<%@page import="com.util.DBConn"%>
<%@page import="java.sql.Connection"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
	request.setCharacterEncoding("UTF-8");
	String cp = request.getContextPath();
	
	String hak = request.getParameter("id");
	
	Connection conn = DBConn.getConnection();
	ScoreDAO dao = new ScoreDAO(conn);
	
	ScoreDTO dto = dao.getReadData(id);
	
	DBConn.close();
	
	if(dto==null){
		response.sendRedirect("list.jsp");
	}

%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>정보 수정</title>

<script type="text/javascript">

	function sendIt(){
		
		var f = document.myForm;		
		/*
		if(!f.hak.value){
			
			alert("학번을 입력하세요!");
			f.hak.focus();
			return;
			
		}
		
        if(!f.name.value){
			
			alert("이름을 입력하세요!");
			f.name.focus();
			return;
			
		}
		*/
		f.action = "<%=cp%>/hw/update_ok.jsp";
		f.submit();	
		
	}

</script>

<style type="text/css">

body {
	font-size: 10pt;
}

td{
	font-size: 10pt;
}

.txtField{
	font-size: 10pt;
	border: 1px solid;
}

.btn{
	font-size: 10pt;
	background: #e6e6e6;
}

</style>

</head>
<body>

<br/><br/>

<table width="500" cellpadding="0" cellspacing="3" align="center"
bgcolor="#e4e4e4">
<tr height="50">
	<td bgcolor="#ffffff" style="padding-left: 10px;">
	<b>성적수정 입력화면</b>
	</td>
</tr>
</table>

<br/>

<form action="" method="post" name="myForm">

<table width="500" cellpadding="0" cellspacing="0" align="center">

<tr height="2"><td colspan="2" bgcolor="#cccccc"></td></tr>
<tr height="30">
	<td align="center" width="100" bgcolor="#e6e6e6">아이디</td>
	<td style="padding-left: 5px;">
	<%=dto.getId() %>
	</td>
</tr>

<tr height="2"><td colspan="2" bgcolor="#cccccc"></td></tr>
<tr height="30">
	<td align="center" width="100" bgcolor="#e6e6e6">비밀번호</td>
	<td style="padding-left: 5px;">
	<input type="text" name="pwd" value="<%=dto.getPwd() %>" size="20" maxlength="10" class="txtField"/>
	</td>
</tr>

<tr height="2"><td colspan="2" bgcolor="#cccccc"></td></tr>
<tr height="30">
	<td align="center" width="100" bgcolor="#e6e6e6">이름</td>
	<td style="padding-left: 5px;">
	<input type="text" name="name" value="<%=dto.getName() %>" size="20" maxlength="3" class="txtField"/>
	</td>
</tr>

<tr height="2"><td colspan="2" bgcolor="#cccccc"></td></tr>
<tr height="30">
	<td align="center" width="100" bgcolor="#e6e6e6">생일</td>
	<td style="padding-left: 5px;">
	<input type="text" name="birth" value="<%=dto.getBirth() %>" size="20" maxlength="3" class="txtField"/>
	</td>
</tr>

<tr height="2"><td colspan="2" bgcolor="#cccccc"></td></tr>
<tr height="30">
	<td align="center" width="100" bgcolor="#e6e6e6">성별</td>
	<td style="padding-left: 5px;">
	<input type="text" name="gender" value="<%=dto.getGender() %>" size="20" maxlength="3" class="txtField"/>
	</td>
</tr>
<tr height="2"><td colspan="2" bgcolor="#cccccc"></td></tr>

<tr height="35">
	<td align="center" colspan="2">
	
	<input type="hidden" name="id" value="<%=dto.getId()%>"/>
	
	<input type="button" class="btn" value=" 수정완료 " 
	onclick="sendIt();"/>
	
	<input type="button" class="btn" value=" 수정취소 "
	onclick="javascript:location.href='<%=cp%>/hw/list.jsp';"/>

</table>


</form>






</body>
</html>




