<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->
<%
		objAddContact = Server.CreateObject("ADODB.Command");
		objAddContact.ActiveConnection = strConnect;
		objAddContact.CommandText = ("insert into oa_programme (oa_email, prog_id, mode, entry_point, starting_year) values ('" + Session("email") + "','" + Request.Form("prog_id") + "','" + Request.Form("mode") + "','" + Request.Form("entry_point") + "','" + Request.Form("starting_year") + "')");
		try{
			objAddContact.Execute;
		}catch(e){
			try{
			objAddContact.CommandText = "update oa_programme set prog_id = '" + Request.Form("prog_id") + "', mode='" + Request.Form("mode") + "', entry_point = '" + Request.Form("entry_point") + "', starting_year = '" + Request.Form("starting_year") + "' where oa_email = '" + Session("email") + "'";
			objAddContact.Execute;
			}catch(e){}
		}
		Response.Redirect("../app/?md=pc");
%>