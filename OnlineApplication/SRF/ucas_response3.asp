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
<script language="javascript" type="text/javascript">
function sign2(){
		document.getElementById('submit').disabled=false;
}
function check(){
	if(document.getElementById('radio').checked){
	document.getElementById("a1").disabled=true;
		document.getElementById("a2").disabled=true;
		document.getElementById("a3").disabled=true;
		document.getElementById("checkbox").disabled=false;
		if(document.getElementById('select22').checked&&document.getElementById('a10').checked){
			if(document.getElementById('sponsor').value!="-1"){
				if(document.getElementById("checkbox").checked){
					document.getElementById("a1").checked=true;
					document.getElementById("a2").disabled=true;
					document.getElementById("a3").disabled=true;
					document.getElementById("submit").disabled=false;
				}else{
					document.getElementById("submit").disabled=true;
				}
			}else{
			document.getElementById("submit").disabled=true;
			}
		}else{
		document.getElementById("submit").disabled=true;
		}
	}else if(document.getElementById('radio2').checked){
		document.getElementById("a1").disabled=false;
		document.getElementById("a2").disabled=false;
		document.getElementById("a3").disabled=false;
		document.getElementById("checkbox").disabled=true;
		if(document.getElementById('select22').checked&&document.getElementById('a10').checked){
			if(document.getElementById("a1").checked||document.getElementById("a2").checked||document.getElementById("a3").checked){
				document.getElementById("submit").disabled=false;
			}else{
				document.getElementById("submit").disabled=true;
			}
		}else{
			document.getElementById("submit").disabled=true;
		}
	}
}

