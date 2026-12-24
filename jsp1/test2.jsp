<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
</head>
<body>

<form action="test2_ok.jsp" method="post">

이름: <input type="text" name="name"/><br/>
수1: <input type="text" name="su1"/><br/>
수2: <input type="text" name="su2"/><br/>
<input type="submit" value="결과"/>

</form>
<br/>
<br/>

<a href="test2_ok.jsp?su1=100&su2=200&name=%EC%88%98%EC%A7%80">Get방식</a>

</body>
</html>