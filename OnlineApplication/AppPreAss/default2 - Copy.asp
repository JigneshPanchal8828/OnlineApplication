<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>


<%
if (Session("id")==Session.SessionID && Session("email")+""!="undefined"&&Session("email")+""!="" ){
}else{
 //Response.Redirect("../?r=exp")
Session("email")="p.stepnik@lcuck.ac.uk";
Session("id")==Session.SessionID;
}


%>
<%var p=Request.QueryString("md")+"";
var con = Server.CreateObject("ADODB.Recordset");
%>



<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head><!-- #include file="header-admin.inc" -->
<link href='oa2.css' rel='stylesheet' type='text/css'>
<title>UCK, Online Application</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">

<style type="text/css">
<%qry="select * from oa_login where oa_email='"+Session("email")+"';";
 var tc=false;con= Server.CreateObject("ADODB.Recordset");con.Open (qry, strConnect);if(!con.EOF){tc=(con.Fields("tc")+""=="1")? true : false;con.Close();}%>

p{
margin:3px 0px 3px 0px;
}
ul{
margin-top:0px; margin-bottom:0px; padding-bottom:0px; padding-top:0px;
}
blockquote{
margin-top:0px; margin-bottom:0px; padding-bottom:0px; padding-top:0px;
}
td{
vertical-align:middle;
font-size:90%;
}
input[type=text]{
width:98%
}
.style1 {
	font-size: 80%;
	font-style: italic;
}
#menu a{
	font-weight:normal;
	text-decoration:none;
	font-size:90%;
}
#cont {
background-color:#FFFFFF;border:1px solid #AAAAAA; padding:8px; margin-left:10px; <%if(tc){%>  position:absolute; left:180px; right:8px; z-index:1 <%}else{%> width:80%<%}%>;
}
#menu a:hover{color:#0099FF; text-decoration:underline}
.current{
	color:#FF0000
}
.style7 {color: #990000}
.style8 {
	font-size: 85%;
	font-weight: bold;
}
.style9 {font-size: 85%}
</style>
<script  type="text/javascript" language="javascript">
function check (no){
	var ret=true
	var obs=document.getElementById("frm").getElementsByTagName("input");
	for(var i=0;i<obs.length;i++){
		if(obs[i].type=="button"||obs[i].type=="reset"||obs[i].type=="submit"||obs[i].disabled){
				continue;
		}
		if(obs[i].value==""&&obs[i].id.substring(0,2)!="nc"){
			obs[i].style.border="2px solid #FF0000";
			ret=false;
		}else{
			obs[i].style.border="2px solid #00FF00";
		}
		if(obs[i].type=="checkbox"){
				try{
			if(obs[i].checked){
				document.getElementById("checkbox").style.borderBottom="2px solid #00FF00";
			}else{
				document.getElementById("checkbox").style.borderBottom="2px solid #FF0000";
				ret=false;
			}
			}catch(e){}
		}
	}
	obs=document.getElementById("frm").getElementsByTagName("select");
	for(var i=0;i<obs.length;i++){
		if(obs[i].disabled){
				continue;
		}
		if(obs[i].value=="-1"){
			obs[i].style.border="2px solid #FF0000";
			ret=false;
		}else{
			obs[i].style.border="2px solid #00FF00";
		}
	}
	obs=document.getElementById("frm").getElementsByTagName("textarea");
	for(var i=0;i<obs.length;i++){
		if(obs[i].disabled){
				continue;
		}
		if(obs[i].value==""&&obs[i].id.substring(0,2)!="nc"){
			obs[i].style.border="2px solid #FF0000";
			ret=false;
		}else{
			obs[i].style.border="2px solid #00FF00";
		}
	}
	setTimeout("norm()",2000);
	return ret;
}
function norm (){
	var obs=document.getElementsByTagName("input");
	for(var i=0;i<obs.length;i++){
		if(obs[i].style.border.indexOf("rgb(0, 255, 0)")>=0||obs[i].disabled){
			obs[i].style.border="";
		}
	}
	var obs=document.getElementsByTagName("select");
	for(var i=0;i<obs.length;i++){
		if(obs[i].style.border.indexOf("rgb(0, 255, 0)")>=0||obs[i].disabled){
			obs[i].style.border="";
		}
	}
}
</script>
</head>
<body style="font-family:Arial, Helvetica, sans-serif "> 
<p>&nbsp;</p><p>&nbsp;</p>
<!-- #include file="ssl-js.inc" -->
<div id="nfo">
<strong>UCK On-line Application </strong><%if(tc&&p=="undefined"||tc&&p=="pd"){%><br>
Personal Information 
<%}else if(tc&&p=="pc"){%><br>Course Choice<%}else if(tc&&p=="edu"){%><br>Educational History<%}else if(tc&&p=="emp"){%><br>Employment History<%}else if(tc&&p=="st"){%><br>Personal Statement<%}else if(tc&&p=="all"){%><br>Application Summary<%}else if(tc&&p=="ref"){%><br>References<%}else if(tc&&p=="doc"){%><br>Supporting documents<%}else if(tc&&p=="sent"){%>Application Submited<%}%></p>
</div>

 <%if(!tc){%>
 
	 <p align="center" style="margin:10px"><img src="https://www.lcuck.ac.uk/images/logo.png" ></p>
	 <p align="center"><strong>Terms &amp; Conditions </strong><br>
	 <span class="style1">These are the terms and conditions for use of the The London College UCK, (therein called UCK) on line application</span> </p>
	 <hr><div align="center">
	 <form action="save.asp" method="post" name="frm" id="frm" onSubmit="return check()">
	 <div id="cont" align="left"><p align="center">Use of On-line applications </p><br><span style="font-size:90% ">
	<ol>
	<li>By accessing the online application you acknowledge that you accept all terms and conditions as detailed below.</li>
	<li>UCK reserve the right at all times to alter, vary, change, amend, add or remove any of these terms and conditions and the information contained on the UCK website</li>
	
	<li>You are hereby granted a non-exclusive, non-transferable licence to use the material on your own PC, or disk (but not to any other server or other devices connected to a network).</li>
	<li>You may copy material (by printing off individual pages on to paper) for your personal non-commercial use only.</li>
	<li>You must not:
	  <ol type="a">
		<li>Translate, disassemble, decompile, modify or reverse engineer any of the material in whole or in part or merge it with other software programs.</li>
		<li>Adapt any part of the material, including the logo for your own purposes.</li>
		<li>Use any part of the material for any commercial purpose whatsoever.</li>                                         
	   </ol>
      <li>The institution and course data contained on the website reflects the most current information known to UCK. The College may add or cancel courses after this date. You should check to see if there have been any changes made which may affect your application each time you visit the site.</li>
			<li>Course codes and other information contained on the website are supplied to enable completion of the application only and do not constitute any form of advice or recommendation relating to any particular course.</li>
			<li>“Personal Information” is information about you, which is subject to a privacy policy. This information may include your name, postal or e-mail address; telephone number, both home and mobile.</li>
			<li>We will not sell, trade or rent your personal information to others.</li>
		<li>Under Data Protection Act 1998 you may request UCK to provide you with details of personal information that UCK holds about you. If you request this information, then you should write to the Principal and a fee maybe chargeable for this.</li>
		<li>UCK shall have the right to terminate your use of the online system immediately if you fail to comply with either these terms or the terms and conditions for use of the website.</li>
	</ol>
	 </div> 
	   <strong>
<input type="checkbox" name="checkbox" value="checkbox" id="accept" ><label for="checkbox" id="checkbox" onClick="document.getElementById('accept').click()">
I accept above Terms &amp; Conditions </label></strong><br>
<br>
   <input type="Submit" value="Continue">
   <input type="hidden" name="gt" value="../app/?md=pd">
   <input type="hidden" name="md" value="tc">
   <input type="hidden" name="id" value="<%=Session("email")%>">
   
   </form>
	 </div>
	<%}else{%>

	<div id="menu" align="left" style="width:170px; border:1px solid #666666; background-image:url(../img/bcg.png); padding:5px; float:left; margin-right:5px ">
	<p align="center"><img src="../img/logo.png" width="148" height="71" ><br></p>
	<strong><br>
	<a title="Help" href="../app"><img src="../img/png/24x24/info.png" width="24" height="24"></a>Application Menu</strong> <br>
	<br>
	<%
	var pd=false,pd1=false, pd2=false, pd3=false, pd4=false, pd5=false, pd6=false, pd7=false;
	try{con.Close()}catch(e){}
	con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd1=true}else{pd1=false}try{con.Close()}catch(e){}%>
	<%if(p=="pd"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd1){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="undefined"||p=="pd"){%>class="current"<%}%> href="?md=pd">Personal Information</a><br>
	<%con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF&&con.Fields("address_1")+""!=""){pda=true}else{pda=false}try{con.Close()}catch(e){}%>
	<%if(p=="pda"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pda){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="pda"){%>class="current"<%}%> href="?md=pda">Address</a><br>
	<%con.Open("select * from oa_programme where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd2=true}else{pd2=false}try{con.Close()}catch(e){}%>
	<%if(p=="pc"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd2){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="pc"){%> class="current" <%}%> href="?md=pc">Course Choice</a><br>
	<%con.Open("select * from oa_educational where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd3=true}else{pd3=false}try{con.Close()}catch(e){}%>
	<%if(p=="edu"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd3){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="edu"){%> class="current" <%}%> href="?md=edu">Education</a><br>
		
		<%con.Open("select * from oa_qualifications where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd3=true}else{pd3=false}try{con.Close()}catch(e){}%>
	<%if(p=="qal"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd3){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="qal"){%> class="current" <%}%> href="?md=qal">Qualifications</a><br>

	
	<%con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){if(con.Fields("wexperience")+""!="null"){pd4=true}else{pd4=false}}else{pd4=false}try{con.Close()}catch(e){}%>
	<%if(p=="emp"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd4){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="emp"){%> class="current" <%}%> href="?md=emp">Employment</a><br>
	<%con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){if(con.Fields("ps1")+""!="null"&&con.Fields("ps2")+""!="null"&&con.Fields("ps3")+""!="null"&&con.Fields("ps4")+""!="null"){pd5=true}else{pd5=false}}else{pd5=false}try{con.Close()}catch(e){}%>
	<%if(p=="st"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd5){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="st"){%> class="current" <%}%> href="?md=st">Statement</a><br>
		<%con.Open("select * from oa_referee where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd6=true}else{pd6=false}try{con.Close()}catch(e){}%>
	<%if(p=="ref"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd6){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="ref"){%> class="current" <%}%>href="?md=ref">Reference</a><br>
	<%
	try{
	var fs = Server.CreateObject("Scripting.FileSystemObject");var folder = fs.GetFolder(Server.MapPath("/oa/app/files/oa_doc/"+Session("email"))); counts=  folder.Files.Count ;
     if(counts>0){
	 	pd7=true; 
	}else{
		pd7=false;
	}
	}catch(e){pd7=false;}
	var pd8=false;
	con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){if(con.Fields("photofile")+""!="null"&&con.Fields("photofile")+""!=""){pd8=true}else{pd8=false}}else{pd8=false}try{con.Close()}catch(e){}%>

	<%if(p=="doc"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd7&&pd8){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="doc"){%> class="current" <%}%>href="?md=doc">Supporting Documents</a><br>
	<%con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){if(con.Fields("ps1")+""!="null"&&con.Fields("ps2")+""!="null"&&con.Fields("ps3")+""!="null"&&con.Fields("ps4")+""!="null"){pd5=true}else{pd5=false}}else{pd5=false}try{con.Close()}catch(e){}%>
	<%if(p=="quest"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd5){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="quest"){%> class="current" <%}%> href="?md=quest">Questionnaire</a><br>
	<%if(p=="ready"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd5){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="ready"){%> class="current" <%}%> href="?md=ready">Terms & Conditions</a><br>
	<hr noshade size="1">
	<a <%if(p=="all"){%> class="current" <%}%> href="preview" target="_blank">Application Preview</a>
	<hr noshade size="1">
