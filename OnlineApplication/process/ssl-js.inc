<%
if (Request.ServerVariables("HTTPS")+"" == "off" ){
	Response.Redirect("https://" + Request.ServerVariables("HTTP_HOST") + Request.ServerVariables("URL"));
}%>
<%
if (Session("id") == Session.SessionID){
var objConn = Server.CreateObject("ADODB.Recordset");
		strSource = "select * from oa_contact where oa_email = '" + Session("email") + "'";
		objConn.Open( strSource, strConnect);
if(!objConn.EOF){
		gname=objConn.Fields("first_name") + " " + objConn.Fields("last_name");
	}else{
		gname="";
	}
%>
<div id="sys" style='background-image:url(../img/bcg.png);'>Welcome <b><%=gname%></b><br><a class='lnk2' href="logoff.asp?r=logoff">Log off</a></div>
<%}%>