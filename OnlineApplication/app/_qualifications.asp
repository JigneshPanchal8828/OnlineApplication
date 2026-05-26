<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->
<%
	strDateFrom = Request.Form("from_year") + "-" + Request.Form("from_month") + "-" + Request.Form("from_day")
	strDateTo = Request.Form("to_year") + "-" + Request.Form("to_month") + "-" + Request.Form("to_day")
		var objAddContact = Server.CreateObject("ADODB.Command");
		objAddContact.ActiveConnection = strConnect;
		if(Request.QueryString("del")+""=="1"){
			objAddContact.CommandText = ("delete from oa_qualifications where qualification_id = '" + Request.QueryString("qid") + "'");
		}else{
			objAddContact.CommandText = ("insert into oa_qualifications (educational_id, oa_email, type_other, name, grade, year, exam_type) values ('" + Request.Form("educational_id") + "','" + Session("email") + "','" + rpl(Request.Form("type_other")) + "','" + rpl(Request.Form("name")) + "','" + rpl(Request.Form("grade")) + "','" + rpl(Request.Form("year")) + "','" + rpl(Request.Form("exam_type")) + "')");
		}
try{
	objAddContact.Execute();
	Response.Redirect("../app/?md=qal");
}catch(e){
	Response.Write("Error");
}
%>