<%if(pd1&&pd2&&pd3&&pd4&&pd5&&pd6&&pd7&&!Session('freeze')){%><img src="../img/png/24x24/refresh.png" style="margin-bottom:-8px "><%}else if(Session("freeze")){%><img src="../img/png/24x24/accept.png"> <%}else{%><img src="../img/png/16x16/delete.png"><%}%><a <%if(Session("freeze")){%> class="cross" <%}%> href="<%if(pd1&&pd2&&pd3&&pd4&&pd5&&pd6&&pd7&&!Session('freeze')){%>send.php?md=send&email=<%=Session('email')%><%}else if(Session("freeze")){%>../process<%}else{%>#<%}%>"  >Send Application</a>
<br>
<hr noshade size="1">
<br>
<span class="style1"><strong>Legend</strong></span><br>
<img src="../img/png/16x16/delete_page.png">- <span class="style1">incomplete section </span><br>
<img src="../img/png/16x16/accept_page.png">- <span class="style1">complete section</span><br>
<img src="../img/png/16x16/next.png" width="16" height="16">- <span class="style1">current section</span><br>
<img src="../img/png/16x16/delete.png">- <span class="style1">application incomplete</span><br>
<img src="../img/png/16x16/refresh.png">- <span class="style1">application ready to send </span><br>
<img src="../img/png/16x16/accept.png" width="16" height="16">- <span class="style1">application sent</span><br>
</div>

	<%}%>
	
	
	<%if(tc){%><div id="cont" align="center"><%}%>
	<%if(tc&&p=="undefined"){ %>
	<fieldset><legend><strong>Welcome to UCK Online Application</strong></legend>
	<p><br>
	  To fully complete your 'Online Application' you need to complete each item from the 'Application Menu'. <br>
	</p>
	<p><br>
    After completing all items from 'Application Menu' you will be able to send your application to our admissions office for consideration.</p>
	<p><br>
    <strong>
        <br>
        <br>
    Application Menu Legend</strong><br>
	  <br>
	  <img src="../img/png/16x16/delete_page.png">- <span class="style1">incomplete section </span><br>
      <img src="../img/png/16x16/accept_page.png">- <span class="style1">completed section</span><br>
      <img src="../img/png/16x16/next.png" width="16" height="16">- <span class="style1">current section</span><br>
      <img src="../img/png/16x16/delete.png">- <span class="style1">application incomplete</span><br>
      <img src="../img/png/16x16/refresh.png">- <span class="style1">application ready to send </span><br>
      <img src="../img/png/16x16/accept.png" width="16" height="16">- <span class="style1">application sent<br>
      <br>
    </span></p>
	<div align="center"><input type="button" onClick="document.location='?md=pd'" value="Continue"></div>
	</fieldset>
	<%}else if(tc&&p=="pd"){// need task switch %>
	<%// Personal Information
	var title="",gender="",fn="",mn="",ln="",ad1="",ad2="",city="",zip="",country="",dob1="",dob2="",dob3="",tel1="",tel2="",tel3="",national="",ukeu="",passno="", pex1="",pex2="",pex3="",pexi1="",pexi2="",pexi3="",payment="",pother="",visat="", vex1="",vex2="",vex3="",entr1="",entr2="",entr3="",criminal="",disable="",dother="", height="", head="",chest="",cutryofbirth="",cob="",passissue="",passissueauth="",os_ad1="",os_ad2="",os_zip="", os_city="", os_country="";
	try{con.Close()}catch(e){}
	con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);
	if(!con.EOF){
title=con.Fields("title")+"";
gender=con.Fields("gender")+"";
fn=con.Fields("first_name")+"";
mn=con.Fields("middle_name")+"";
ln=con.Fields("last_name")+"";
ad1=con.Fields("address_1")+"";
ad2=con.Fields("address_2")+"";
city=con.Fields("city")+"";
zip=con.Fields("postcode")+"";
country=con.Fields("country")+"";
dob1=con.Fields("dobd")+"";
dob2=con.Fields("dobm")+"";
dob3=con.Fields("doby")+"";
tel1=con.Fields("phone_day")+"";
tel2=con.Fields("phone_mob")+"";
tel3=con.Fields("phone_eve")+"";
national=con.Fields("nationality")+"";
ukeu=con.Fields("euuk")+"";
passno=con.Fields("passno")+"";
var pex=(con.Fields("passexp")+"").split("/");
pex1=pex[0];
pex2=pex[1];
pex3=pex[2];
payment=con.Fields("payment")+"";
pother=con.Fields("p_other")+"";
visat=con.Fields("visatype")+"";
var vex=(con.Fields("visaexp")+"").split("/");
vex1=vex[0];
vex2=vex[1];
vex3=vex[2];
var entr=(con.Fields("last_entry")+"").split("/");
entr1=entr[0];
entr2=entr[1];
entr3=entr[2];

height=con.Fields("height")+"";
head=con.Fields("head")+"";
chest=con.Fields("chest")+"";
//criminal=con.Fields("")+"";disable=con.Fields("")+"";dother=con.Fields("")+"";

//`pstatement` ,
//`wexperience` ,
//`height` ,
//`head` ,
//`chest` ,
//`photofile` 
	
	}
	
	%>
<script language="javascript">
function visat(obj,nam){
	if(!obj.disabled){
		var obs=document.getElementById(nam).getElementsByTagName("select");
		if(obj.options[obj.selectedIndex].value=="Yet to be applied"||obj.options[obj.selectedIndex].value=="Not applicable (study outside UK)"||obj.options[obj.selectedIndex].value=="I will be applying for a visa"||obj.options[obj.selectedIndex].value=="I will be applying for Tier 4 visa"){
			for(var i=0;i<obs.length;i++){
				obs[i].disabled=1;
			}
		}else if(obj.options[obj.selectedIndex].value=="Indefinite Visa"||obj.options[obj.selectedIndex].value=="Indefinite leave to remain"){
		 obs2=document.getElementById("vex1").getElementsByTagName("select");
		 for(var i=0;i<obs2.length;i++){
				obs2[i].disabled=1;
			}
		}else{
			for(var i=0;i<obs.length;i++){
				obs[i].disabled=0;
			}
		}
	}
}
function eu(obj){var o=document.getElementById("visad");obs=o.getElementsByTagName("select");val=obj;for(var i=0;i<obs.length;i++){obs[i].disabled=val;}o.disabled=val;document.getElementById("euuk").selectedIndex=(val)? 1 : 2;}
</script>
	<form  name="frm" id="frm"  action="../_contact.asp?task=register" method="post" onSubmit="return check(0)"> 
	<fieldset>
	<legend><strong>Personal Details</strong> <em>(as per passport) </em></legend>
    <table  align="center" cellpadding="1" cellspacing="0">
    <tr valign="top"> 
      <td> <div align="right"><span class="style7">Title*</span>&nbsp;</div></td> 
      <td width="315"> <select name="title" id="title" > <option value="-1">-- select --</option>
	  <%if(title!=""){%><option value="<%=title%>" selected ><%=title%></option><%}%>
          <option value="Mr" >Mr.</option> 
          <option value="Mrs" >Mrs.</option> 
          <option value="Miss" >Miss</option> 
          <option value="Ms" >Ms</option> 
          <option value="Dr" >Dr.</option> 
          <option value="Sir" >Sir</option> 
          <option value="Prof" >Prof.</option> 
          <option value="Rev" >Rev.</option> 
        </select> </td> 
    </tr> 
	<tr >
      <td > <div align="right" class="style7">Gender* </div></td>
      <td >
        <select name="gender" id="gender">
		<option value="-1">-- select --</option>
		<%if(gender!=""){%><option value="<%=gender%>" selected ><%=gender%></option><%}%>
          <option value="Male" >Male</option>
          <option value="Female" >Female</option>
        </select>
      </td>
    </tr>
    <tr valign="top"> 
      <td class="style7"> <div align="right">First Name*&nbsp;</div></td> 
      <td> <input name="first_name" type="text" id="first_name" value="<%=fn%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td class="style7"> <div align="right">Middle Name&nbsp;</div></td> 
      <td> <input name="middle_name" type="text" id="nc" value="<%=mn%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td class="style7"> <div align="right">Family Name*&nbsp;</div></td> 
      <td> <input name="last_name" type="text" id="last_name" value="<%=ln%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
	  <tr valign="top"> 
      <td class="style7"><div align="right">Country&nbsp;of&nbsp;birth* </div></td> 
      <td>
        <%
	 var qry="select * from oa_countries left join eu_countries on oa_countries.id=eu_countries.cid order by countries ASC";
	  objConn2 = Server.CreateObject("ADODB.Recordset");
		objConn2.Open( qry, strConnect);
	  %>
        <select name="cutryofbirth" size="1">
		<option value="-1"> - Select - </option>
		<option value="United Kingdom">United Kingdom</option>
		  <% while(!objConn2.EOF ){ %>
          <option value="<%=objConn2.Fields("countries")%>" <%if((objConn2.Fields("countries")+"")==cutryofbirth){%> selected <%}%>><%=objConn2.Fields("countries")%></option>
          <%objConn2.MoveNext()} try{objConn2.MoveFirst()}catch(e){}%>
        </select>
    </tr> 
	    <tr valign="top"> 
      <td class="style7"> <div align="right">City&nbsp;of&nbsp;birth* </div></td> 
      <td> <input name="cob" type="text" id="cob" value="<%=cob%>" size=20 maxlength=255 length=255> </td> 
    </tr>
	<tr valign="top"> 
      <td class="style7"> <div align="right">Nationality* </div></td> 
      <td > <select name="nationality" size="1"   onChange="if(this.options[this.selectedIndex].title=='UK/EU'){eu(true)}else{eu(false)}" id="nat">
	  <option value="-1"> - Select - </option>
	  <option value="222" title="UK/EU" >United Kingdom</option>
		  <%objConn2.MoveFirst();while(!objConn2.EOF ){%>
          <option value="<%=objConn2.Fields("id")%>" title="<%if(objConn2.Fields("cid")+""!="null"){%>UK/EU<%}else{%>International<%}%>" <%if(objConn2.Fields("id")+""==national){%> selected <%}%>><%=objConn2.Fields("countries")%></option>
          <%objConn2.MoveNext;}objConn2.Close();%>
        </select></td> 
    </tr> 
	<tr style="display:none "><td><div align="right">UK/EC National?&nbsp;</div></td>
	<td><select  name="euuk" id="euuk"><option value="-1" selected>-- Select --</option><option value="1" <%if(ukeu=="1"){%> selected <%}%>>Yes</option><option value="0" <%if(ukeu=="0"){%> selected <%}%>>No</option></select></td></tr>

	<tr valign="top"> 
      <td> <div align="right"><span class="style7">Date of Birth*</span>&nbsp;</div></td> 
      <td> <select name="dobd" id="dobd">
		<option value="-1" selected disabled>Day</option>
          <%for(var i=1;i<=31;i++){if(i<10){%>
          <option value="<%=i%>" <%if(i+""==dob1){%> selected <%}%>><%="0"+i %></option>
          <%}else{%>
          <option value="<%=i%>" <%if(i+""==dob1){%> selected <%}%>><%= i %></option>
          <%}}%>
        </select>&nbsp;&nbsp;
