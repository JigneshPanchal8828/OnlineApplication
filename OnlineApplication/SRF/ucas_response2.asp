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
<title>Student Response Form</title>
<script language="javascript">
function sign2(obj){
	if(obj.value.length>=0){
		document.getElementById('submit').disabled=false;
	}
}
function check(){
		document.getElementById('a1').disabled=false;
		document.getElementById('a2').disabled=false;
		document.getElementById('a3').disabled=false;
		document.getElementById('a10').checked=true;
		document.getElementById('a11').checked=true;
		document.getElementById('a12').checked=true;
		document.getElementById('a').checked=true;
		document.getElementById('c').checked=false;
		document.getElementById('sign').disabled=false;
}
function uncheck(){
		document.getElementById('a1').disabled=true;
		document.getElementById('a2').disabled=true;
		document.getElementById('a3').disabled=true;
		document.getElementById('a10').checked=false;
		document.getElementById('a11').checked=false;
		document.getElementById('a12').checked=false;
		document.getElementById('a').checked=false;
		document.getElementById('c').checked=true;
		document.getElementById('sign').disabled=false;
}
</script>
<style type="text/css">
<!--
.style3 {font-size: 85%; font-weight: bold; }
-->
</style>
</head>

<body style="font-family:Arial, Helvetica, sans-serif; font-size:90%">
<%
strConnect = "Driver={MySQL ODBC 8.0 Unicode Driver}; Server=localhost; Database=dev1; UID=webmaster; PWD=JcHjG67YW4MF; Option=3";
con = Server.CreateObject("ADODB.Recordset");
con3 = Server.CreateObject("ADODB.Recordset");
var who=Request.QueryString("email")+"";
who=who.replace(/ /g,"+");

