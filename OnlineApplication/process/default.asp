<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!--#include file="header-admin.inc"-->
<!--#include file="ssl-js.inc"-->
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<%
Session("freeze")=true;
%>
<head>
<title>Application Sent</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<link href='../../uck.css' rel='stylesheet' type='text/css'>
<link href='../oa.css' rel='stylesheet' type='text/css'>
</head>
<body style="font-family:Arial, Helvetica, sans-serif ">
<p>&nbsp;</p>
<p align="center">Your application has been sent to UCK. <br>Please do not send the application again.<br>We will get back to you within a few business days.<br>
</p>
<p align="center"><input type="button" value="Continue" onClick="document.location='../app'"></p>
</body>
</html>