function addimg(obj){
	return obj.innerHTML="<img src='../img/png/16x16/info.png' width=16 height=16>"+obj.innerHTML;
}
</script>
<style type="text/css">
th{text-align:left;vertical-align:top;font-size:80%}td{text-align:left;font-size:80%}
body{font-size:90%}
.style4 {color: #FF0000}
</style>
</head>
<link href="../oa.css" rel="stylesheet" type="text/css">
<body style="font-family:Arial, Helvetica, sans-serif; font-size:90%">
<%
strConnect = "Driver={MySQL ODBC 8.0 Unicode Driver}; Server=localhost; Database=dev1; UID=webmaster; PWD=JcHjG67YW4MF; Option=3";
con = Server.CreateObject("ADODB.Recordset");
con3 = Server.CreateObject("ADODB.Recordset");
var who=Request.QueryString("id")+"";
if(Request.Form("submit1")>""){
	var out="";
	con3 = Server.CreateObject("ADODB.Recordset");
	spons=Request.Form("spons")+"";
	agree=Request.Form("select")+"";
	var out="";
	if(spons=="self/family"){
		out+="Accepted|"+Request.Form("inst");
		qry="update ucas_progress set response='"+out+"', date='"+new Date()+"', temp='"+agree+"', sponsor='false' where md5(oa_email)='"+who+"';";
		con3.Open (qry, strConnect);
		qry="update ucas_login set response='"+out+"', sponsor='false' where md5(oa_email)='"+who+"';";
		con3.Open (qry, strConnect);
	}else{
		out+="Finished";
		var spons2=Request.Form("sponsor")+"";
		if(spons2!=""&&spons2!="undefined"){}else{
			spons2="false";
		}
		qry="update ucas_progress set response='"+out+"', date='"+new Date()+"', paymentagr='N/A - Loan or Sponsored', temp='"+agree+"', sponsor='"+spons2+"' where md5(oa_email)='"+who+"';";
		con3.Open (qry, strConnect);
		qry="update ucas_login set response='"+out+"', sponsor='"+spons2+"' where md5(oa_email)='"+who+"';";
		con3.Open (qry, strConnect);
	}
	
	
	
	
		
		
		%>
		<p>Thank you for you application. Please click <a href="/">here</a> to continue.</p>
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
<h3 align="center">Student Response Form</h3>
<br>
<%
output="";
	output+="<p><b>Dear "+init+" "+lastn+"</b></p>";
	output+="<table border=0><tr><th>Institution&nbsp;Code:</th><td>L62</td></tr>";
	output+="<tr><th>Course:</th><td>" +programme+ "</td></tr>";
	if(jacs>""){output+="<tr><th>UCAS&nbsp;Course&nbsp;Code:</th><td>"+jacs+"</td></tr>"; }
	if(ept>""){output+="<tr><th>Entry&nbsp;Year:</th><td>"+jacs+"</td></tr>";} 
	output+="<tr><th>Type&nbsp;of&nbsp;Offer:</th><td>Conditional</td></tr>";
	if(fee!=""&&fee!="undefined"&&fee.indexOf("value here")<0&&fee!="0"&&fee!="-1"){
		output+="<tr><th>Annual&nbsp;tuition&nbsp;fee:</th><td>&pound;"+new String(fee).replace(/Enter value here/g,'').replace(/,/g,'').replace(/ /g,'').replace(/£/g,'').replace(/&pound;/g,'')+"</td></tr>";
	}
	output+="<tr><th>Campus&nbsp;Location:</th><td>Notting Hill Gate, Kensington, London W11 3PE</td></tr>";
	output+="<tr><th>Nearest&nbsp;Station:</th><td>Notting Hill Gate</td></tr>";
	output+="<tr><th>Mode&nbsp;of&nbsp;Study:</th><td>"+smode+"</td></tr>";
	output+="<tr><th>Commencement:</th><td>"+new Date(commecment+"").toLocaleDateString()+"</td></tr>";
	var ddt=new Date(enrolment);
	output+="<tr><th>Enrolment&nbsp;Week:</th><td>"+ddt.toLocaleDateString()+" - ";
	ddt.setDate(ddt.getDate()+4);    
	output+=ddt.toLocaleDateString()+" (To complete registration formalities)</td></tr></table><br>";   
	%> <%=output%>

<br><br>
<p><u>Please tick as appropriate</u></p>
<form name="form1" method="post" action="" style="font-size:90% ">
  <span id="randr">Please specify who will be paying your tuition fees?
  <blockquote>
<input type="radio" name="spons" value="Sponsored" id="radio" onClick="check(); if(this.checked){document.getElementById('sponsorship').style.display='';document.getElementById('payments').style.display='none'}"> 
<strong>I am sponsored</strong> by company, organisation, institution or I am applied for/received student loan. 
  <br><input type="radio" name="spons" value="self/family" id="radio2" onClick="check(); if(this.checked){document.getElementById('sponsorship').style.display='none';document.getElementById('payments').style.display=''}">
    <strong> I am personally responsible</strong> for payment of all my tuition fees, or I am privately sponsored by my family.
	</blockquote>
  <span id="sponsorship" style="display:none ">
  <blockquote><br>Please select option wich descibe your sponsorship status: <br>
  	<select id="sponsor" name="sponsor" onChange="document.getElementById('desc').innerHTML=this.options[this.selectedIndex].title;  document.getElementById('checkbox').checked=false; if(document.getElementById('desc').innerHTML>''){document.getElementById('desc').style.display=''; document.getElementById('docagr').style.display=''; addimg(document.getElementById('desc'))}else{document.getElementById('desc').style.display='none'; document.getElementById('docagr').style.display='none'};check(); document.getElementById('submit').disabled=true;">
  	<option value='-1' selected disabled>-- Please select --</option>
  	<option value='embassy' onClick="document.getElementById('docagr2').style.display='none'" title ='Requires a sponsorship letter to be sent/uploaded' >I am sponsored by my embassy</option>
  	<option value='company' onClick="document.getElementById('docagr2').style.display='none'" title="Requires a sponsorship letter to be sent/uploaded" >I am sponsored by my <strong>company</strong></option>
  	<option value='will apply for student loan' onClick="document.getElementById('docagr2').style.display=''" title="Requires a notification letter to be sent/uploaded"  >I will be applying for <strong>student loan</strong></option>
  	<option value='received student loan' onClick="document.getElementById('docagr2').style.display='none'"  title="Requires an approval letter to be presented during the enrolment week" >I have received <strong>student loan</strong> approval</option>
  	<option value='will aply for LA Grant' onClick="document.getElementById('docagr2').style.display='none'" title="Requires a notification letter to be sent/uploaded"  >I will be applying for <strong>local authority grant  </strong>(LA Grant)</option>
  	<option value='Applied for CDL' onClick="document.getElementById('docagr2').style.display='none'" title="Requires a notification letter to be sent/uploaded">I have  applied to <strong>CDL loan</strong></option>
  	<option value='received CDL' onClick="document.getElementById('docagr2').style.display='none'"  title="Requires an approval letter to be presented during the enrolment week">I have received <strong>CDL loan</strong> approval</option>
  	</select></blockquote><br>
	<span id="desc" class="nfo"></span>
  	<blockquote>
    <span id="docagr" style="display:none"><input type="checkbox" name="select" value="3" id="checkbox" onClick="check()">I agree to supply all requested documents ASAP <span id="docagr2" style="display:none">and I understand that if I'am unsuccessful in securing SLC loan I will be responsible for the full payment of my tuition fees</span></span>
  </blockquote>
  </span>
  <span id="payments" style="display:none">
  <blockquote><strong>I wish to pay my tuition fees as follows:</strong><br>
      <input checked id="a1" name="inst" type="radio" value="0"  onClick="check()" disabled>
a) one instalment<br>
<input  id="a2" name="inst" type="radio" value="1"  onClick="check()" disabled>
b) two instalments<br>
<input id="a3" name="inst" type="radio" value="2"  onClick="check()" disabled>
c) three instalments
</blockquote>
</span>
<input id="select22" name="select" type="checkbox" value="1" onClick="check()">
 I undertake to adhere to <a href="http://www.lcuck.ac.uk/campus_regulations.html" target="_blank">college rules and regulations</a>. <br>
 <input id="a10" name="select" type="checkbox" value="2" onClick="check()">
 I will be attending the college during the above enrolment dates to complete all registration formalities and to collect my timetable <i>(Not applicable to Distance Learning Students)</i> <br>
    <p>&nbsp;</p>
  <p align="center">
    <%if(!ro){%>
    <input id="submit" type="submit" name="submit1" value="Submit" disabled><%}%>
</p>
</form>
<ul>
</ul>

</body>
</html>
<script language="javascript">

docs=document.getElementsByTagName('input');
for(var i=0;i<docs.length;i++){
	try{docs[i].checked=false;docs[i].selected=false;}catch(e){}
}
try{document.getElementById("sponsor").selectedIndex=0;}catch(e){}
</script>
<%}else{//Response.Redirect("http://www.lcuck.ac.uk")
}%>
<%}%>