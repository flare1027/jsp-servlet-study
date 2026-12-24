<%@ page contentType="text/html; charset=UTF-8" %>
<%
   request.setCharacterEncoding("UTF-8");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>

<style type="text/css">

body {
     font-size: 10pt;
}

.itemBtn{
  font-size: 10pt;
  color: rgb(0,0,0);
  background-color: rgb(240,240,240);
  width: 30pt;

}

.btn{
  font-size: 10pt;
  color: rgb(0,0,0);
  background-color: rgb(240,240,240);
}

.itemList{
  font-size: 10pt;
  width: 100pt;


}

</style>

<script type="text/javascript">

 function itemAdd(){
	 
	 var f = document.myForm;
	 var leftItem = f.leftItem;
	 
	 leftItem[0] = new Option('윤예진','윤예진');
	 leftItem[1] = new Option('배수지','배수지');
	 leftItem[2] = new Option('몽쉘이','몽쉘이');
	 leftItem[3] = new Option('유현아','유현아');
	 leftItem[4] = new Option('평택댁','평택댁');
	 leftItem[5] = new Option('김민정','김민정');
	 leftItem[6] = new Option('강동원','강동원');
	 
 }
 
 function itemMove(val){
	 
	 var f = document.myForm;
	 var source,target;
	 if (val=="left") {
		 source = f.rightItem;
		 target = f.leftItem;
	 }else{
		 source = f.leftItem;
		 target = f.rightItem;
	 }
	 
	 var = n;
	 n = target.legnth;
	 
	 for(i=source.legnth-1;i>=0;i++){
		 
		 if(source.options[i].selected) {
			 target[n++] = 
				 new Option(source.options[i].text,source.options[i].value);
			 source[i] = null;
			 
		 }
		 
	 }
 }

 function sendIt(){
		
		var f = document.myForm;
		
		if(f.rightItem.length==0){
			alert("쪽지를 보낼사람을 선택하세요")
			f.leftItem.focus();
			return;
		}
		if(!f.msg.value){
			alert("메세지를 입력하세요")
			f.msg.focus();
			return;
		}
		
		
		//받는사람 자동선택
		for(i=0;i<f.rightItem.length;i++){
			f.rightItem[i].selected=true;
			//f.rightItem.options[i].selected=true;
		}
		
		f.submit();
		
	}
 
</script>


</head>
<body onload="itemAdd();">

<form action="listTest_ok.jsp" method="post" name="myForm">

<table border="0" style="font-size: 10pt;">
<tr>
   <td width="150">전체리스트</td>
   <td width="70">&nbsp;</td>
   <td width="150">받는사람</td>
</tr>

<tr align="center">
    <td width="150">
      <select name="leftItem" multiple="multiple" size="7"
      class="itemList">
        <!-- option value="배수지">배수지</option> -->
      
      </select>
      </td>
      <td width="70">
           <input type="button" class="itemBtn" value="&gt;" 
           onclick="itemMove('right');"><br/>
           <input type="button" class="itemBtn" value="&lt;"
           onclick="itemMove('left');"><br/>
      </td>
      <td width="150">
           <select name="rightItem" multiple="multiple" size="7">
            </select>
      </td>
 </tr>
 
 <tr>
     <td colspan="3">
        <br/>메세지<br/>
        <textarea rows="5" cols="42" name="msg"></textarea>
      </td>
 </tr>
        
  
 <tr>
     <td colspan="3" align="center">
     <input type="button" class="btn" value="쪽지보내기"/><br/>
     </td>
 </tr>
 
 </table>
 


</form>

</body>
</html>