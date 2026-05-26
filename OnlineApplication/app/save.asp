<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->
<%
var what=Request.Form("md")+"";
var who=Request.Form("id")+"";
var gt=Request.Form("gt")+"";
var ip=Request.Form("remoteIP")+"";

var qry="";
var con=Server.CreateObject("ADODB.Recordset");

if(what=="tc"){
	qry="update oa_login set `tc`=1,remoteip='"+ip+"',tcaccept=now()  where oa_email='"+who+"';";
}

if(qry.length>10){
	con.Open(qry, strConnect);
}
Response.Redirect(gt);

%>
