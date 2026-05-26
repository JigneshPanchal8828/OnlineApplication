<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->
<!-- #include file="ssl-js.inc" -->
<!-- #include file="crypto.inc" -->
<%

var email=Request.QueryString("id")+"";
var pass=Request.QueryString("pin")+"";
var salt=".Ahd?r7#^_CW2Qt;";

%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>Account Activation</title>

<style type="text/css">
<!--
.style1 {color: #000033}
.style2 {
	font-size: 13px;
	font-weight: bold;
}
-->
</style>
</head>
<style type="text/css">
p{
margin:3px 0px 3px 0px;
}
ul{
margin-top:0px; margin-bottom:0px; padding-bottom:0px; padding-top:0px;
}
blockquote{
margin-top:0px; margin-bottom:0px; padding-bottom:0px; padding-top:0px;
}
td{
vertical-align:middle;
}
input[type=text]{
width:98%
}
</style>

<body style="font-family:Arial, Helvetica, sans-serif "> 
<center><div style="background-color:#FFFFCC; border:1px solid #dddddd" >
<%qry="select * from oa_login where md5(oa_email)='"+email+"' and md5(oa_password)='"+pass+"';";
var success=false;
var active=false;
con = Server.CreateObject("ADODB.Recordset")
con.Open (qry, strConnect);
if(!con.EOF){
	success=true;
	if(con.Fields("active")+""=="1"){
		active=true;
	}else{
		active=false;
		}
	email=con.Fields("oa_email")+"";
	pass=con.Fields("oa_password")+"";
}
try{con.Close();}catch(e){}
if(success&&!active){
qry="update oa_login set active=1,activatedat=now(),activateip='"+Request.ServerVariables("remote_addr")+"' where oa_email='"+email+"' and oa_password='"+pass+"' and active is NULL;";
con.Open (qry, strConnect);
try{con.Close();}catch(e){}
}else{
//qry="delete from oa_login where md5(oa_email)='"+email+"' and md5(oa_password)='"+pass+"' and active is NULL;";
//con.Open (qry, strConnect);
//try{con.Close();}catch(e){}
}
%>
 <p align="center"><%if(success&&!active){%>You have sucessfuly activated your account<%}else if(success&&active){%>Account already activated, please log in to your account.<%}else{%>Your activation ticket has expired, please register again<%}%><br>
 <br>
 <input type="button" value="Continue" onClick="document.location='<%if(success&&!active){%>../default.asp?email=<%=email%>&pass=<%=pass%>&login=1<%}else if(success&&active){%>../default.asp?login=1<%}else{%>../everify.asp<%}%>'" ></p>
 </div></center>

</body>
</html>



