<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>


<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta name="viewport" content="width=460, initial-scale=.78">
<title>Online Application - Log In</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<!-- #include file="header-admin.inc" -->
<link href='oa.css' rel='stylesheet' type='text/css'>

<style type="text/css">
#nfo{
width:400px;
top:50px;
position:relative;
}
fieldset{
	margin-top:70px;
}
</style>

</head>


<%
	if(Session("agent")+""!="undefined"&&Session("agent")+""!="null"){
		Session("email")=(Request.QueryString("email")+"").toLowerCase().replace(/ /g,'');
	}
if (Session("id")==Session.SessionID && Session("email")+""!="undefined"&&Session("email")+""!="" ){
	objConn = Server.CreateObject("ADODB.Recordset");

	strSource = "select * from oa_login where oa_email = '" + Session("email") + "';";
	objConn.Open(strSource, strConnect);
	if(!objConn.EOF){
		if(objConn.Fields("response")+""=="False"){
			Response.Redirect("process");
		}else{
			Response.Redirect("app");
		}
	}
	
	//Response.Redirect("app");
}

var r = Request.QueryString("r")+"";
var eml = Request.QueryString("email")+"";
var pss = Request.QueryString("pass")+"";
if(eml=="undefined") eml="";
if(pss=="undefined") pss="";
var active=1;
%>
<body style="font-family:Arial, Helvetica, sans-serif ">
<div align="center">
<img src="img/logo.png" width="150"><br>
<h3>Online Application<hr></h3>
</div>
<!-- #include file="ssl-js.inc" -->
<%
var task=Request.QueryString("task")+"";
var email=Request.Form("email")+"";
var pass=Request.Form("password")+"";
email=email.replace("'","").replace("\"","").replace("=","");
pass=pass.replace("'","").replace("\"","").replace("=","");

try{
if(task=="login"){

	Session("email")=null;
	objConn = Server.CreateObject("ADODB.Recordset");
	strSource = "select count(oa_email) from oa_login where oa_email = '" +email+ "' and oa_password=\"" + pass + "\" and active=1;";
	objConn.Open (strSource, strConnect);
	intCount = parseInt(objConn.Fields("count(oa_email)")+"",10);
	objConn.Close;
	objAgent= Server.CreateObject("ADODB.Recordset")
	strSource = "select * from oa_login where oa_email = '" + email + "' and oa_password = '" + pass + "'";
	objConn.Open (strSource, strConnect);
	if(!objConn.EOF){if(objConn.Fields("active")+""=="1"){active=1}else{active=0}}
	Session("frmemail")=(Request.QueryString("email")+"").substring(0,(Request.QueryString("email")+"").indexOf(":")-1)
	
	strSource = "select * from oa_agent where email = '" + Session("frmemail") + "' and pass = '" + Request.QueryString("pass") + "'";
	objAgent.Open (strSource, strConnect);
	
		
	if (intCount < 1) {
			objConn2 = Server.CreateObject("ADODB.Recordset")
			strSource = "select count(oa_email) from oa_login where oa_email = '" + email +"';";
			objConn2.Open (strSource, strConnect);
			intCount2 = parseInt(objConn2.Fields("count(oa_email)")+"",10)
			if(intCount2>0 ){
				//Response.Redirect("restore.asp?email=" + email)
			}
		
		
		
		Session("email")="undefined";
		Session("id")="undefined";
		
		%><center>
		<div id="nfo" style="background-color:#FFCCCC; z-index:3"><%if(active==0){%>
		  <u><img src="img/png/24x24/warning.png" style="margin-bottom:-8px;" width="24" height="24">Activate</u> your account using link provided in our automated message.<br>
		  Please check your inbox and follow instruction in the message.<%}else{%>
		  
		  <img src="img/png/16x16/block.png" width="16" height="16">Sorry but that email/password combination is <b>not valid</b>. <br>
		  <li> <a href="restore.asp?email=<%=Request.Form("email")%>">Click here</a> if you forgotten your password.</li><%}%>
</div></center>

		
		<%
		
		
		}else{
		Session("email")="";
		Session("id")="";
		
		Session("email") = email + "";
		Session("id") = Session.SessionID;
		// Agent section
		
		if((objConn.Fields("response")+"").indexOf("Accepted")>=0 || (objConn.Fields("response")+"").indexOf("Finished")>=0 || (objConn.Fields("response")+"").indexOf("False")>=0 || (objConn.Fields("response")+"").indexOf("UTC")>=0 ){
		Session("freeze")=true
		}else{
		Session("freeze")=false
		}
		
		if((objConn.Fields("response")+"").indexOf("UTC")<=0&&(objConn.Fields("response")+"")!="False") {
		Response.Redirect("app/") 
		}else if((objConn.Fields("response")+"")=="False"){
		Session("freeze")=true;
		Response.Redirect("process/")
		}else{
		Response.Redirect("../../oa_response.asp?email=" + email)
		}}
		
		if (!objAgent.EOF){ 
			Session("email") = email + "";
			Session("id") = Session.SessionID;
			Session("agent")= email + "";
			Session("pass")= objAgent.Fields("pass") + "";
			Response.Redirect("agent");
		}else{
		Session("agent")="undefined";
		}
		
		objConn.Close;
}
}catch(e){
		%><center>
		<div id="nfo" style="background-color:#FFCCCC; z-index:3">
		  <img src="img/png/16x16/block.png" width="16" height="16">Sorry but that email/password combination is <b>not valid</b>. <br>
</div></center>
		<%
		}

