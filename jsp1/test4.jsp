<%@ page contentType="text/html; charset=UTF-8" %>
<%
   request.setCharacterEncoding("UTF-8");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>

<script type="text/javascript">

 function sendIt() {
	 
	 var f = document.myForm;
	 
	 if(!f.userId.value) {
		 alert("아이디를 입력하세요!!");
		 f.userId.focus();
		 return;
	 }
	 
	 if(!f.userPwd.value){
		 alert("패스워드를 입력하세요!!");
		 f.userPwd.focus();
		 return;
	 }
	 
	 
	 alert("회원가입성공!!");
	 
	 f.submit();
	 
 }
 
//크롬
 
 function onlyNum(){
	 if(event.keyCode<48 || event.ketCode>57) {
		 event.returnValue==false;
	 }
 }
 
 function hangul(){
	 if(event.keyCode<12592 || event.ketCode>12687) {
		 event.returnValue==false;
	 }
 }

</script>


</head>
<body>

<form action="test4_ok.jsp" method="post" name="myForm">

아이디: <input type="text" name="userId"/><br/>
패스워드: <input type="password" name="userPwd"/><br/>
이름: <input type="text" name="userName" onkeypress="hangul();"/><br/>
성별: <input type="radio" name="gender" checked="checked" value="M">남자
<input type="radio" name="gender" value="F">여자<br/>
전화:
<select name="tel1">
     <option value="">선택</option>
     <option value=""010">010</option>
     <option value=""011">011</option>
     <option value=""070">070</option>

</select>
<input type="text" name="tel2" onkeypress="onlyNum();"/>-
<input type="text" name="tel3" onkeypress="onlyNum();"/><br/>


취미:<br/>
<input type="checkbox" name="hobby" value="독서">독서<br/>
<input type="checkbox" name="hobby" value="여행">여행<br/>
<input type="checkbox" name="hobby" value="클래식감상">클래식감상<br/>
<input type="checkbox" name="hobby" value="게임">게임<br/>
<input type="checkbox" name="hobby" value="영화">영화<br/><br/>


동의합니까? <input type="checkbox" name="chk" value="y"/><br/>
메모:<br/>
<textarea rows="5" cols="20" name="memo"></textarea><br/><br/>
<input type="button" value="회원가입" onclick="sendIt();"/>
<input type="reset" value="다시입력"/>
<input type="button" value="취소"/>

</form>


</body>
</html>