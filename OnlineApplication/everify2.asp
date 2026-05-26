<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="ssl-js.inc" -->

<%
if (Session("id")==Session.SessionID && Session("email")+""!="undefined" ){
Response.Redirect("view_contact.asp")
}
%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<!-- #include file="header-admin.inc" -->
<meta name="viewport" content="width=460, initial-scale=.78">
<title>Sign Up</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<link href='oa.css' rel='stylesheet' type='text/css'>
<style type="text/css">
#nfo{
	width:395px; 
	top:10px;
	position:relative;
}
fieldset{
	margin-top:70px;
}
</style>
<script  type="text/javascript" language="javascript">
function validate(){
	var e1="",e2="",err="";
	
	e1=document.getElementById("email").value=rpl(document.getElementById("email").value+"");
	e2=document.getElementById("email2").value=rpl(document.getElementById("email2").value+"");

	if(e1!=e2||e1==""||e2==""||e1.indexOf("@")<0){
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
<div align="center"><div id="nfo"><img src="img/png/16x16/info.png" width="16" height="16">We need to veryfy your e-mail address before completing application.<br>
Please provide your actual email address below.</div></div>
<div align="center">
<form name="register"  action="email2.asp?task=validate" method="post" onSubmit="return validate()"> 
<fieldset>  <legend ><img src="img/png/16x16/mail_lock.png" width="16" height="16">e-mail Verification</legend>
<br><table width="300" align="center"> 
    <tr>
      <td align="right" width="30%">Your email</td>
      <td ><input name="email" type="text" id="email" title="Please enter your email address" ></td>
	  </tr>
    <tr>
	  <td align="right" >Confirm  email</td>
	  <td><input name="email2" type="text" id="email2" title="Enter your email address (as above)" ></td>
    </tr> 
    <tr valign="bottom"> 
      <td height="45" colspan="2" align="center" ><br><input name="button" type="button" onClick="javascript:history.back()" value="&nbsp;Cancel&nbsp;"><input name="next" type="submit" value="Submit" ></td> 
    </tr> 
</table></fieldset>
</form>
 <a class="lnk2" href="javascript:history.back()">go back</a>
</div>
</body>
</html>