%>

<%if(r!="oa"){  

var msg=Request.QueryString("msg")+"";
if(msg=="undefined"&&active==1){%>
<div align="center">


<% if(Request.QueryString("r")+""=="exp"){%>
<div id="nfo"><img src="img/png/16x16/block.png" width="16" height="16">It seems that the session has expired. Please log in again.</div>
<%}else if(Request.QueryString("r")+""=="logoff"){%>

<div id="nfo"><img src="img/png/16x16/info.png" width="16" height="16">You have been successfully logged out. </div>
<br>
<br>
<br><br><input type="button" value="Exit" onClick="document.location='https://da.lcuck.ac.uk/'"> <input type="button" value="Log In" onClick="document.location='?login=1'">
<% }else{ %> 
<%if(Request.QueryString("login")+""!='1'){%>

<!--<div>Note: If You don't receive any email, check your spam folder once registered and click on the activation link provided.</div>-->
<div id="nfo" ><img src="img/png/16x16/info.png" width="16" height="16"><span style="font-size:110%; font-weight: bold;">To apply online you must <a href="everify.asp">register</a> first. </span></div>
<%}%>
<div id="nfo"><span style="font-size:110% "><img src="img/png/16x16/info.png" width="16" height="16">  <strong>
   If you are already registered <a href="?login=1">click here</a> to log in.</strong></span></div>
   <%}%>   
</div>
<br>
<%}else if(msg=="1"){%>
<p align="center"><b>Registration successful!</b><br />Please login now to continue</p>
<%}else if(msg=="2"){%>
<p align="center">Your application has been sent to UCK. Please do not send the application again. We will get back to you within a few business days.</p>
<%}else if(msg=="3"){%>
<p class="header">Track Applications</p>
   <p>Track Applications </p>
   <p>Summary of UCK admissions tracking procedures:</p>
   <p>Agent who intends to use our online admissions tracking procedures&nbsp;will be issued with user name&nbsp;(current agent's email address) and an authorised&nbsp;Password which will be used by the agent to enable him/her to access&nbsp;our&nbsp;admissions tracking system&nbsp;. To be able to track your student applications you need to execute the following: </p>
   <blockquote>
   <p>1) Enter both your&nbsp;User name (your current registered email) and authorised password correctly and press the &quot;SUBMIT&quot; button to logon to track your student applications. <br>
   2) Once you had logged in&nbsp;you will be able to view &amp; print an update for each individual applicant. <br>
   3) Should you wish to view or print your Authorised Certificate as an approved agent you will need to click on &ldquo;Download Certificate&rdquo; . </p>
   </blockquote>
   <p>We hope that the above procedure will expedite your student admissions procedures and save you time. Kindly note that the above procedure will only be activated if your individual student's deposit has been received.</p>
   <p>UCK Admissions Team </p>

<%}}else{%>
<p align="center"><b>Please Log-in to UCK on-line application</b></p> 
<%
}
%>
<div align="center">
<%if(Request.QueryString("login")+""=='1'||Request.QueryString("r")+""=="exp"){%>
<form action='?task=login' method='post' name='login' id='login' >
<fieldset>
<legend><img src="img/png/16x16/lock.png" width="16" height="16">Please log in</legend>
<br><table width="300px" align="center"><tr>
<td width="80" align="right"><strong>Email: </strong></td>
<td width="220" align="left"><input  name='email' type='text' id='email' value="<%=eml%>"></td></tr><tr>
<td align="right"><strong>Password: </strong></td>
<td align="left"><input name='password'   type='password' id='password' value="<%=pss%>"></td></tr> 
<tr valign="bottom"><td height="45" colspan="2" align="center"><input type='submit' name='Submit' value='Log In' id="submitx">&nbsp;
 <!--input type="reset" name="Reset" value="Reset"> reset button confusing students-->
  </td>
</tr>
</table>
</fieldset>
<div style="margin:10px; "><a href="everify.asp" class="lnk2"><img src="img/png/16x16/user.png" width="16" height="16"></a><a href="everify.asp" class="lnk2">Register</a>&nbsp;&nbsp;|&nbsp;&nbsp;<a href="restore.asp" class="lnk2"><img src="img/png/16x16/mail_lock.png" width="16" height="16">Forgotten Password?</a> | <a class="lnk2" href="javascript:history.back()">go back</a></div>
</form>
<%}%>
</div>
</body>
</html>
<%if(pss!=""&&eml!=""){%>
<script language="javascript">
document.getElementById("submitx").click();
</script>
<%}%>
<input type="hidden" value="<%=Session("frmemail")%>">
