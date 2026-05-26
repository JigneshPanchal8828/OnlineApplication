<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->
<%
	strDateFrom = Request.QueryString("from_year") + "-" + Request.QueryString("from_month") + "-" + Request.QueryString("from_day")
	strDateTo = Request.QueryString("to_year") + "-" + Request.QueryString("to_month") + "-" + Request.QueryString("to_day")
		var objAddContact = Server.CreateObject("ADODB.Command");
		objAddContact.ActiveConnection = strConnect;
		if(Request.QueryString("del")+""=="1"){
			objAddContact.CommandText = ("delete from oa_qualifications where qualification_id = '" + Request.QueryString("qid") + "'");
		}else{
			objAddContact.CommandText = ("insert into oa_qualifications (educational_id, oa_email, type_other, name, grade, year, exam_type) values ('" + Request.QueryString("educational_id") + "','" + Session("email") + "','" + rpl(Request.QueryString("type_other")) + "','" + rpl(Request.QueryString("name")) + "','" + rpl(Request.QueryString("grade")) + "','" + rpl(Request.QueryString("year")) + "','" + rpl(Request.QueryString("exam_type")) + "')");
		}
try{
	objAddContact.Execute();
	Response.Redirect("../app/?md=qal");
}catch(e){
	Response.Write("Error");
}
%>