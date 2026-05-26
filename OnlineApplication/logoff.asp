<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<%

if(Session("agent")+""=="undefined"){
Session("email")=null;
Session("id")=null;
Response.Redirect("https://da.lcuck.ac.uk/?r=logoff")

}else{
Session("email")=null;
%>
<script language="javascript">
parent.document.location="https://www.lcuck.ac.uk/view_agent.asp";
</script>
<%
}
%>
