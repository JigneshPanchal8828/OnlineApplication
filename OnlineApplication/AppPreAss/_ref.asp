<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->
<%
		objAddContact = Server.CreateObject("ADODB.Command");
		objAddContact.ActiveConnection = strConnect;
		if(Request.QueryString("del")+""=="1"){
			objAddContact.CommandText = "delete from oa_referee where referee_id = '" + Request.QueryString("referee_id") + "'";
		}else{
			objAddContact.CommandText = "insert into oa_referee (oa_email, name, relationship, address_1, address_2, city, postcode, country, phone, fax, email) values ('" + Session("email") + "','" + rpl(Request.Form("name")) + "','" + rpl(Request.Form("relationship")) + "','" + rpl(Request.Form("address_1")) + "','" + rpl(Request.Form("address_2")) + "','" + rpl(Request.Form("city")) + "','" + rpl(Request.Form("postcode")) + "','" + rpl(Request.Form("country")) + "','" + rpl(Request.Form("phone")) + "','" + rpl(Request.Form("fax")) + "','" + rpl(Request.Form("email")) + "')";
		}
		try{
		objAddContact.Execute;
		Response.Redirect("../app/?md=ref");
		}catch(e){Response.Write("Error")}
		objAddContact = null;
%>