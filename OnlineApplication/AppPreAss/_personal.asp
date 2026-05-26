<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->

<%
		var objAddContact = Server.CreateObject("ADODB.Command");
		objAddContact.ActiveConnection = strConnect;
		
	objAddContact.CommandText =("update oa_contact set ps1 = '" + rpl(Request.Form("ps1")) + "', ps2='" + rpl(Request.Form("ps2")) + "', ps3 = '" + rpl(Request.Form("ps3")) + "', ps4 = '" + rpl(Request.Form("ps4")) + "', criminal='"+rpl(Request.Form("ps5"))+"', disablility='"+rpl(Request.Form("ps6"))+"' where oa_email = '" + Session("email") + "'").replace(/undefined/g,"");
	try{
	objAddContact.Execute();
	Response.Redirect("../app/?md=st");
	}catch(e){Response.Write("Error");}
%>