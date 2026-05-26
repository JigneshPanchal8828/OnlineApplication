<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<!-- #include file="header-admin.inc" -->

<%
		var objAddContact = Server.CreateObject("ADODB.Command");
		objAddContact.ActiveConnection = strConnect;
		Response.Write(Request.QueryString("task"));
		if(Request.QueryString("task")+""=="register"){
			objAddContact.CommandText = ("replace into oa_contact (oa_email, title, gender, first_name, middle_name, last_name, address_1, address_2, city, postcode, country, phone_day, phone_mob, phone_eve, nationality, dobd, dobm, doby, passno, passexp, euuk, visatype, visaexp,payment,p_other,last_entry,height,head,chest,skype,referred) values ('" + Session("email") + "','" + Request.Form("title") + "','" + Request.Form("gender") + "','" + rpl(Request.Form("first_name")) + "','" + rpl(Request.Form("middle_name")) + "','" + rpl(Request.Form("last_name")) + "','" + rpl(Request.Form("address_1")) + "','" + rpl(Request.Form("address_2")) + "','" + rpl(Request.Form("city")) + "','" + rpl(Request.Form("postcode")) + "','" + rpl(Request.Form("country")) + "','" + rpl(Request.Form("phone_day")) + "','" + rpl(Request.Form("phone_mob")) + "','" + rpl(Request.Form("phone_eve")) + "','" + rpl(Request.Form("nationality")) + "','" + Request.Form("dobd") + "','" + Request.Form("dobm") + "','" + Request.Form("doby") + "','" +  rpl(Request.Form("passno")) +  "','" + Request.Form("passd") + "/" + Request.Form("passm") + "/" + Request.Form("passy") + "','" + Request.Form("euuk") + "','" + Request.Form("visa") + "','" + Request.Form("vexd") + "/" + Request.Form("vexm") + "/" + Request.Form("vexy") +  "','"+rpl(Request.Form("fee"))+"','"+rpl(Request.Form("fee_other"))+"','" + Request.Form("entrd") + "/" + Request.Form("entrm") + "/" + Request.Form("entry") +"','"+ Request.Form("height") +"','" + Request.Form("head") +"','" + Request.Form("chest")  +"','" + rpl(Request.Form("skype"))  +"','" + rpl(Request.Form("txt_referred"))  +"');").replace(/undefined/g,"");
			
			try{
				
				objAddContact.Execute();
				
				Response.Redirect("app/?md=pd");
			}catch(e){
				try{
					objAddContact.CommandText =("update oa_contact set title = '" + rpl(Request.Form("title")) + "', gender='" + rpl(Request.Form("gender")) + "', first_name = '" + rpl(Request.Form("first_name")) + "', middle_name = '" + rpl(Request.Form("middle_name")) + "', last_name = '" + rpl(Request.Form("last_name")) + "', address_1 = '" + rpl(Request.Form("address_1")) + "', address_2 = '" + rpl(Request.Form("address_2")) + "', city = '" + rpl(Request.Form("city")) + "', postcode = '" + rpl(Request.Form("postcode")) + "', country = '" + rpl(Request.Form("country")) + "', phone_day = '" + rpl(Request.Form("phone_day")) + "', phone_mob = '" + rpl(Request.Form("phone_mob")) + "', phone_eve = '" + rpl(Request.Form("phone_eve"))  + "', nationality = '" + rpl(Request.Form("nationality"))  + "', dobd = '" + rpl(Request.Form("dobd"))  + "', dobm = '" + rpl(Request.Form("dobm")) + "', doby = '" + rpl(Request.Form("doby"))+ "', height='" + rpl(Request.Form("height")) + "', head='" + rpl(Request.Form("head")) + "', chest='" + rpl(Request.Form("chest")) +"', passno='" + rpl(Request.Form("passno")) + "', passexp='" + rpl(Request.Form("passd")) + "/" + rpl(Request.Form("passm")) + "/" + rpl(Request.Form("passy")) + "',visaexp='" + rpl(Request.Form("vexd")) + "/" + rpl(Request.Form("vexm")) + "/" + rpl(Request.Form("vexy"))  + "', payment='"+rpl(Request.Form("fee"))+"',p_other='"+rpl(Request.Form("fee_other"))+"',last_entry='"+ rpl(Request.Form("entrd")) + "/" + rpl(Request.Form("entrm")) + "/" + rpl(Request.Form("entry")) +"', visatype='"+rpl(Request.Form("visa"))+"', skype='"+ rpl(Request.Form("skype"))+"', referred='"+ rpl(Request.Form("txt_referred"))+"' where oa_email = '" + Session("email") + "'").replace(/undefined/g,"");
					objAddContact.Execute();
					
					Response.Redirect("app/?md=pd");
				}catch(e){Response.Write(" Error "+e.description);}
			}
			
}else{
	try{
		objAddContact.CommandText =("update oa_contact set questionaire = '" + rpl(Request.Form("q1")) + "|" + rpl(Request.Form("q2")) + "|" +rpl(Request.Form("q3")) + "|" +rpl(Request.Form("q4")) + "|" +rpl(Request.Form("q5")) + "|" +rpl(Request.Form("q6")) + "|" +rpl(Request.Form("q7")) + "|" +rpl(Request.Form("q8")) + "|" +rpl(Request.Form("q9")) + "|" +rpl(Request.Form("q10")) + "|" +rpl(Request.Form("q11")) + "|" +rpl(Request.Form("q12")) + "|" +rpl(Request.Form("q13")) + "|" +rpl(Request.Form("q14")) + "|" +rpl(Request.Form("q14a")) + "|" +rpl(Request.Form("q15")) + "|" +rpl(Request.Form("q15a")) + "|" +rpl(Request.Form("q16")) + "|" +"' where oa_email = '" + Session("email") + "'").replace(/undefined/g,"");
		objAddContact.Execute();
		Response.Redirect("app/?md=quest");
	}catch(e){Response.Write("Error");}
}
%>
