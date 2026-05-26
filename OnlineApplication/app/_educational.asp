<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->
<%
	if(Request.Form("grade")+""!="undefined"&&Request.Form("grade")+""!=""){
		Response.Redirect("_qualifications.asp?exam_type="+Request.Form("exam_type")+"&educational_id="+Request.Form("educational_id")+"&type_other="+Request.Form("type_other")+"&name="+Request.Form("name")+"&grade="+Request.Form("grade")+"&year="+Request.Form("year"));
	}
	fd=((Request.Form("from_day")+"").length==1)? "0"+Request.Form("from_day") : Request.Form("from_day")+"";
	fm=((Request.Form("from_month")+"").length==1)? "0"+Request.Form("from_month") : Request.Form("from_month")+"";
	td=((Request.Form("to_day")+"").length==1)? "0"+Request.Form("to_day") : Request.Form("to_day")+"";
	tm=((Request.Form("to_month")+"").length==1)? "0"+Request.Form("to_month") : Request.Form("to_month")+"";
	strDateFrom = fd+ "-"+ fm+ "-" + Request.Form("from_year");
	strDateTo = td+ "-"+ tm+ "-" + Request.Form("to_year");
	objAddContact = Server.CreateObject("ADODB.Recordset");		
	var qry="select * from oa_educational where oa_email='"+Session("email")+"';";
	objAddContact.Open(qry,strConnect);
	if(objAddContact.EOF){
			objAddContact.Close();
			qry = "insert into oa_educational (oa_email, school_name, address_1, address_2, city, county, postcode, country, mode, from_date, to_date,pprogramme) values ('" + Session("email") + "','" + rpl(Request.Form("school_name")+"") + "','" + rpl(Request.Form("address_1")+"") + "','" + rpl(Request.Form("address_2")+"") + "','" + rpl(Request.Form("city")+"") + "','" + rpl(Request.Form("county")+"") + "','" + rpl(Request.Form("postcode")+"") + "','" + rpl(Request.Form("country")+"") + "','" + rpl(Request.Form("mode")+"") + "','" + strDateFrom + "','" + strDateTo + "','" + rpl(Request.Form("programme")+"") +"' )"
			Response.Write(qry);
			objAddContact.Open(qry,strConnect);
	}else{
			qry = "update oa_educational set school_name='" + rpl(Request.Form("school_name")+"") + "',address_1='" + rpl(Request.Form("address_1")+"") + "',address_2='" + rpl(Request.Form("address_2")+"") + "',city='" + rpl(Request.Form("city")+"") + "',county='" + rpl(Request.Form("county")+"") + "', postcode='" + rpl(Request.Form("postcode")+"") + "',country='" + rpl(Request.Form("country")+"") + "',mode='" + rpl(Request.Form("mode")+"") + "',from_date='" + strDateFrom + "',to_date='" + strDateTo + "',pprogramme='" + rpl(Request.Form("programme")+"") +"' where oa_email='"+Session("email")+"'"
			Response.Write(qry);
			objAddContact.Close();
			objAddContact.Open(qry,strConnect);
	}
	objAddContact = null;
	Response.Redirect("../app/?md=edu")
%>