<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->
<!-- #include file="ssl-js.inc" -->
<!-- #include file="crypto.inc" --> 
<%
var salt=".Ahd?r7#^_CW2Qt;";
var task=Request.QueryString("task")+"";
var email=(Request.Form("email")+"").toLowerCase().replace(/ /g,'');
var found=false;
var con3=Server.CreateObject("ADODB.Recordset");
con3.Open("select * from oa_login where oa_email=Lower(trim('"+email+"'));",strConnect);
if(!con3.EOF){
Response.Write("Found email in DB<br>");
if(con3.Fields("active")+""=="1"){found=true;}else{found=true;if(task!="reset")task="activate";}
con3.Close();
}else{
Response.Write("Not found email in DB<br>");
}



var pin=hex_md5(Math.random()+"").substring(0,6);

cpin=hex_md5(pin);
cemail=hex_md5(email);
var message="";
%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>Validate Email</title>

<link href='oa.css' rel='stylesheet' type='text/css'>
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
<script  type="text/javascript" language="javascript">
function validate(){
	var e1="",e2="",err="";
	
	e1=document.getElementById("email").value=document.getElementById("email").value;
	e2=document.getElementById("email2").value=document.getElementById("email2").value;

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
<div id="nfo"  align="center">
<%if(found||task=="validate"){%>
<%if(found&&task!="activate"){%>
<img src="img/png/16x16/mail_receive.png" width="16" height="16">We have sent you
<%if(task=="reset"){%> new password <%}else if(task=="validate"){%> verification email<%}%> to <b><%=email%></b>.<br>
   Please check your inbox and follow instruction in the  message.<%}else{%>
   <img src="img/png/24x24/warning.png" style="margin-bottom:-8px " width="24" height="24">Please <u>Activate</u> your account using link provided in our automated message.<br>
   Please check your inbox and follow instruction in the  message.<%}%><%}else{%>
   <img src="img/png/16x16/block.png">We could not find provided email address (<%=email%>) Please provide email address registered in Online Application or <a href="https://www.lcuck.ac.uk/oa/everify.asp" title="Register with UCK Online Application" target="_self">register first</a>.<br>
   Please try again or different email.<%}%>
  <br>
   <br><input type="button" value="Continue" onClick="document.location='default.asp<%if(found){%>?email=<%=email%><%}%>'" >
 </div>



</body>
</html>

<%
Response.Write(task+"<br/>");

try{
strConnect = "Driver={MySQL ODBC 8.0 Unicode Driver}; Server=localhost; Database=dev1; UID=webmaster; PWD=JcHjG67YW4MF; Option=3";
con = Server.CreateObject("ADODB.Recordset");
  	
sender="no-reply@lcuck.ac.uk";
subject="The London College ";
subject+=(task=="reset")? " - password reset" : (task=="validate")? " - verification email" : "";




to=email;
to=to.replace(/ /g,"+");

if(to>"" && to!="undefined"){

}else{
	to=Request.Form("email")+"";
	to=to.replace(/ /g,"+");
}


if(task=="validate"){

qry="select * from oa_login where oa_email=Lower(trim('"+to+"'));" ;
con.Open (qry, strConnect);
if(!con.EOF){
	if(con.Fields("active")+""=="null"){Response.Redirect("email2.asp?task=activate");}else{con.Close();Response.Redirect("restore.asp?msg=1&email="+to);}

}else{
Response.Write("not found in DB<br>");
}

message="";
if(con.Fields("fname")+""=="null" && con.Fields("lname")+""=="null"){
message+="<p>Dear "+con.Fields("fname")+" "+con.Fields("lname")+"</p>";
}

message+="<p>An account has been set up for you on the London College, UCK Online Application.</p>";
message+="<p>Prior to use Online Application you must activate your account. Please click following link (or copy link to your web browser address bar)<br><a href='https://www.lcuck.ac.uk/oa/activate?id="+cemail+"&pin="+cpin+"'>https://www.lcuck.ac.uk/oa/activate?id="+cemail+"&pin="+cpin+"</a></p>";
message+="<p>Your account details:<br><br><u>Username(Email):</u><b> "+to+"</b><br><u>Password:</u><b> "+pin+"</b></p>";
message+="<p>After activation you can continue with your Online Application account using email/password combination provided above.</p>";
message+="<p>Click the following link to navigate to the Online Application login page: <a href='https://www.lcuck.ac.uk/oa/'>https://www.lcuck.ac.uk/oa/</a>";
message+="<p>THIS IS AN AUTOMATED EMAIL. PLEASE DO NOT REPLY TO THIS EMAIL.</p>"
message+="<p>If you have further problems, please contact admissions@lcuck.ac.uk</p>";
qry="insert into oa_login (oa_email,oa_password,timestip) values (Lower(trim('"+email+"')) ,'"+pin+"','"+Request.ServerVariables("remote_addr")+"')";

try{con.Close();}catch(e){}
con.Open (qry, strConnect);
Response.Write("inserted to DB<br>");
}else if(task=="reset"){
qry="select * from dev1.oa_login where oa_email=Lower(trim('"+email+"')) and oa_login.`active`=1;";
try{con.Close();}catch(e){}
con.Open (qry, strConnect);
if(!con.EOF){
message="<p>You have requested your UCK Online Application password reset. Please find bellow your new password.</p>";
message+="<p>Your accout details:<br><br><u>Username(Email):</u><b> "+to+"</b><br><u>Password:</u><b> "+pin+"</b></p>";
message+="<p>Click the following link to navigate to the Online Application login page: <a href='https://www.lcuck.ac.uk/oa/'>https://www.lcuck.ac.uk/oa/</a>";
message+="<p>THIS IS AN AUTOMATED EMAIL. PLEASE DO NOT REPLY TO THIS EMAIL.</p>"
message+="<p>If you have further problems, please contact admissions@lcuck.ac.uk</p>";
qry="update oa_login set oa_password='"+pin+"' where oa_email=Lower(trim('"+email+"')) ;";
try{con.Close();}catch(e){}
con.Open (qry, strConnect);
}else{
message="";
}
}
}catch(e){
Response.Write("Error: "+e.description);
}
///
Response.Write("message ready 0");
try{
cdoSendUsingMethod  = "http://schemas.microsoft.com/cdo/configuration/sendusing";
cdoSendUsingPort  = 2;
cdoSMTPServer     = "http://schemas.microsoft.com/cdo/configuration/smtpserver";
cdoSMTPServerPort = "http://schemas.microsoft.com/cdo/configuration/smtpserverport";
cdoSMTPConnectionTimeout  = "http://schemas.microsoft.com/cdo/configuration/smtpconnectiontimeout";
cdoSMTPAuthenticate    = "http://schemas.microsoft.com/cdo/configuration/smtpauthenticate";
cdoBasic                  = 1;
cdoSendUserName           = "http://schemas.microsoft.com/cdo/configuration/sendusername";
cdoSendPassword           = "http://schemas.microsoft.com/cdo/configuration/sendpassword";





// Get a handle on the config object and it's fields
objConfig = Server.CreateObject("CDO.Configuration");
objConfig.Fields.Item(cdoSendUsingMethod) = cdoSendUsingPort;
objConfig.Fields.Item(cdoSMTPServer)      = "127.0.0.1";
objConfig.Fields.Item(cdoSMTPServerPort)  = 125;
objConfig.Fields.Item(cdoSMTPConnectionTimeout) = 100;
objConfig.Fields.Item(cdoSMTPAuthenticate)      = cdoBasic;
objConfig.Fields.Item(cdoSendUserName)          = "no-reply@lcuck.ac.uk";
objConfig.Fields.Item(cdoSendPassword)          = "Uck2015#";
objConfig.Fields.Update();

// Set config fields we care about

objMessage = Server.CreateObject("CDO.Message");

objMessage.Configuration = objConfig;
objMessage.To       = to;
objMessage.Bcc		= "online.application@lcuck.ac.uk";
objMessage.From     = sender;
objMessage.Subject  = subject;
objMessage.HTMLBody  = "<html><body style='font-family:Arial, Helvetica, sans-serif; font-size:90%'"+message+"</body></html>";


	if(message!=""){objMessage.Send();}else{Response.Write("No message");}
}catch(e){
	Response.Write("Message can not be sent<br>"+e.desription);
}
%>


