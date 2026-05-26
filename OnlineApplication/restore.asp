<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>


<%
if (Session("id")==Session.SessionID && Session("email")+""!="undefined" ){
Response.Redirect("view_contact.asp")
}
var email=Request.QueryString("email")+"";
if(email=="undefined"){
	email="";
}
var msg=Request.QueryString("msg")+"";
if(msg=="1"){
	msg="Your email address is already registered in our system. Press 'Continue' to reset your current password.";
}
%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta name="viewport" content="width=460, initial-scale=.78">
<!-- #include file="header-admin.inc" -->
<link href='oa.css' rel='stylesheet' type='text/css'>
<title>Password Reset</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<style type="text/css">
#nfo{
	width:400px;
	top:10px;
	position:relative;
}
fieldset{
	margin-top:70px;
}
</style>
</head>

<script  type="text/javascript" language="javascript">
function validate(){
	var e1="",e2="",err="";
	
	e1=document.getElementById("email").value=rpl(document.getElementById("email").value+"");

	if(e1==""||e1.indexOf("@")<0){
		err="You typed incorrect e-mail address. \n\n Please enter valid e-mail address. ";
	}
	

	
	
	if(err.length==0){	
	return true;
	}else{
		alert(err);
		return false;
	}
}


function rpl(str){
	str+="";
	str=str.replace(/–/g,"-");
	str=str.replace(/"/g,"\"");
	str=str.replace(/™/g,"");
	str=str.replace(/#/g,"<br>");
	str=str.replace(/\'/g,"\\'");
	str=str.replace(/\—/g,"-");
	str=str.replace(/\‘/g,"\\'");
	str=str.replace(/\’/g,"\\'");
	str=str.replace(/·/g,"|");
	str=str.replace(/•/g,"|");
	str=str.replace(//g,"|");
	str=str.replace(/“/g,"\"");
	str=str.replace(/”/g,"\"");
	str=str.replace(/&<br>145;/g,"\\'");
	str=str.replace(/&<br>146;/g,"\\'");
	str=str.replace(/à/g,"&agrave;");
	str=str.replace(/ô/g,"&ocirc;");
	str=str.replace(/é/g,"&eacute;");
return str;
}

</script>
<body style="font-family:Arial, Helvetica, sans-serif "> 
<div align="center">
<img src="../img/logo.png" width="150"><br>
<h3>Online Application<hr></h3>
</div>
<!-- #include file="ssl-js.inc" -->
<div align="center">
<div id="nfo" style="background-color:<%if(msg.length>20){%>#FFCCCC<%}else{%>#FFFFCC<%}%>;" >
 <%if(msg.length>20){%><%=msg%><%}else{%>
 <img src="img/png/16x16/info.png" width="16" height="16">To reset your password, please enter the email address you used when registering.
 <%}%>
 <br>
 New password will be sent to the registered email.
</div>
</div>
<div align="center">
  <form name="register"  action="email.asp?task=reset" method="post" onSubmit="return validate()" > 
  <fieldset><legend><img src="img/png/16x16/mail_lock.png" width="16" height="16">Password Reset</legend>
    <br><table align="center" width="300"><tr valign="middle">
      <td width="30%" align="right" >Your email</td>
      <td><input name="email" type="text" id="email" value="<%=email%>"></td>
	  </tr> 
    <tr valign="bottom"> 
      <td height="45" colspan="2" align="center" ><input name="button" type="button" onClick="javascript:history.back()" value="&nbsp;Cancel&nbsp;">
      <input name="next" type="submit" value="Continue" ></td> 
    </tr> 
</table>
</fieldset>
 </form>
 <a class="lnk2" href="javascript:history.back()">go back</a>
</div>
</body>
</html>