<select name="dobm" id="dobm">
<option value="-1" selected disabled>Month</option>
  <%for(var i=1;i<=12;i++){if(i<10){%>
  <option value="<%=i%>" <%if(i+""==dob2){%> selected <%}%>><%="0"+i %></option>
  <%}else{%>
  <option value="<%=i%>" <%if(i+""==dob2){%> selected <%}%>><%=i%></option>
  <%}}%>
</select>&nbsp;&nbsp;
<select name="doby" id="doby">
		<option value="-1" selected disabled>Year</option>
  <%d=new Date();for(var i= d.getYear()-75;i<=d.getYear()-15;i++){%>
  <option value="<%=i%>" <%if(i+""==dob3){%> selected <%}%>><%=i%></option>
  <%}%>
</select></td> 
    </tr>
	</table>
	</fieldset>
	<fieldset>
<legend><strong>Passport Details</strong></legend>
<table  align="center" cellpadding="1" cellspacing="0">
		
		<tr valign="top"> 
      <td class="style7"> <div align="right">Passport number*&nbsp;</div></td> 
      <td width="315"> <input type="text" name="passno" value="<%=passno%>"> </td> 
    </tr>
	<tr valign="top"> 
      <td class="style7"><div align="right"> Expiry date*&nbsp;</div></td> 
      <td><select name="passd" id="passd">
		<option value="-1" selected disabled>Day</option>
          <%for(var i=1;i<=31;i++){if(i<10){%>
          <option value="<%=i%>" <%if(i+""==pex1){%> selected <%}%>><%="0"+i %></option>
          <%}else{%>
          <option value="<%=i%>" <%if(i+""==pex1){%> selected <%}%>><%= i %></option>
          <%}}%>        </select>
        <select name="passm" id="passm">
<option value="-1" selected disabled>Month</option>
  <%for(var i=1;i<=12;i++){if(i<10){%>
  <option value="<%=i%>" <%if(i+""==pex2){%> selected <%}%>><%="0"+i %></option>
  <%}else{%>
  <option value="<%=i%>" <%if(i+""==pex2){%> selected <%}%>><%=i%></option>
  <%}}%></select>        <select name="passy" id="passy">
		<option value="-1" selected disabled>Year</option>
  <%for(var i= d.getYear();i<=d.getYear()+50;i++){%>
  <option value="<%=i%>" <%if(i+""==pex3){%> selected <%}%>><%=i%></option>
  <%}%>
</select></td> 
    </tr> 
		<tr valign="top"> 
      <td class="style7"><div align="right">Issue date*&nbsp;</div></td> 
      <td><select name="passid" id="passid">
		<option value="-1" selected disabled>Day</option>
          <%for(var i=1;i<=31;i++){if(i<10){%>
          <option value="<%=i%>" <%if(i+""==pexi1){%> selected <%}%>><%="0"+i %></option>
          <%}else{%>
          <option value="<%=i%>" <%if(i+""==pexi1){%> selected <%}%>><%= i %></option>
          <%}}%>        </select>
        <select name="passm" id="passm">
<option value="-1" selected disabled>Month</option>
  <%for(var i=1;i<=12;i++){if(i<10){%>
  <option value="<%=i%>" <%if(i+""==pexi2){%> selected <%}%>><%="0"+i %></option>
  <%}else{%>
  <option value="<%=i%>" <%if(i+""==pexi2){%> selected <%}%>><%=i%></option>
  <%}}%></select>        <select name="passy" id="passy">
		<option value="-1" selected disabled>Year</option>
  <%for(var i= d.getYear();i>=d.getYear()-25;i--){%>
  <option value="<%=i%>" <%if(i+""==pexi3){%> selected <%}%>><%=i%></option>
  <%}%>
</select></td> 
    </tr>
			<tr valign="top"> 
      <td class="style7"> <div align="right">Place of issue*&nbsp;</div></td> 
      <td width="315"> <input type="text" name="passno" value="<%=passissue%>"> </td> 
    </tr> 
	<tr valign="top"> 
      <td class="style7"> <div align="right">Issuing authority*&nbsp;</div></td> 
      <td width="315"> <input type="text" name="passno" value="<%=passissueauth%>"> </td> 
    </tr> 
</table>
</fieldset>
<fieldset id="visad">
<legend><strong>Visa Details</strong> <span class="style1">(International Students Only) </span></legend>
<table align="center" cellpadding="1" cellspacing="0"> 
	
		<tr><td class="style7"><div align="right" id="vt">Visa type*&nbsp;</div></td>
	<td width="315"><select name="visa" id="visa" onChange="visat(this,'vex1');visat(this,'vex2')" >
	<option value="-1">-- select visa type --</option>
	<%if(visat!=""){%><option value="<%=visat%>" selected><%=visat%></option><%}%>
	<option value="Not applicable (study outside UK)">Not applicable (study outside UK)</option>
	<option value="I will be applying for a visa">I will be applying for a visa</option>
	<option value="I will be applying for a visa">I will be applying for Tier 4 visa</option>
	<option value="Student Visa (T4)">Student Visa (T4)</option>
	<option value="Student Visa (Not T4)">Student Visa (Not T4)</option>
	<option value="Dependent Visa">Dependent Visa</option>
	<option value="Civil Partnership">Civil Partnership</option>
	<option value="Working Visa">Working Visa</option>
	<option value="Working Visa (T1)">Working Visa (T1)</option>
	<option value="Working Visa (T2)">Working Visa (T2)</option>
	<option value="Working Visa (T5)">Working Visa (T5)</option>
	<option value="Indefinite leave to remain">Indefinite leave to remain</option>
	<option value="Ancestry Visa">Ancestry Visa</option>
	<option value="Diplomatic visa exempt">Diplomatic visa exempt</option>	
	</select></td></tr>
	<tr id="vex1"><td class="style7"><div align="right" id="vex">Visa expiry*&nbsp;</div></td>
	<td><select name="vexd" id="vexd" >
      <option value="-1" selected disabled>Day</option>
          <%for(var i=1;i<=31;i++){if(i<10){%>
          <option value="<%=i%>" <%if(i+""==vex1){%> selected <%}%>><%="0"+i %></option>
          <%}else{%>
          <option value="<%=i%>" <%if(i+""==vex1){%> selected <%}%>><%= i %></option>
          <%}}%>
      </select>
      <select name="vexm" id="vexm" >
  <option value="-1" selected disabled>Month</option>
  <%for(var i=1;i<=12;i++){if(i<10){%>
  <option value="<%=i%>" <%if(i+""==vex2){%> selected <%}%>><%="0"+i %></option>
  <%}else{%>
  <option value="<%=i%>" <%if(i+""==vex2){%> selected <%}%>><%=i%></option>
  <%}}%>
</select>
      <select name="vexy" id="vexy" >
  <option value="-1" selected disabled>Year</option>
  <%for(var i= d.getYear();i<=d.getYear()+50;i++){%>
  <option value="<%=i%>" <%if(i+""==vex3){%> selected <%}%>><%=i%></option>
  <%}%>
</select></td></tr>
 


    <tr valign="top" id="vex2"> 
      <td> <div align="right"><span class="style7">Last date of entry to the EU*</span><br>
          <span class="style1">(excluding holidays)</span></div></td> 
     <td><select name="entrd" id="entrd" >
      <option value="-1" selected disabled>Day</option>
          <%for(var i=1;i<=31;i++){if(i<10){%>
          <option value="<%=i%>" <%if(i+""==entr1){%> selected <%}%>><%="0"+i %></option>
          <%}else{%>
          <option value="<%=i%>" <%if(i+""==entr1){%> selected <%}%>><%= i %></option>
          <%}}%>
      </select>
      <select name="entrm" id="entrm" >
  <option value="-1" selected disabled>Month</option>
  <%for(var i=1;i<=12;i++){if(i<10){%>
  <option value="<%=i%>" <%if(i+""==entr2){%> selected <%}%>><%="0"+i %></option>
  <%}else{%>
  <option value="<%=i%>" <%if(i+""==entr2){%> selected <%}%>><%=i%></option>
  <%}}%>
</select>
      <select name="entry" id="entry" >
  <option value="-1" selected disabled>Year</option>
  <%for(var i= d.getYear()-50;i<=d.getYear();i++){%>
  <option value="<%=i%>" <%if(i+""==entr3){%> selected <%}%>><%=i%></option>
  <%}%>
</select></td>
    </tr> 
</table>
</fieldset>
<fieldset>
<legend><strong>Payment of Fees</strong></legend>
<table  align="center" cellpadding="1" cellspacing="0" width="100%"> 
<tr valign="top">
<td width="175" class="style7" >Who is expected to pay your fees*</td>

      <td width="299">
	  <select name="fee" onClick="if(this.value!='other'&&this.value!='employer'){document.getElementById('other').style.display='none';document.getElementById('ov').disabled=1}else{document.getElementById('other').style.display='';document.getElementById('ov').disabled=0}">
	  <option value="-1">-- select --</option>
	  <option value="self" <%if(payment=="self"){%> selected <%}%>>Yourself/Relative</option>
	  <option value="employer"  <%if(payment=="employer"){%> selected <%}%>>Sponsor/Employer</option>
	  <option value="studentfinance"  <%if(payment=="studentfinance"){%> selected <%}%>>Student Finance</option>
	  <option value="cdl"  <%if(payment=="cdl"){%> selected <%}%>>PCDL</option>
	  <option value="other"  <%if(payment=="other"){%> selected <%}%>>Other (please state below)</option>
	  </select>
	   </td> 
    </tr> 
	<tr id="other" <%if(payment!="other"&&payment!="employer"){%> style="display:none " <%}%>><td class="style7"><div align="right">- Please specify*&nbsp;</div></td>
	  <td width="299"><input <%if(payment!="other"){%> disabled <%}%> type="text" name="fee_other" id="ov" value="<%=pother%>"></td>
	</tr> 