if(Request.Form("submit1")>""){
	con3 = Server.CreateObject("ADODB.Recordset");
	action=parseInt(Request.Form("select")+"",10);
	
	var out="";
	if(action==1){
		out+="Accepted|"+Request.Form("inst");
	}else if (action==2){
		out+="Rejected|"+Request.Form("defer")+"|"+Request.Form("alttext");
	}else if(action==3){
		out+="Canceled ";
	}
		qry="update ucas_progress set response='"+out+"',date='"+new Date()+"' where md5(oa_email)='"+who+"';";
		con3.Open (qry, strConnect);
		qry="update ucas_login set response='"+out+"' where md5(oa_email)='"+who+"';";
		con3.Open (qry, strConnect);
		
		%>
		<p>Thank you for you application. Please click <a href="/">here</a> to continue.</p>
		<%
}else{

initials=new Array("","Mr.", "Mrs.","Ms", "Miss", "Dr","Prof");
months=new Array("January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December");


qry="select * from ucas_login, ucas_contact, programmeindex,awards,  ucas_programme, ucas_progress where ucas_login.oa_email=ucas_contact.oa_email and ucas_programme.oa_email=ucas_contact.oa_email and programmeindex.prog_id=ucas_programme.prog_id and ucas_login.oa_email=ucas_progress.oa_email and programmeindex.p_award_id=awards.award_id and ucas_contact.oa_email='" + who +"';";
  	con.Open (qry, strConnect);
	d=new Date();
	var date=months[d.getUTCMonth()]+" "+d.getUTCDate()+", "+d.getUTCFullYear();
	var pass=Request.QueryString("pin")+"";
if(!con.EOF){
		lastn=con.Fields("last_name");firstn=con.Fields("first_name");adr1=con.Fields("address_1");adr2=con.Fields("address_2");email=con.Fields("oa_email");
		city=con.Fields("city");
		postcode=con.Fields("postcode");
		country=con.Fields("country");
		programme=con.Fields("award_name")+" in "+con.Fields("prog_sname");
		adr3=city+", "+postcode+", "+country;
		smode=con.Fields("mode")+"";
		duration=(smode=="Full Time")?  con.Fields("study_ft") : (smode=="Part Time")? con.Fields("study_pt") : (smode=="Distance Learning")? con.Fields("study_dl") : "Undefined";
		response=con.Fields("response")+"";
		try{
		init=con.Fields("title")+"";
		}catch(e){
		init="";
		}
		 var name=init+" "+lastn+", "+firstn;
		 fee=con.Fields("fee");
		commecment=con.Fields("commencement");
		enrolment=con.Fields("enrolment");
		sponsor=con.Fields("sponsor")+"";
%>

<div align="center"><img src="logo_bar.gif" width="136" height="64"></div>
<h3 align="center">Student Response Form</h3>
<br>
<table  border="0" cellspacing="0px" cellpadding="0px" style="font-size:90% ">
  <tr>
    <td ><b>
      Date:</b> <%=date%>
    </td>
  </tr>
  <tr>
    <td><b>Student Name:</b> <%=name%></td>
  </tr>
  <tr>
    <td><b>Programme:</b> <%=programme%></td>
  </tr>
  <tr>
    <td><b>Annual Tuition Fee: </b><%=fee%></td>
  </tr>
  <tr>
    <td>
    <b>Commencement Date:</b> <%=commecment%></td>
  </tr>
  <tr>
    <td><b>Enrolment Date(s):</b> <%=enrolment%></td>
  </tr>
</table><br><br>
<p><u>Please tick the appriopriate (1), (2), (3), (4) or (5):</u></p>
<form name="form1" method="post" action="" style="font-size:90% ">
<%if(response.indexOf("Accept",0)>=0||response.indexOf("<span",0)>=0){%>
  <p>
    <input id="a" name="select" type="checkbox" value="1" onClick="check()" checked > 
  1) I confirm that I wish to accept your offer of admission to the above academic programme at the London College, UCK.
</p>
  <blockquote>
    <%if(sponsor=="embassy"){%>
    <input type="checkbox" checked>
I am sponsored by my <strong>embassy</strong> (a sponsorship letter will be sent to you asap) <br>
<%}else if(sponsor=="company"){%>
<input type="checkbox" checked>
I am sponsored by my <strong>company</strong> (a sponsorship letter will be sent to you asap) <br>
<%}else if(sponsor=="loan"){%>
<input type="checkbox" checked >
I will be applying for <strong>student loan</strong> (I will forward notification ASAP) <br>
<%}else if(sponsor=="grant"){%>
<input type="checkbox" checked>
I will be applying for <strong>local authority grant  </strong>(LA Grant)
<%}%>


  </blockquote>
  <p><input id="a10" name="select" type="checkbox" value="1" onClick="check()" checked> 2) I will be attending the college during the above enrolment dates to complete all registration formalities and to collect my timetable <i>(Not applicable to Distance Learning Students)</i>. <br>
      <br>
    <input id="a11" name="select" type="checkbox" value="1" onClick="check()" checked> 3) I undertake to adhere to <a href="http://www.lcuck.ac.uk/campus_regulations.html" target="_blank">college rules and regulations</a>. </p>
  
  <p><input id="a12" name="select" type="checkbox" value="1" onClick="check()" checked> 4)
<%
	if(response>""){
  	tab=response.split("|");
	if(tab.length>1){
	}else{
	tab[0]="";
	tab[1]="";
	}
	
  }
	%>

I wish to pay my tuition fees as follows (please choose one of the following payment options):</p>
  <blockquote>
    <p>
   <%if(tab[1]=="0"){%>  <input checked id="a1" name="inst" type="radio" value="0"  onClick="check()" disabled>
  a) one instalment <%}%><br><%if(tab[1]=="1"){%><input  id="a2" name="inst" type="radio" value="1"  onClick="check()" disabled>
 b) two instalments<%}%><br><%if(tab[1]=="2"){%><input id="a3" name="inst" type="radio" value="2"  onClick="check()" disabled>
 c) three instalments</p><%}%>
  </blockquote>
<%}if(response.indexOf("Cancel",0)>=0||response.indexOf("<span",0)>=0){%>
  <p>
    <input id="c" name="select" type="checkbox" value="3" onClick="uncheck()" checked> 
  5) Please cancel my offer </p>
  <%}%>
  <p>&nbsp;</p>
  <p align="center">
    <%if(!ro){%>Please sign by typing your full name below<br><input type="text" id="sign" name="sign" onKeyPress="sign2(this)" disabled ><br><input id="submit" type="submit" name="submit1" value="Submit to Admission Office" disabled><%}%>
</p>
</form>
<ul>
</ul>

</body>
</html>
<%}else{Response.Redirect("http://www.lcuck.ac.uk")}%>
<%}%>