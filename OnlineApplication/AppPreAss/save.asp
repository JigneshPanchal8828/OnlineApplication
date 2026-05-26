<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->
<%
var what=Request.Form("md")+"";
var who=Request.Form("id")+"";
var gt=Request.Form("gt")+"";

var qry="";
var con=Server.CreateObject("ADODB.Recordset");

if(what=="tc"){
	qry="update oa_login set `tc`=1 where oa_email='"+who+"';";
}

if(qry.length>10){
	con.Open(qry, strConnect);
	Response.Write(qry);
}
Response.Redirect(gt);

%>