</table>
</fieldset>

<fieldset>
<legend><strong>Other information </strong></legend>
<p class="style1">Please provide your measurements for the graduation ceremony</p>
<table  align="center" cellpadding="1" cellspacing="0" width="100%"> 
<tr valign="top">
<td align="right" class="style7" >Height*</td>

      <td >
	    <select  name="height"  >
		<%if(height>""){%>
          <option value="<%= height%>" selected ><%=height%></option>
		   <%}else{%>
		   <option disabled value="-1" selected >---</option>
		  <%}%>
          <script language='javascript'>
for(var i=140;i<221;i++){
document.write("<option value='"+i+"'>"+i+"</option>");
}
        </script>
        </select>
cm
	   </td> 
    </tr> 
	<tr id="xx"><td class="style7"><div align="right">Head circumference*&nbsp;</div></td>
	  <td width="315"><select  name="head" >
	  <%if(head>""){%>
        <option value="<%=head%>" selected ><%=head%></option>
		  <%}else{%>
		   <option disabled value="-1" selected >---</option>
		  <%}%>
        <script language='javascript'>
for(var i=40;i<99;i++){
document.write("<option value='"+i+"'>"+i+"</option>");
}
      </script>
      </select>	     cm</td>
	</tr> 
	<tr id="other"><td class="style7"><div align="right">Chest*&nbsp;</div></td>
	  <td width="315"><select  name="chest" >
	  <%if(chest>""){%>
        <option value="<%=chest%>" selected ><%=chest%></option>
		  <%}else{%>
		   <option disabled value="-1" selected >---</option>
		  <%}%>
        <script language='javascript'>
for(var i=50;i<200;i++){
document.write("<option value='"+i+"'>"+i+"</option>");
}
      </script>
      </select>	     cm</td>
	</tr> 
</table>
</fieldset>
<br>
<span class="style7">* <em> Compulsory items </em></span><br>
<br>

<div align="center">
<input name="reset" type="reset" value="&nbsp;Cancel&nbsp;">
<input name="save" type="submit" value=" Save " onclick="">
</div>

</form>
	<script language="javascript">
try{
	document.getElementById("nat").onchange();
	visat(document.getElementById("visa"),'vex1');
	visat(document.getElementById("visa"),'vex2');
}catch(e){}

