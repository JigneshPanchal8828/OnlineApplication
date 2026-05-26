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
<div style='position:absolute; width:200px; right:0px;  z-index:2; text-align:center;  font-size:80%; top:0px;  margin:0px; padding:0px 2px 1px 2px; border:1px solid #AAAAAA; background-image:url(../img/bcg.png); background-repeat:repeat; '>Welcome <b><%=gname%></b><br><a class='lnk2' href="../logoff.asp?r=logoff">Log off</a></div>
<%}%>