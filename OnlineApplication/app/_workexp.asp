<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->

<%
		var objAddContact = Server.CreateObject("ADODB.Command");
		objAddContact.ActiveConnection = strConnect;
		
	try{
	objAddContact.CommandText =("update oa_contact set   wexperience='" + rpl(Request.Form("wexperience")) +"' where oa_email = '" + Session("email") + "'").replace(/undefined/g,"");
	objAddContact.Execute();
	Response.Redirect("../app/?md=emp");
	}catch(e){Response.Write("Error");}

%>