</script>
<%}else if(tc&&p=="pda"){%>
	<form  name="frm" id="frm"  action="../_contact.asp?task=register" method="post" onSubmit="return check(0)"> 
<fieldset>
<legend><strong>Overseas Address </strong></legend>
<table>
	  <tr valign="top"> 
      <td> <div align="right"><span class="style7">Address*</span>&nbsp;</div></td> 
      <td width="315"> <input name="os_address_1" type="text" id="os_address_1" value="<%=os_ad1%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Address (line 2) &nbsp;</div></td> 
      <td> <input name="os_address_2" type="text" id="nc" value="<%=os_ad2%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right" class="style7">City*&nbsp;</div></td> 
      <td> <input name="os_city" type="text" id="os_city" value="<%=os_city%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Zip/Post code&nbsp;</div></td> 
      <td> <input name="os_postcode" type="text" id="nc" value="<%=os_zip%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td class="style7"><div align="right">Country*&nbsp;</div></td> 
      <td>
        <%
	 var qry="select * from oa_countries left join eu_countries on oa_countries.id=eu_countries.cid order by countries ASC";
	  objConn2 = Server.CreateObject("ADODB.Recordset");
		objConn2.Open( qry, strConnect);
	  %>
        <select name="os_country" size="1">
		<option value="-1"> - Select - </option>
		  <% while(!objConn2.EOF ){ %>
          <option value="<%=objConn2.Fields("countries")%>" <%if((objConn2.Fields("countries")+"")==country){%> selected <%}%>><%=objConn2.Fields("countries")%></option>
          <%objConn2.MoveNext()}%>
        </select>
    </tr> 
		
 


    <tr valign="top"> 
      <td class="style7"><div align="right">Telephone(s)*&nbsp;</div></td> 
      <td> <input name="phone_day"  type="text"  value="<%=tel2%>" size=20 maxlength=255 > </td> 
    </tr> 
</table>
</fieldset>
	<fieldset>
<legend><strong>UK Address</strong> <em>(If Applicable)</em></legend>
<table>
	  <tr valign="top"> 
      <td> <div align="right" class="style7">Address*&nbsp;</div></td> 
      <td width="315"> <input name="address_1" type="text" id="address_1" value="<%=ad1%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Address (line 2) &nbsp;</div></td> 
      <td> <input name="address_2" type="text" id="nc" value="<%=ad2%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td class="style7"> <div align="right">City*&nbsp;</div></td> 
      <td> <input name="city" type="text" id="city" value="<%=city%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td class="style7"> <div align="right">Zip/Post code*&nbsp;</div></td> 
      <td> <input name="postcode" type="text" id="nc" value="<%=zip%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td class="style7"><div align="right">Country*&nbsp;</div></td> 
      <td>
        <%
	 var qry="select * from oa_countries left join eu_countries on oa_countries.id=eu_countries.cid order by countries ASC";
	  objConn2 = Server.CreateObject("ADODB.Recordset");
		objConn2.Open( qry, strConnect);
	  %>
        <select name="country" size="1">
		<option value="-1"> - Select - </option>
		<option value="United Kingdom">United Kingdom</option>
		  <% while(!objConn2.EOF ){ %>
          <option value="<%=objConn2.Fields("countries")%>" <%if((objConn2.Fields("countries")+"")==country){%> selected <%}%>><%=objConn2.Fields("countries")%></option>
          <%objConn2.MoveNext()}%>
        </select>
    </tr> 
		
 


    <tr valign="top"> 
      <td class="style7"> <div align="right">Telephone(s)*&nbsp;</div></td> 
      <td> <input name="phone_day"  type="text"  value="<%=tel1%>" size=20 maxlength=255 > </td> 
    </tr> 
</table>
</fieldset>
<br>
<span class="style7">* <em> Compulsory items</em></span><em> </em><br>
<br>

	<div align="center">
<input name="reset" type="reset" value="&nbsp;Cancel&nbsp;">
<input name="save" type="submit" value=" Save " onclick="">
</div>
</form>
	<%}else if(tc&&p=="pc"){%>
	<% 
  
//if (Session("email") == "" || Session.SessionID!=Session("id")){
//Response.Redirect ("login.asp?r=exp");
//Response.End;
//}


var objProgId = Server.CreateObject("ADODB.Recordset");
		strSource1 = "SELECT concat(programmeindex.prog_sname,' (',Replace(Replace(awards.award_sname,' ',''),'AccesstoHE','Access to HE'), ')') as prg, programmeindex.prog_id  FROM programmeindex, awards WHERE programmeindex.publish=1 and programmeindex.p_award_id = awards.award_id group by prg ORDER BY  programmeindex.prog_sname, awards.award_sname ;";
		objProgId.Open (strSource1, strConnect);

//programme selection

		var qry = "SELECT programmeindex.prog_sname, programmeindex.prog_id, awards.award_sname, mode, entry_point, starting_year FROM programmeindex, awards, oa_programme WHERE programmeindex.p_award_id = awards.award_id and oa_programme.prog_id=programmeindex.prog_id and oa_email='"+Session("email")+"'";
		var con = Server.CreateObject("ADODB.Recordset");
		con.Open (qry, strConnect);
		var cr="", mode="", entry="", year="";
		if(!con.EOF){
		cr=con.Fields("prog_id")+"";
		mode=con.Fields("mode")+"";
		entry=con.Fields("entry_point")+"";
		year=con.Fields("starting_year")+"";
		try{con.Close();}catch(e){}
		}
%>
	 <form  name="frm" id="frm" action="_programme.asp" method="post" onSubmit="return check(1)">
	<fieldset>
	<legend><strong>Course Choice </strong></legend>
    <table  align="center" cellpadding="1" cellspacing="0" width="100%">
    <tr valign="top"> 
      <td width="137" class="style7"> <div align="right">Course*</div></td> 
      <td width="337"> <select name="prog_id" id="prog_id">
        <option value="-1"  selected disabled>-- Select --</option>
        <%
	  while (!objProgId.EOF){
	  if ((objProgId.Fields("prg")+"").indexOf("(PhD)")>=0 || (objProgId.Fields("prg")+"").indexOf("()")>=0){
	  objProgId.MoveNext;
	  continue;
	  }
	  %>
	 <option <%if(cr==objProgId.Fields("prog_id")+""){%> selected <%}%> value=' <%=objProgId.Fields("prog_id") %> '><%= objProgId.Fields("prg")%></option>
	  <%objProgId.Movenext;
	  }
	  objProgId.Close;
		%>
      </select> </td> 
    </tr> 
	<tr >
      <td class="style7" > <div align="right">Mode&nbsp;of&nbsp;Study*</div></td>
      <td >
        <select name="mode">
          <option value="-1" disabled selected>-- Select --</option>
          <option value="Full Time" <%if(mode=="Full Time"){%> selected <%}%>>Full Time</option>
          <option value="Full Time - Sandwich" <%if(mode=="Full Time - Sandwich"){%> selected <%}%>>Full Time - Sandwich</option>
          <option value="Part Time" <%if(mode=="Part Time"){%> selected <%}%>>Part Time</option>
          <option value="Distance Learning" <%if(mode=="Distance Learning"){%> selected <%}%>>Distance Learning</option>
        </select>
      </td>
    </tr>
    <tr valign="top"> 
      <td class="style7"> <div align="right">Entry&nbsp;Point&nbsp;(term)*&nbsp;</div></td> 
      <td> <select name="entry_point">
        <option value="-1" disabled selected> - Select -</option>
        <option value="Autumn" <%if(entry=="Autumn"){%> selected <%}%>>Autumn (September)</option>
        <option value="Winter" <%if(entry=="Winter"){%> selected <%}%>>Winter (January)</option>
        <option value="Spring" <%if(entry=="Spring"){%> selected <%}%>>Spring (April)</option>
      </select> </td> 
    </tr> 
    <tr valign="top"> 
      <td class="style7"> <div align="right"> Year*&nbsp;</div></td> 
      <td> <select name="starting_year">
        <option value="-1" disabled> - Select -</option>
        <%
	  d=new Date();
	  y=d.getFullYear();
	  if(d.getMonth()>9){y++}
	  for(var i=y; i<y+3;i++){
	  
	  %>
        <option value="<%=i%>" <%if(year==i+""){%> selected <%}%>><%=i%></option>
        <%}%>
      </select> </td> 
    </tr> 
</table>
	</fieldset>
	<fieldset>
	<legend class="style7"><strong>Questionnaire*</strong></legend>
    <table  align="center" cellpadding="1" cellspacing="0" width="100%">
    <tr valign="top"> 
      <td height="50"><strong>1. Have you previously applied to the London College UCK? </strong><br>
      &nbsp;&nbsp;&nbsp;&nbsp;Yes<input name="prevapp" type="radio" value="1">&nbsp;&nbsp;&nbsp;&nbsp;No<input name="prevapp" type="radio" value="0">
      &nbsp;&nbsp;&nbsp;&nbsp;If yes, when? 
      <input name="prapp" type="text" id="nc" style="width:250px ">  </td>
    </tr> 
	<tr >
      <td height="66" ><strong>2. Do you have any friends/relatives studying at The London College UCK?</strong><br>
        &nbsp;&nbsp;&nbsp;&nbsp;Yes<input name="relatives" type="radio" value="1">&nbsp;&nbsp;&nbsp;&nbsp;No<input name="relatives" type="radio" value="0">
&nbsp;&nbsp;&nbsp;&nbsp;If yes, give details:
<input name="prapp2" type="text" id="prapp" style="width:215px "></td> 
    </tr>
    <tr valign="top"> 
      <td><strong>3. How did you hear about the college?</strong>
        <p>Friend<input name="src" type="radio" value="friend">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Media (adverts etc)<input name="src" type="radio" value="media">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Website<input name="src" type="radio" value="website">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Representative<input name="src" type="radio" value="representative"></p>
Give brief details of the above source:<br>
<input name="src_det" type="text" id="nc"></td> 
    </tr> 
</table>
	</fieldset>
	<br>
    <span class="style7">* <em> Compulsory items </em></span><br>
<br>
	<div align="center">
<input name="reset" type="reset" value="&nbsp;Cancel&nbsp;">
<input name="save" type="submit" value=" Save " onclick="">
</div>
</form>
<%}else if(tc&&p=="edu"){%>
<%var saved=false;%>
<form  name="frm" id="frm" action="_educational.asp" method="post" onSubmit="return check()">

<%con.Open("select * from oa_educational where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd=true}else{pd=false}try{con.Close()}catch(e){}%>

<fieldset>
	<legend><strong>Most Recent School Attended</strong></legend>
	<%

		objListEd = Server.CreateObject("ADODB.Recordset");
		var saved=false;
		qry = "select * from oa_educational where oa_email = '" + Session("email") + "'";
		objListEd.Open (qry, strConnect);
		var sch="",ad1="",ad2="",ct="",cou="",cnt="",prg="",pc="",md="";fd=new Array("","","");td=new Array("","","");
		if(!objListEd.EOF){
		sch= objListEd.Fields("school_name") + "";
		ad1= objListEd.Fields("address_1") + "";
		ad2= objListEd.Fields("address_2") + "";
		ct= objListEd.Fields("city") + "";
		cou= objListEd.Fields("county") + "";
		cnt= objListEd.Fields("country") + "";
		prg= objListEd.Fields("pprogramme") + "";
		pc = objListEd.Fields("postcode") + "";
		md= objListEd.Fields("mode") + "";
		fd=(objListEd.Fields("from_date")+"").split("-");
		td=(objListEd.Fields("to_date")+"").split("-");
		try{
		for(var i=0;i<fd.length;i++){
			fd[i]=parseInt(fd[i],10);
			td[i]=parseInt(td[i],10);
		}
		}catch(e){}
		saved=true;
		objListEd.Close();
		}
		objListEd=null;
%>
    <table  align="center" cellpadding="1" cellspacing="0" width="100%">
      <tr valign="top">
        <td width="29%" class="style7" >
        <div align="right"> School/College Name*</div></td>
        <td width="71%" >
          <input name="school_name" type="text" id="school_name" size=20 maxlength=255 length=255 <%if (saved){ %> value="<%=sch%>" <%}%>>
        </td>
      </tr>
      <tr >
        <td class="style7" >
        <div align="right">Address*</div></td>
        <td ><input name="address_1" type="text" id="address_122" size=20 maxlength=255 length=255 <%if (saved){ %> value="<%=ad1%>" <%}%>></td>
      </tr>
      <tr >
        <td >
        <div align="right">Address <span class="style1">(line 2)</span></div></td>
        <td ><input name="address_2" type="text" id="nc" size=20 maxlength=255 length=255 <%if (saved){ %> value="<%=ad2%>" <%}%>></td>
      </tr>
      <tr >
        <td >
        <div align="right" class="style7">City*</div></td>
        <td ><input name="city" type="text" id="city22" size=20 maxlength=255 length=255 <%if (saved){ %> value="<%=ct%>" <%}%>></td>
      </tr>
      <tr >
        <td >
        <div align="right">County</div></td>
        <td ><input name="county" type="text" id="nc" size=20 maxlength=255 length=255 <%if (saved){%> value="<%=cou%>" <%}%>></td>
      </tr>
      <tr >
        <td >
        <div align="right">Zip / Postal Code</div></td>
        <td ><input name="postcode" type="text" id="nc" size=20 maxlength=15 length=12 <%if (saved){ %> value="<%=pc%>" <%}%>></td>
      </tr>
      <tr >
        <td class="style7" >
        <div align="right">Country*</div></td>
        <td >
          <%
	 var qry="select * from oa_countries left join eu_countries on oa_countries.id=eu_countries.cid order by countries ASC";
	  objConn2 = Server.CreateObject("ADODB.Recordset");
		objConn2.Open( qry, strConnect);
	  %>
          <select name="country" size="1">
            <option value="-1" selected> - Select - </option>
            <option value="United Kingdom">United Kingdom</option>
            <% while(!objConn2.EOF ){ %>
            <option value="<%=objConn2.Fields("countries")%>" <%if(objConn2.Fields("countries")+""==cnt){%> selected <%}%>><%=objConn2.Fields("countries")%></option>
            <%objConn2.MoveNext()}%>
        </select></td>
      </tr>
      <tr >
        <td class="style7" >
        <div align="right">Course*</div></td>
        <td ><input type="text" name="programme" <%if (saved){ %> value="<%=prg%>" <%}%>></td>
      </tr>
      <tr >
        <td class="style7" >
        <div align="right">Mode&nbsp;of&nbsp;Study*</div></td>
        <td ><select name="mode">
            <%if (saved){ %>
            <option value="<%=md%>"><%=md%></option>
            <%}else{%>
            <option value="-1" selected disabled>-- Select --</option>
            <%}%>
            <option value="Full Time">Full Time</option>
            <option value="Part Time">Part Time</option>
            <option value="Distance Learning">Distance Learning</option>
        </select></td>
      </tr>
      <tr >
        <td >
        <div align="right"><span class="style7">From* </span><span class="style1">(Date)</span></div></td>
        <td ><select name="from_day" id="from_day" >
            <option value="-1" selected disabled>Day</option>
            <%for(var i=1;i<=31;i++){if(i<10){%>
            <option value="<%=i%>" <%if(i==fd[0]){%> selected <%}%> ><%="0"+i %></option>
            <%}else{%>
            <option value="<%=i%>" <%if(i==fd[0]){%> selected <%}%>><%= i %></option>
            <%}}%>
          </select>
            <select name="from_month" id="from_month" >
              <option value="-1" selected disabled>Month</option>
              <%for(var i=1;i<=12;i++){if(i<10){%>
              <option value="<%=i%>" <%if(i==fd[1]){%> selected <%}%>><%="0"+i %></option>
              <%}else{%>
              <option value="<%=i%>" <%if(i==fd[1]){%> selected <%}%>><%=i%></option>
              <%}}%>
            </select>
            <select name="from_year" id="from_year" >
              <option value="-1" selected disabled>Year</option>
              <%d=new Date();for(var i= d.getYear()-50;i<=d.getYear();i++){%>
              <option value="<%=i%>" <%if(i==fd[2]){%> selected <%}%>><%=i%></option>
              <%}%>
            </select>
        </td>
      </tr>
      <tr >
        <td >
        <div align="right"><span class="style7">To*</span> <span class="style1">(Date)</span></div></td>
        <td ><select name="to_day" id="to_day" >
            <option value="-1" selected disabled>Day</option>
            <%for(var i=1;i<=31;i++){if(i<10){%>
            <option value="<%=i%>" <%if(i==td[0]){%> selected <%}%>><%="0"+i %></option>
            <%}else{%>
            <option value="<%=i%>" <%if(i==td[0]){%> selected <%}%>><%= i %></option>
            <%}}%>
          </select>
            <select name="to_month" id="to_month" >
              <option value="-1" selected disabled>Month</option>
              <%for(var i=1;i<=12;i++){if(i<10){%>
              <option value="<%=i%>" <%if(i==td[1]){%> selected <%}%>><%="0"+i %></option>
              <%}else{%>
              <option value="<%=i%>" <%if(i==td[1]){%> selected <%}%>><%=i%></option>
              <%}}%>
            </select>
            <select name="to_year" id="to_year" >
              <option value="-1" selected disabled>Year</option>
              <%d=new Date();for(var i= d.getYear()-50;i<=d.getYear();i++){%>
              <option value="<%=i%>" <%if(i==td[2]){%> selected <%}%>><%=i%></option>
              <%}%>
            </select>
        </td>
      </tr>
    </table>
</fieldset>
<br>
<span class="style7">* <em> Compulsory items </em></span><br>
<br>
	<div align="center">
<input name="reset" type="reset" value="&nbsp;Cancel&nbsp;">
<input name="save" type="submit" value=" Save " onclick="">
</div>
</form>


<%}else if(tc&&p=="qal"){%>
<form  name="frm" id="frm" action="_qualifications.asp" method="get" onSubmit="return check()">
<%
	  objGetSchools = Server.CreateObject("ADODB.Recordset");
	  strSource = "select school_name, educational_id from oa_educational where oa_email = '" + Session("email") + "'";
	  objGetSchools.Open (strSource, strConnect);
	  var school="",eid="";
		while(!objGetSchools.EOF){
	
		school= objGetSchools.Fields("school_name") + "";
		eid= objGetSchools.Fields("educational_id") + "";
		
		objGetSchools.MoveNext;
		}
		
		objGetSchools.Close();
		objGetSchools=null;
		%>
<fieldset><legend>Your saved most recent school</legend>
<p><b><u><%=school%></u></b><br>
</p>
<div align="center"></div>
</fieldset>
<fieldset>
	<legend><strong>Qualification(s) Obtained</strong></legend>
    <table  align="center" cellpadding="1" cellspacing="0" width="100%">
      <tr valign="top">
        <td width="35%" class="style7" >
        <div align="right"> School/College* </div></td>
        <td style="display:block"><input type="hidden" name="educational_id" value="<%=eid%>"><input type="text" name="name" id="nc" readonly style="width:68%" value="<%=school%>"><input type="button" name="ed" onClick="document.location='?md=edu'" value="Edit"></td>
      </tr>
      <tr >
        <td class="style7" >
        <div align="right">Examination type*</div></td>
        <td ><select name="exam_type" id="exam_type" onClick="if(this.value!='other'){document.getElementById('other').style.display='none';document.getElementById('ov').disabled=1}else{document.getElementById('other').style.display='';document.getElementById('ov').disabled=0}">
          <option value="-1" selected disabled>-- Select --</option>
          <option>Abitur</option>
          <option>Accredited Access Course</option>
          <option>A Level Equivalent</option>
          <option>Advanced Level</option>
          <option>A/S Level</option>
          <option>Baccalaureat (overseas)</option>
          <option>City & Guilds</option>
          <option>Gen Cert of Secondary Educat.</option>
          <option>Gen Cert of Sec Educ (equiv)</option>
          <option>Advanced General Nat Voc Qual</option>
          <option>BTEC Higher National Cert</option>
          <option>BTEC Higher National Diploma</option>
          <option>Higher Education</option>
          <option>Highers Schools Cert</option>
          <option>Higher National Cert (pre-BTEC</option>
          <option>Higher Education/overseas</option>
          <option>Higher School Cert (overseas)</option>
          <option>Higher BTEC/TEC/BEC Cert/Dip</option>
          <option>Intntl Baccalaureate</option>
          <option>Irish Leaving Certificate</option>
          <option>London Modular</option>
          <option>BTEC Ordinary (1st) Nat. Cert.</option>
          <option>BTEC Ordinary (1st) Nat. Dip.</option>
          <option>National Vocational Qual'N</option>
          <option>Overseas Certificate</option>
          <option>O Level Equivalent</option>
          <option>Ordinary Level</option>
          <option>Ordinary Nat Cert (pre-BTEC)</option>
          <option>Ordinary BTEC/TEC/BEC Cert/Dip</option>
          <option>Pan Hellenic examinations</option>
          <option>Professional Examinations</option>
          <option>Record of Achievement</option>
          <option>Scottish Highers (Seb)</option>
          <option value="other">Other (please specify below)</option>
        </select></td>
      </tr>
      <tr id="other" style="display:none" >
        <td >
        <div align="right"><span class="style7">Examination type*</span> <span class="style1">(other)</span></div></td>
        <td ><input name="type_other" disabled type="text" id="ov" size=20 maxlength=50 length=50></td>
      </tr>
      <tr >
        <td class="style7" >
        <div align="right">Subject/Exam Name* </div></td>
        <td ><input name="name" type="text" id="name" size=20 maxlength=255 length=255></td>
      </tr>
      <tr >
        <td class="style7" >
        <div align="right">Grade*</div></td>
        <td ><input name="grade" type="text" id="grade" size=4 length=4></td>
      </tr>
      <tr >
        <td class="style7" >
        <div align="right">Year of Examination* </div></td>
        <td ><select name="year" id="year" >
              <option value="-1" selected disabled>Year</option>
              <%d=new Date();for(var i= d.getYear()-50;i<=d.getYear();i++){%>
              <option value="<%=i%>"><%=i%></option>
              <%}%>
        </select></td>
      </tr>
    </table>
    <br>
</fieldset>
<div style="background-color:#FFFFCC; border:1px solid #999999; width:500px ">
  <div align="left"><img src="../img/png/16x16/info.png" width="16" height="16">You can save more than one qualification<br>
&nbsp;<span class="style7">*&nbsp; <em> Compulsory items</em></span><em> </em><br>
  </div>
</div><br>

	<div align="center">
<input name="reset" type="reset" value="&nbsp;Cancel&nbsp;">
<input name="save" type="submit" value=" Save/Add  " onclick="">
</div>
</form>
<br>
<fieldset>
	<legend>Saved Qualifications </legend>
    <br>
    <%

objConn1 = Server.CreateObject("ADODB.Recordset");

var strSource = "select count(oa_email) from oa_qualifications where oa_email = '" + Session("email") + "'";

		objConn1.Open( strSource, strConnect);		
		if(parseInt((objConn1.Fields("count(oa_email)")+""),10) < 1){
		Response.Write ("No qualifications submitted.");
		
		}else{
		
		objConn1.Close();
		objListEd = Server.CreateObject("ADODB.Recordset");
		strSource = "select oa_qualifications.*, oa_educational.school_name from oa_qualifications, oa_educational where oa_qualifications.educational_id = oa_educational.educational_id and oa_qualifications.oa_email = '" +Session("email") + "'";
		objListEd.Open( strSource, strConnect);
		
		while(!objListEd.EOF){
		
		if(objListEd.Fields("exam_type")+""== "Other"){
			strExamType = objListEd.Fields("type_other")+"";
		}else{
			strExamType = objListEd.Fields("exam_type")+"";
		}
		
		
		Response.Write( "<table><tr><td>School Name:</td><td>" + objListEd.Fields("school_name") + "</td></tr>");
		Response.Write ("<tr><td>Exam Name:</td><td>" + objListEd.Fields("name") + "</td></tr>");
		Response.Write ("<tr><td>Exam Type:</td><td>" + strExamType + "</td></tr>");
		Response.Write ("<tr><td>Grade:</td><td>" + objListEd.Fields("grade") + "</td></tr>");
		Response.Write ("<tr><td>Year:</td><td>" + objListEd.Fields("year") + "</td></tr>");
		if(!Session("freeze")){Response.Write ("<tr><td colspan=2><a href='_qualifications.asp?del=1&qid=" + objListEd.Fields("qualification_id") + "'>Delete qualification</a></td></tr>");}
		
		Response.Write ("</table><hr>");
		
		objListEd.MoveNext;
		}
		
		objListEd.Close();
		}
		%>


</fieldset>
<br>

<%if(school==""){%>
<script language="javascript">
setTimeout("alert('Please complete - Education - Section First');document.location='?md=edu';",500);
</script>
<%}%>

	<%}else if(tc&&p=="emp"){%>
	<%
	var expr="", check="";
	con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);
	if(!con.EOF){
		vexp=con.Fields("wexperience")+"";
		if(vexp!="null"){
			expr=vexp;
		}
		if(vexp=="N/A"){
			check = " checked ";
		}
	}
	try{con.Close()}catch(e){}
	%>
<form  name="frm" id="frm" action="_workexp.asp" method="post" onSubmit="return check()">
<fieldset>
	<legend><strong class="style7">Work experience*</strong> <span class="style1">(if applicable)</span></legend>
    <textarea  id="nc" name="wexperience" rows="7" style="width:100%; " ><%=expr%></textarea>
    <input type="checkbox" name="na" <%=check%>  value="checkbox" onClick="if(this.checked){document.getElementById('nc').value='N/A';document.getElementById('exex').style.display='none'}else{document.getElementById('nc').value='';document.getElementById('exex').style.display=''}"> Not Applicable
</fieldset>
<br>
<span class="style7">* <em> Compulsory items </em></span><br>
<br>
	<div align="center">
<input name="reset" type="reset" value="&nbsp;Cancel&nbsp;">
<input name="save" type="submit" value=" Save " onclick="">
</div>
</form>
<br><br>
<div id="exex" <%if(check.length>0){%> style="display:none" <%}%>>
<%
try{
var fs = Server.CreateObject("Scripting.FileSystemObject");
var folder = fs.GetFolder(Server.MapPath("/oa/app/files/oa_cv/"+Session("email")));
var allfiles=""; upcv="";
      allfiles+=("<ul style='font-size:80%'>" );
	 fc   =   new   Enumerator(folder.files);   
 	var fl="";
     for   (;   !fc.atEnd();   fc.moveNext()){   
		 fl= new String(fc.item()).substring((fc.item()+"").lastIndexOf("\\")+1,(fc.item()+"").length);
         upcv+=("<li><a href='files/oa_cv/"+Session("email")+"/" +fl+"'  target='_blank'>"+fl+"</a>");
		 if(!Session("freeze")){upcv+=("<br> - <a href='files/upload_file.php?docdel=1&fdoc="+fl+"&id="+Session("email")+"&cv=1'>delete</a></li>");}
     upcv+="</ul>";
	 } 
	 }catch(e){upcv="";}  
	
%>
<p class="style1">If your application is made on basis of work experience you may upload your CV</p>
<fieldset>
	<legend>Curriculum Vitae (CV) <span class="style1">(rtf, doc, docx, pdf)</span></legend>
	<%fle="";%>
	<%if(upcv.length==0){%>
		<form action="files/upload_file.php?id=<%=Session("email")%>&t=cv" method="post" name="image" enctype='multipart/form-data' onSubmit="" >
						File :
							<input type="file" name="file" id="file"  onChange="javascript:document.image.submit.disabled=false" >
							<input type="submit" name="submit" value="Upload file"  disabled > <input type="submit" name="submit2" value="Delete" <%if (fle =="" ){%> disabled <%}%> >
 </form>
 
 <%}else{%>
 <%=allfiles+upcv%>
 <%}%>
    </fieldset>
	</div>
 <%if(!pd1){%><script language="javascript">setTimeout("alert('Please complete - Personal Information - section first'); document.location='../app/?md=pd'",500)</script><%}%> 

<%}else if(tc&&p=="st"){%>
<%
var ps1="",ps2="",ps3="",ps4="",ps5="",ps6="";
con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);
if(!con.EOF){
	ps1=(con.Fields("ps1")+"").replace(/null/g,"").replace(/NULL/g,"");
	ps2=(con.Fields("ps2")+"").replace(/null/g,"").replace(/NULL/g,"");
	ps3=(con.Fields("ps3")+"").replace(/null/g,"").replace(/NULL/g,"");
	ps4=(con.Fields("ps4")+"").replace(/null/g,"").replace(/NULL/g,"");
	ps5=(con.Fields("criminal")+"").replace(/null/g,"").replace(/NULL/g,"");
	ps6=(con.Fields("disablility")+"").replace(/null/g,"").replace(/NULL/g,"");
}
try{con.Close()}catch(e){}
%>
<form  name="frm" id="frm" action="_personal.asp" method="post" onSubmit="return check()">

<fieldset>
	<legend><strong>Personal Statement</strong></legend>
	<ol class="style1" style="margin-left:0px; padding-left:10px ">
	<li class="style7">Your reasons for choosing the award/course of study*</li>
    <textarea id="ps1" name="ps1" rows="5" style="width:100%; " ><%=ps1%></textarea><br><br>
	<li class="style7">The knowledge, skills and positions of responsibility you have obtained through your work and/or education, which may be relevant to your choosen course*</li>
    <textarea id="ps2" name="ps2" rows="5" style="width:100%; " ><%=ps2%></textarea><br><br>
	<li class="style7">The challenges facing you in your studies, work or personal career development*</li>
    <textarea id="ps3" name="ps3" rows="5" style="width:100%; " ><%=ps3%></textarea><br><br>
	<li class="style7">Your future career plans*</li>
    <textarea id="ps4" name="ps4" rows="5" style="width:100%; " ><%=ps4%></textarea><br>
	</ol>
	</fieldset>
	<fieldset>
	<legend><strong>Additional Information</strong></legend>
	<br>
	<span class="style1"><span class="style7">
	Criminal Convictions*</span> (please state if applicable) 
    <textarea id="znc" name="ps5" rows="3" style="width:100%; " ><%=ps5%></textarea><br><input type="checkbox" <%if(ps5=="N/A"){%> checked <%}%> name="na"  value="checkbox" onClick="if(this.checked){document.getElementById('znc').value='N/A';}else{document.getElementById('znc').value='';}"> Not Applicable
<br><br>
	<span class="style7">Disability needs*</span> (please state if applicable) 
    <textarea id="znc1" name="ps6" rows="3" style="width:100%; " ><%=ps6%></textarea><br>
    <input type="checkbox" name="na2" <%if(ps6=="N/A"){%> checked <%}%>  value="checkbox" onClick="if(this.checked){document.getElementById('znc1').value='N/A';}else{document.getElementById('znc1').value='';}">
Not Applicable <br>
	</span>
</fieldset>
<br>
* <em> Compulsory items </em><br>
<br>
	<div align="center">
<input name="reset" type="reset" value="&nbsp;Cancel&nbsp;">
<input name="save" type="submit" value=" Save " onclick="">
</div>
</form>
 <%if(!pd1){%><script language="javascript">setTimeout("alert('Please complete - Personal Information - section first'); document.location='../app/?md=pd'",500)</script><%}%>
<%}else if(tc&&p=="ref"){%>
<form  name="frm" id="frm" action="_ref.asp" method="post" onSubmit="return check()">
<fieldset>
	<legend><strong>Referee(s) </strong></legend>
    <table  align="center" cellpadding="1" cellspacing="0" width="100%">
      <tr valign="top">
        <td width="29%" class="style7" >
        <div align="right"> Referee Name*</div></td>
        <td width="71%" ><input name="name" type="text" id="name2" size=50 maxlength=50 length=255>
        </td>
      </tr>
	  <tr >
        <td class="style7" >
        <div align="right"> Relationship*</div></td>
        <td  ><input name="relationship" type="text" id="relationship" size=20 maxlength=20 length=50>
        </td>
      </tr>
	    <tr >
        <td class="style7" >
          <div align="right"> Address*</div></td>
        <td  ><input name="address_1" type="text" id="address_13" size=30 maxlength=30 length=255>
        </td>
      </tr>
	    <tr >
        <td >
          <div align="right">Address <span class="style1">(line 2)</span></div></td>
        <td  ><input name="address_2" type="text" id="nc" size=30 maxlength=30 length=255>
        </td>
      </tr>
	    <tr >
        <td >
          <div align="right" class="style7"> City*</div></td>
        <td  ><input name="city" type="text" id="city3" size=30 maxlength=30 length=255>
        </td>
      </tr>
	    <tr >
        <td >
          <div align="right"> Zip / Postcode</div></td>
        <td  ><input name="postcode" type="text" id="nc" size=20 maxlength=255 length=255>
        </td>
      </tr>
	    <tr >
        <td class="style7" >
          <div align="right"> Country*</div></td>
        <td  ><%
	 var qry="select * from oa_countries left join eu_countries on oa_countries.id=eu_countries.cid order by countries ASC";
	  objConn2 = Server.CreateObject("ADODB.Recordset");
		objConn2.Open( qry, strConnect);
	  %>
        <select name="country" size="1">
		<option value="-1" selected disabled>-- Select --</option>
		<option value="United Kingdom">United Kingdom</option>
		  <% while(!objConn2.EOF ){ %>
          <option value="<%=objConn2.Fields("countries")%>"><%=objConn2.Fields("countries")%></option>
          <%objConn2.MoveNext()}%>
        </select>
        </td>
      </tr>
	    <tr >
        <td class="style7" >
          <div align="right"> Phone*</div></td>
        <td  ><input name="phone" type="text" id="phone" size=20 maxlength=20 length=255>
        </td>
      </tr>
	    <tr >
        <td >
          <div align="right"> Fax number</div></td>
        <td  ><input name="fax" type="text" id="nc" size=20 maxlength=20 length=255>
        </td>
      </tr>
	    <tr >
        <td >
          <div align="right"> Email </div></td>
        <td  ><input name="email" type="text" id="nc" size=50 maxlength=50 length=255>
        </td>
      </tr>
    </table>
<br>

</fieldset>
<div style="background-color:#FFFFCC; border:1px solid #999999; width:500px ">
  <div align="left"><img src="../img/png/16x16/info.png" width="16" height="16">You can save more than one referee <br>&nbsp;<span class="style7">*&nbsp; <em> Compulsory items</em></span><em> </em>
  </div>
</div>
<br>

	<div align="center">
<input name="reset" type="reset" value="&nbsp;Cancel&nbsp;">
<input name="save" type="submit" value=" Save/Add " onclick="">
</div>
<fieldset>
	<legend>Saved Referee(s) </legend>
    <%

objConn1 = Server.CreateObject("ADODB.Recordset");

		var strSource = "select count(oa_email) from oa_referee where oa_email = '" + Session("email") + "'";

		objConn1.Open (strSource, strConnect)
		
		if(parseInt(objConn1.Fields("count(oa_email)")+"",10) < 1 ){
		Response.Write ("No Referees submitted.");
		
		}else{
		
		objConn1.Close();
		
		objListEd = Server.CreateObject("ADODB.Recordset");
		strSource = "select * from oa_referee where oa_email = '" + Session("email") + "'";

		objListEd.Open (strSource, strConnect)
		
		while(!objListEd.EOF){
		
		Response.Write ("<table><tr><td>Referee Name:</td><td>" + objListEd.Fields("name") + "</td></tr>");
		Response.Write( "<tr><td>Relationship:</td><td>" + objListEd.Fields("relationship") + "</td></tr>");
		Response.Write ("<tr><td>Address 1:</td><td>" + objListEd.Fields("address_1") + "</td></tr>");
		Response.Write( "<tr><td>Address 2:</td><td>" + objListEd.Fields("address_2") + "</td></tr>");
		Response.Write ("<tr><td>City:</td><td>" + objListEd.Fields("city") + "</td></tr>");
		Response.Write ("<tr><td>Postcode/Zip:</td><td>" + objListEd.Fields("postcode") + "</td></tr>");
		Response.Write ("<tr><td>Country:</td><td>" + objListEd.Fields("country") + "</td></tr>");
		Response.Write ("<tr><td>Phone:</td><td>" + objListEd.Fields("phone") + "</td></tr>");
		Response.Write ("<tr><td>Fax:</td><td>" + objListEd.Fields("fax") + "</td></tr>");
		Response.Write ("<tr><td>Email:</td><td>" + objListEd.Fields("email") + "</td></tr>");
		if(!Session("freeze")){Response.Write( "<tr><td colspan=2><a href='_ref.asp?del=1&referee_id=" + objListEd.Fields("referee_id") + "'>Delete referee</a></td></tr>");}
		 Response.Write("</table><hr>");
		
		objListEd.MoveNext;
		}
		
		objListEd.Close();


		}
		

		
%>
<br>
	<div align="center"></div>
</fieldset>
</form>
<%}else if(tc&&p=="doc"){%>
<%
try{
uploadstatus=Request.Form("uploadstatus") +"";
objConn = Server.CreateObject("ADODB.Recordset")
intReady = 1;
var fle="",doc="";
		strSource = "select * from oa_contact where oa_email = '" + Session("email") + "'";
	
		objConn.Open( strSource, strConnect);
		
		if (!objConn.EOF){
		fle=(objConn.Fields("photofile")+"").replace(/null/g,"");
			if(objConn.Fields("doc")+""=="1"){
				doc="1";
			}
		}else{
		fle=""
		}
		}catch(e){}
%>
<fieldset><legend><img src="../img/png/16x16/info.png">Info</legend><p style="font-size:90% ">In Addition to your application you also need to attach documents listed below.</p><ul class="style1" style="padding-left:10px; margin-left:10px; "><li>Passport size photography</li><li>Qualifications obtained to date e.g. copies of certificates, academic transcripts etc.</li>
  <li>Proof of address (driving licence, bank statement, bill etc) </li>
  <li>Copy of your passport / visa </li>
  <li>For international applicants, proof of proficiency in English e.g. IELTS, TOEFL, Cambridge Examinations or other (<a href="http://www.lcuck.ac.uk/content_how_to_apply-english_requirement.asp" target="_blank">see the full list</a>).</li>
</ul>
</fieldset><br>
<fieldset>
	<legend><strong>Your picture* </strong><span class="style1">(accepted formats: JPG, GIF; Max File Size: 250Kb) </span> </legend> 
	<%if(fle==""){%>
    <form action="files/upload_file.php?id=<%=Session("email")%>"  method="post" name="image" enctype='multipart/form-data' >
						Photo file :
							<input type="file" name="file" id="file"  onChange="javascript:document.getElementById('up').disabled=false" >
							<input id="up" type="submit" name="submit" value="Upload file" disabled > 
							<%}else{%>
							<img src="files/oa_img/<%=fle%>" width="150px"><br>
							<input type="button" name="delp" value="Delete" onClick="document.location='files/upload_file.php?delp=Delete&id=<%=Session("email")%>'"  >
							<%}%>
 </form>

</fieldset>
<%
if(doc=="1"){
try{
var fs = Server.CreateObject("Scripting.FileSystemObject");
var folder = fs.GetFolder(Server.MapPath("/oa/app/files/oa_doc/"+Session("email")));
var allfiles="";
 allfiles+=("<br><br><hr><p>You have uploaded " +   folder.Files.Count + " file(s), ");
     allfiles+=(Math.round(folder.Size / 1024) + " KB total.</p>");
     allfiles+=("<ul style='font-size:80%'>" );
	 fc   =   new   Enumerator(folder.files);   
 	var fl="";
     for   (;   !fc.atEnd();   fc.moveNext()){   
		 fl= new String(fc.item()).substring((fc.item()+"").lastIndexOf("\\")+1,(fc.item()+"").length);
         allfiles+=("<li><a href='files/oa_doc/"+Session("email")+"/" +fl+"'  target='_blank'>"+fl+"</a>");
		 if(!Session("freeze")){allfiles+=("<br> - <a href='files/upload_file.php?docdel=1&fdoc="+fl+"&id="+Session("email")+"'>delete</a></li>");} 
     }   
allfiles+=("</ul>");
}catch(e){}
}
%>
<fieldset>
<legend><strong>Upload your supporting document (s) *</strong><br>
<span class="style1">(RTF, DOC, DOCX, PDF, JPG; Max File Size: 5 MB, Max Total Size 10 MB) </span> </legend> 
    
	<% var siz=0;
	try{siz=Math.round(folder.Size / 1024)}catch(e){siz=0}
	if(siz<10000){%><form action="files/upload_file.php?id=<%=Session("email")%>&doc=1"  method="post" name="image" enctype='multipart/form-data' >
						File :
							<input type="file" name="file" id="file"  onChange="javascript:document.getElementById('uf').disabled=false" >
							<input id="uf" type="submit" name="submit" value="Upload file"  disabled > 
 </form>
 <%}else{%>
 <p><img src="../img/png/16x16/warning.png" width="16" height="16">You have used all available space for your documents.</p>
 <%}%>

<%if(doc=="1"){%>
<%=allfiles%>
<%}%>
</fieldset>
 <%if(!pd1){%><script language="javascript">setTimeout("alert('Please complete - Personal Information - section first'); document.location='../app/?md=pd'",500)</script><%}%>
<%}else if(tc&&p=="sent"){%>
<p>Congratulations. You have successfully submited your application. Please alow 3 to 4 working days to process your application.</p>
<%}else if(tc&&p=="ready"){%>
<fieldset style="width:90% ">
<legend><strong>Terms &amp; Conditions of students of The London College UCK </strong></legend>

<ol>
  <li>

    The student agrees for The London College UCK (referred thereafter as ‘the College') to disclose his/her details to the relevant immigration, Home Office authorities, parents and sponsors of his/her registration, attendance and progression details.  </li>
  <li> The student has read and understood the UK Border Agency Tier 4 (General) student visa rules, regulations and responsibilities available on the UKBA website ( <a href="http://www.ukba.homeoffice.gov.uk/studyingintheuk/adult-students/">http://www.ukba.homeoffice.gov.uk/studyingintheuk/adult-students/ </a>). </li>
  <li>
    <div align="left">If a student has submitted any false/forged documents/certificates/bank statements the College reserves the right to terminate students’ admission/enrolment and any fees paid will be forfeited. In case of international students the College will report the same to the UKBA and any fees paid will be forfeited. The UK Border Agency will refuse student visa with a 10 years ban on any future applications.</div>
  </li>
  <li>
    <div align="left">The student agrees that if he/she fails to achieve an attendance level of at least 90% (International Students – Tier 4 visa holders) or at least 80% (UK/EU Students), this could lead to disciplinary action including termination from the course.</div>
  </li>
  <li>
    <div align="left"> The student agrees to submit all written coursework and attend presentations/examinations as scheduled. </div>
  </li>
  <li>
    <div align="left"> The student agrees that he/she cannot change, defer or withdraw from the course offered, without prior written permission from the College. </div>
  </li>
  <li>The student agrees that any leave of absence must be approved in writing by the College prior to the leave. 
    <div align="left"></div>
  </li>
  <li>
    <div align="left"> International students – Tier 4 visa holders are not permitted to defer their studies or take leave of absence. </div>
  </li>
  <li>The student agrees to attend all tutorials/lectures/supervised study times etc as specified in the College timetable. 
    <div align="left"></div>
  </li>
  <li>
    <div align="left"> During the term time, International students – Tier 4 visa holders will not be granted leave of absence for attendance of family functions, overseas national/religious holidays etc. </div>
  </li>
  <li>
    <div align="left"> The student agrees to register for the course on the date(s) specified in his/her offer letter and/or CAS statement. </div>
  </li>
  <li>
    <div align="left"> Student agrees to inform the College about any delay to the student's arrival in the UK , such as for example, visa delay. If the delay is more than 14 days from the commencement of the term, the student will be automatically deferred to the next available term. Other circumstances such as personal problems, home sickness, accommodation problems etc are not considered valid reasons for delay in registration for the course. </div>
  </li>
  <li>
    <div align="left"> The student is fully aware of the subjects that are offered on his/her course and is fully aware of the facilities and services offered by the College. </div>
  </li>
  <li> All courses, their module structure/content and awarding authority can vary from time to time and are subject to change. The college reserves the right to change the contents of the courses offered without any prior notice to the student. If the course is terminated or not conducted, a suitable alternative will be provided for the student without any prior notice to the student.
<div align="left"></div>
  </li>
  <li>The student agrees that the choice of specialist module options is subject to the College published timetable and may vary depending on the academic year. </li>
  <li> The student is aware that published fees are for tuition only and do not cover maintenance, accommodation, travel, and study materials (except for distance learning). </li>
  <li> The student agrees to purchase study materials and equipment as recommended by the College.</li>
  <li> The College reserves the right to take disciplinary action against students for any abusive behaviour or inappropriate behaviour which can result in the student's expulsion from the College.</li>
  <li>
    <div align="left"> The student has read and understood the College refund policy specified in the ‘Fees and Finance' section on the College website <br>
        <br>
        <input type="checkbox" name="checkbox2" value="checkbox">
        <span class="style8">I confirm that to the best of my knowledge the information given in this application form is correct. If accepted on by the College, I agree to abide by the above terms and conditions.</span><br>
        <br>
        <span class="style9">Sending this application indicates acceptance of the terms and conditions of the London College UCK by the student.        </span><br>
        <br>
        <div align="center"><input type="submit" name="Submit" value="Submit"></div>
      </div>
  </li>
</ol>
</fieldset>
<%}else if(tc&&p=="quest"){%>
<fieldset style="width:90% ">
<legend><strong>Student Questionnaire </strong></legend>

<ol>
  <li>
    <div align="left">What made you choose The London College UVK as your higher education institution?<br>
        <textarea name="q1" style="width:100% "></textarea>
        <br>
        <br>
      </div>
  </li>
  <li>
    <div align="left">What is your career objective on completion of course?<br>
        <textarea name="q2" style="width:100% "></textarea>
      </div>
  </li>
  <br>
  <br>

  <li>
    <div align="left">Were you fully informed counsellor / representative about The London College and the programmes offered?<br>
        <strong>
        <input name="q3" type="radio" value="1">
        Yes &nbsp;&nbsp;&nbsp;
        <input name="q3" type="radio" value="0"> 
        No
        </strong><br>
        <br>
      </div>
  </li>
  <li>
    <div align="left">Are you aware that The London College will not find you part time work or offer placement services during your course of studey?<br>
        <strong>
        <input name="q4" type="radio" value="1">
        Yes &nbsp;&nbsp;&nbsp;
        <input name="q4" type="radio" value="0">
        No </strong><br>
        <br>
      </div>
  </li>
  <li>
    <div align="left">Are you aware of your fee structure and installments plan?<br>
      <strong>
      <input name="q5" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q5" type="radio" value="0">
No </strong>      <br>
<br>
      </div>
  </li>
  <li>
    <div align="left">Are you aware that as per the Tier 4 student visa guidelines you are required to demonstrate funds which includes first year of your tuition fees and nine months of living expense i.e £9000 if applying from outside UK or 2 months of living expense i.e £1600 if you are applying within the UK for continuous period of 28 days?<br>
      <strong>
      <input name="q6" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q6" type="radio" value="0">
No </strong>      <br>
<br>
    </div>
  </li>
  <li>
    <div align="left">Are you aware that the fee paid will only be refunded in case of your visa being refused?<br>
      <strong>
      <input name="q7" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q7" type="radio" value="0">
No </strong>      <br>
<br>
    </div>
  </li>
  <li>
    <div align="left">      Are you aware that attendance is compulsory and you should maintain a minimum of 90% trough your study at The London College UCK? (Failure to achieve this can lead to your registration on the course being terminated.)<br>
      <strong>
      <input name="q8" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q8" type="radio" value="0">
No </strong>      <br>
<br>
    </div>
  </li>
  <li>
    <div align="left">       Are you aware that you cannot change or defer the course without prior written permission from the college?<br>
      <strong>
      <input name="q9" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q9" type="radio" value="0">
No </strong>      <br>
<br>
      </div>
  </li>
  <li>
      <div align="left">        Are you aware that you cannot change or defer the course without prior written permission from the school?<br>
        <strong>
        <input name="q10" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q10" type="radio" value="0">
No </strong>        <br>
<br>
      </div>
  </li>
  <li>
      <div align="left">        Are you aware that you should have sufficient funds to cover your living expenses and should not rely on any part time jobs
                    for the same? Are you aware that The London College UCK does not encourage students to work part time during weekdays?<br>
                    <strong>
                    <input name="q11" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q11" type="radio" value="0">
No </strong>                    <br>
<br>
      </div>
  </li>
  <li>
    
      <div align="left">        Are you aware that there is a resit fee for the students who do not clear their modules in the first attempt?<br>
        <strong>
        <input name="q12" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q12" type="radio" value="0">
No </strong>        <br>
<br>
    </div>
  </li>
  <li>
    <div align="left">
            Are you aware that you are required to purchase necessary core text books and a laptop / personal computer for study purposes?<br>
            <strong>
            <input name="q13" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q13" type="radio" value="0">
No </strong>            <br>
<br>
      </div>
  </li>
  <li>
    <div align="left">
   Were you a previous student at The London College UCK?<br>
   <strong>
   <input name="q14" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q14" type="radio" value="0">
No </strong>   <strong> </strong> &nbsp;&nbsp;&nbsp;&nbsp; If yes, give details<br> 
<input type="text" name="q14a">
<br>
<br>
      </div>
  </li>
  <li>
    <div align="left">
          Have you ever been refused a visa to any country (including UK)? <br>
        <strong>
          <input name="q15" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q15" type="radio" value="0">
No </strong>      &nbsp;&nbsp;&nbsp;&nbsp;      
          If yes, briefly indicate the reasons for the refusal:<br>
          <input type="text" name="q15a">
          <br>
          <br>
      </div>
  </li>
  <li>
    
      <div align="left">        Are you aware that The London College UCK will inform the relevant immigration and Home Office authorities of your registration, attendance and progression details?<br>
        <strong>
        <input name="q16" type="radio" value="1">
Yes &nbsp;&nbsp;&nbsp;
<input name="q16" type="radio" value="0">
No </strong> &nbsp;&nbsp;&nbsp;&nbsp; <br>
      </div>
   
  </li>
</ol>
</fieldset>
<%}%>
	<%if(tc){%></div><%}%>
   </div> 
</body>
</html>
<%if(Request.Form("uploadstatus")+""!=""&&Request.Form("uploadstatus")+""!="undefined"){%>
<script language="javascript">
setTimeout("alert('<%=Request.Form("uploadstatus")%>')",1000);
</script>
<%}%>

<%if(Session("freeze")){%>
<script language="javascript">
	var obs=document.getElementsByTagName("input");
	for(var i=0;i<obs.length;i++){
			obs[i].disabled=1;
	}
	obs=document.getElementsByTagName("select");
	for(var i=0;i<obs.length;i++){
		obs[i].disabled=1;
	}
	obs=document.getElementsByTagName("textarea");
	for(var i=0;i<obs.length;i++){
		obs[i].disabled=1;
	}
</script>
<%}%>