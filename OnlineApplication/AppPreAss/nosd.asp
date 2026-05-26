<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->

<%
		var objAddContact = Server.CreateObject("ADODB.Command");
		objAddContact.ActiveConnection = strConnect;
		
	try{
	objAddContact.CommandText =("update oa_contact set   photofile='000.gif' where oa_email = '" + Session("email") + "'").replace(/undefined/g,"");
	objAddContact.Execute();
	Response.Redirect("../app/?md=doc");
	}catch(e){Response.Write("Error");}

%>