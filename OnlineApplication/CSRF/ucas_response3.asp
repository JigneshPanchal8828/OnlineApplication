<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>
<%
ro=Request.QueryString("readonly")+"";
ro=(ro!="undefined"&&ro!="")? true : false;
%>
<!--#include file="crypto.inc"-->
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<title>Student Response Form (Conditional)</title>

<style type="text/css">
th{text-align:left;vertical-align:top;font-size:80%}td{text-align:left;font-size:80%}
body{font-size:90%}
.style4 {color: #FF0000; padding-top:5px; margin-top:5px}
</style>
</head>
<link href="../oa.css" rel="stylesheet" type="text/css">
<body style="font-family:Arial, Helvetica, sans-serif; font-size:90%">
<%
strConnect = "Driver={MySQL ODBC 8.0 Unicode Driver}; Server=localhost; Database=dev1; UID=webmaster; PWD=JcHjG67YW4MF; Option=3";
con = Server.CreateObject("ADODB.Recordset");
con3 = Server.CreateObject("ADODB.Recordset");
var who=Request.QueryString("id")+"";
if(Request.QueryString("select")+""=="-1"){
	con3 = Server.CreateObject("ADODB.Recordset");
	var out="Conditional|Canceled ";
	qry="update ucas_progress set response='"+out+"',date='"+new Date()+"', sponsor='' where md5(oa_email)='"+who+"';";
	con3.Open (qry, strConnect);
	qry="update ucas_login set response='"+out+"', sponsor='' where md5(oa_email)='"+who+"';";
	con3.Open (qry, strConnect);
	
	%>
	<div align="center"><img src="../../logo_bar.gif" width="136" height="64"></div>
	<div align="center" name="form1" method="get" action="" style="font-size:90%; border:1px solid #999999; background-color:#FFFFEE; padding:10px; margin:20px ">
  Thank you for your application
  <p>
    <input id="submit1" type="button" name="submit1" value="Continue"  onClick="document.location='http://www.lcuck.ac.uk'"  >
  </p>
</div>
	<%
}else{
	initials=new Array("","Mr.", "Mrs.","Ms", "Miss", "Dr","Prof");
	months=new Array("January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December");
	qry="select * from ucas_login, ucas_contact, programmeindex,awards,  ucas_programme, ucas_progress where ucas_login.oa_email=ucas_contact.oa_email and ucas_programme.oa_email=ucas_contact.oa_email and programmeindex.prog_id=ucas_programme.prog_id and ucas_login.oa_email=ucas_progress.oa_email and programmeindex.p_award_id=awards.award_id and md5(ucas_contact.oa_email)='" + who +"' ;";
	con.Open (qry, strConnect);
	var pass=Request.QueryString("pin")+"";  	
	d=new Date();
	var date=months[d.getUTCMonth()]+" "+d.getUTCDate()+", "+d.getUTCFullYear();
	
if(!con.EOF&&pass==hex_md5(con.Fields("oa_password")+"")){// last one temporary
Response.Write(con.Fields("response")+"");
		pin=hex_md5(con.Fields("oa_password")+"");
		jacs=con.Fields("prog_jacs")+"";
		lastn=con.Fields("last_name");firstn=con.Fields("first_name");adr1=con.Fields("address_1");adr2=con.Fields("address_2")+"";email=con.Fields("oa_email");
		city=con.Fields("city");
		if(adr2.length<5)adr2="";else adr2="<br>"+adr2;
		cemail=hex_md5(email+"")
		postcode=con.Fields("postcode");
		ept=con.Fields("ept")+"";
		if(ept.toLowerCase()=="null") ept="";
		country=con.Fields("country");
		programme=con.Fields("award_name")+" in "+con.Fields("prog_sname");
		adr3=city+"<br>"+postcode+"<br>"+country;
		smode=con.Fields("mode")+"";
		duration=(smode=="Full Time")?  con.Fields("ftdur") : (smode=="Part Time")? con.Fields("ptdur") : (smode=="Distance Learning")? con.Fields("dldur") : (smode=="Sandwich")? con.Fields("sanddur") :"Undefined";
		duration+=" (unless APL claimed)";
		try{
		init=con.Fields("title")+"";
		}catch(e){
		init="";
		}
		 var name=init+" "+lastn+", "+firstn;
		 fee=con.Fields("fee")+"";
		commecment=con.Fields("commencement")+"";
		enrolment=con.Fields("enrolment")+"";
%>

<div align="center"><img src="../../logo_bar.gif" width="136" height="64"></div>
<h3 align="center">Student Response Form (Conditional) </h3>
<br>
<%
output="";
	output+="<p><b>Dear "+init+" "+lastn+"</b></p>";
	output+="<table border=0><tr><th>Institution&nbsp;Code:</th><td>L62</td></tr>";
	output+="<tr><th>Course:</th><td>" +programme+ "</td></tr>";
	if(jacs>""){output+="<tr><th>UCAS&nbsp;Course&nbsp;Code:</th><td>"+jacs+"</td></tr>"; }
	if(ept>""){output+="<tr><th>Entry&nbsp;Year:</th><td>"+ept+"</td></tr>";} 
	output+="<tr><th>Type&nbsp;of&nbsp;Offer:</th><td>";
	output+= "Conditional";
	output+="</td></tr>";
	if(fee!=""&&fee!="undefined"&&fee.indexOf("value here")<0&&fee!="0"&&fee!="-1"){
		output+="<tr><th>Annual&nbsp;tuition&nbsp;fee:</th><td>&pound;"+new String(fee).replace(/Enter value here/g,'').replace(/,/g,'').replace(/ /g,'').replace(/£/g,'').replace(/&pound;/g,'')+"</td></tr>";
	} 
	output+="<tr><th>Campus&nbsp;Location:</th><td>Notting Hill Gate, Kensington, London W11 3PE</td></tr>";
	output+="<tr><th>Nearest&nbsp;Station:</th><td>Notting Hill Gate</td></tr>";
	output+="<tr><th>Mode&nbsp;of&nbsp;Study:</th><td>"+smode+"</td></tr>";
	output+="<tr><th>Commencement:</th><td>"+new Date(commecment).toLocaleDateString()+"</td></tr>";
	var ddt=new Date(enrolment);
	output+="<tr><th>Enrolment&nbsp;Week:</th><td>"+ddt.toLocaleDateString()+" - ";
	ddt.setDate(ddt.getDate()+4);    
	output+=ddt.toLocaleDateString()+" (To complete registration formalities)</td></tr></table><br>";    
	%> <%=output%>

<br><br>
<p><u>Please tick as appropriate</u></p>
<form name="form1" method="get" action="" style="font-size:90%; border:1px solid #999999; background-color:#FFFFEE;padding:10px; margin:20px ">
  <p><input id="a" name="select" type="radio" value="1" onClick="document.getElementById('submit1').disabled=0"> 
   I confirm that I wish to accept your offer of admission to the above academic programme at the London College, UCK.
    <br>
   <span class="style4" id="cancel">  <input id="select" name="select" type="radio" value="-1"  onClick="document.getElementById('submit1').disabled=0">
     I am unable to accept your conditional offer. Please cancel this offer, I will not be attending.
	</span>
	</p>
  <p align="center">
    <%if(!ro){%>
	<input type="hidden" name="cond" value="">
	<input type="hidden" value="<%=who%>" name="id"> <input type="hidden" value="<%=pass%>" name="pin">
    <input id="submit1" type="button" name="submit1" value="Submit" disabled onClick="if(document.getElementById('a').checked){document.forms[0].action='../../filestore/cnd/';document.forms[0].submit()}else{document.forms[0].action='';document.forms[0].submit()}"  ><%}%>
</p>
</form>
<ul>
</ul>

</body>
</html>
<%}else{//Response.Redirect("http://www.lcuck.ac.uk")
}%>
<%}%>