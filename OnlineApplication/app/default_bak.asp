<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>

<%
if (Session("id")==Session.SessionID && Session("email")+""!="undefined"&&Session("email")+""!="" &&Session("email")+""!="null"&&Session("email")+""!="undefined"){
}else{
Response.Redirect("../?r=exp")
}

%>
<%var p=Request.QueryString("md")+""; 
var con = Server.CreateObject("ADODB.Recordset");

var quest=new Array();
	for(var i=0;i<20;i++){quest[i]="";}

function CountWords (instr) {

	var char_count = instr.length;
	var fullStr = instr;
	var initial_whitespace_rExp = /^[^A-Za-z0-9]+/gi;
	var left_trimmedStr = fullStr.replace(initial_whitespace_rExp, "");
	var non_alphanumerics_rExp = rExp = /[^A-Za-z0-9]+/gi;
	var cleanedStr = left_trimmedStr.replace(non_alphanumerics_rExp, " ");
	var splitString = cleanedStr.split(" ");
	var word_count = splitString.length -1;
	
	if (fullStr.length <2) {
		word_count = 0;
	}
	
	if(word_count<400){

		return false;
	}else{

		return true;
		
	}
}
%>



<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head><!-- #include file="header-admin.inc" -->
<link href='oa2.css' rel='stylesheet' type='text/css'>
<link href='../uck.css' rel='stylesheet' type='text/css'>
<title>UCK, Online Application</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<script language="javascript">
function ajax(url,obj){
	var xmlhttp;
	if (window.XMLHttpRequest)
	  {
	  // code for IE7+, Firefox, Chrome, Opera, Safari
	  xmlhttp=new XMLHttpRequest();
	  }
	else if (window.ActiveXObject)
	  {
	  // code for IE6, IE5
	  xmlhttp=new ActiveXObject("Microsoft.XMLHTTP");
	  }
	else
	  {
	  alert("Your browser does not support XMLHTTP!");
	  }
	xmlhttp.onreadystatechange=function()
	{
	//alert("function called");	
	
	if(xmlhttp.readyState==4)
	  {
	   		document.getElementById(obj).innerHTML=xmlhttp.responseText;
	  }
	}
	xmlhttp.open("GET","https://"+document.domain+"/"+url);
	xmlhttp.send(null);
}
</script>
<style type="text/css">
<%
var appRef="";
var aid="";
qry="select * from oa_login where oa_email='"+Session("email")+"';";
 var tc=false;con= Server.CreateObject("ADODB.Recordset");con.Open (qry, strConnect);if(!con.EOF){tc=(con.Fields("tc")+""=="1")? true : false;
 appRef="UCK"+con("oa_id");
 aid=con("aid")+"";
 con.Close();}%>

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
}
input[type=text]{
width:98%
}
.style7 {color: #990000}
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
</style>
<script  type="text/javascript" language="javascript">
var ua = navigator.userAgent.toLowerCase();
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
		if(obs[i].type=="radio"){
			
				if(eval("document.forms[0]."+obs[i].name+"[0].checked||document.forms[0]."+obs[i].name+"[1].checked")){
				document.getElementById("l"+obs[i].name).style.color='#00FF00';
				
			}else{
				document.getElementById("l"+obs[i].name).style.color="#FF0000";
				ret=false;
			}
			
		}
	}
	obs=document.getElementById("frm").getElementsByTagName("select");
	for(var i=0;i<obs.length;i++){
		if(obs[i].disabled){
				continue;
		}
		if(obs[i].value=="-1"){
			obs[i].style.border="2px solid #FF0000";
			if ( ua.indexOf( "msie" ) != -1 ) 
			obs[i].style.backgroundColor="#FF0000";
			ret=false;
		}else{
			obs[i].style.border="2px solid #00FF00";
			if ( ua.indexOf( "msie" ) != -1 ) 
			obs[i].style.backgroundColor="#00FF00";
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
		
		if ( ua.indexOf( "msie" ) != -1 ) 
		if(obs[i].style.backgroundColor.indexOf("rgb(0, 255, 0)")||obs[i].disabled){ 
			obs[i].style.backgroundColor=''; 
		}
	}
}

function CountWords (show_word_count, show_char_count) {
	if (show_word_count == null) {
		show_word_count = true;
	}
	if (show_char_count == null) {
		show_char_count = false;
	}
	var char_count = document.getElementById("ps1").value.length+document.getElementById("ps2").value.length+document.getElementById("ps3").value.length+document.getElementById("ps4").value.length;
	var fullStr = document.getElementById("ps1").value +" "+ document.getElementById("ps2").value+" "+document.getElementById("ps3").value+" "+document.getElementById("ps4").value+" ";
	var initial_whitespace_rExp = /^[^A-Za-z0-9]+/gi;
	var left_trimmedStr = fullStr.replace(initial_whitespace_rExp, "");
	var non_alphanumerics_rExp = rExp = /[^A-Za-z0-9]+/gi;
	var cleanedStr = left_trimmedStr.replace(non_alphanumerics_rExp, " ");
	var splitString = cleanedStr.split(" ");
	var word_count = splitString.length -1;
	if (fullStr.length <2) {
		word_count = 0;
	}
	if (word_count == 1) {
		wordOrWords = " word";
	}else {
		wordOrWords = " words";
	}
	
	if (char_count == 1) {
		charOrChars = " character";
	} else {
		charOrChars = " characters";
	}
	
	document.getElementById("wordcount").innerHTML=word_count+wordOrWords;
	if(word_count<400){
		document.getElementById('wcsav').style.color="#FF0000";
	}else{
		document.getElementById('wcsav').style.color="#00FF00";
	}
}
function sdsub(){
	document.location='nosd.asp';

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
 <div align="center">
	 <p align="center" style="margin:10px"><img src="https://www.lcuck.ac.uk/images/logo.png" ></p>
    <div  id="tc_wrap">
	 <p align="center"><strong>Terms &amp; Conditions </strong><br>
	 <span class="style1">These are the terms and conditions for use of the The London College UCK, (therein called UCK) on line application</span> </p>
	 <hr>
     </div>
<form action="save.asp" method="post" name="frm" id="frm" onSubmit="return check()">
	 <div id="cont" align="left">
     <div id="tc_wrap_c">
	   <p align="center">Use of The London College, UCK On-line applications </p><br>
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
			<li>"Personal Information" is information about you, which is subject to a privacy policy. This information may include your name, postal or e-mail address; telephone number, both home and mobile.</li>
			<li>We will not sell, trade or rent your personal information to others.</li>
		<li>Under Data Protection Act 1998 you may request UCK to provide you with details of personal information that UCK holds about you. If you request this information, then you should write to the Principal and a fee maybe chargeable for this.</li>
		<li>UCK shall have the right to terminate your use of the online system immediately if you fail to comply with either these terms or the terms and conditions for use of the website.</li>
	</ol>
    <hr> 
    </div>
    <div align="center" id="tc_wrap_s">
    <input type="checkbox" name="checkbox" value="checkbox" id="accept" onChange="if(this.checked) document.getElementById('tc_sub').disabled=0; else document.getElementById('tc_sub').disabled=1;" ><label for="accept" style="font-weight:bold"> 
    
I accept above Terms &amp; Conditions </label><br>
<br>
   <input type="button" value="Continue" disabled id="tc_sub" onClick="document.getElementById('tc_wrap').style.display='none';document.getElementById('tc_wrap_c').style.display='none';document.getElementById('tc_wrap_s').style.display='none';document.getElementById('agent_wrap').style.display=''">
    </div>
    <div align="center" style="display:none;"  id="agent_wrap">
   <h4>Please select on of the following options:</h4> 
   <table border="0">
   <tr>
   <td>
   <input name="agent" type="radio" value="0" id="a01" onChange="if(this.checked) {document.getElementById('ac_sub').disabled=0;document.getElementById('_aid').style.display='none'} else document.getElementById('ac_sub').disabled=1; " ><label for="a01">I am applying as individual.</label></td>
   </tr><tr>
   <td>
   <input name="agent" type="radio" value="1" id="a02" onChange="if(this.checked){document.getElementById('_aid').style.display=''} else document.getElementById('_aid').style.display='none';if(document.getElementById('_aid').value!='-1') document.getElementById('ac_sub').disabled=0; else document.getElementById('ac_sub').disabled=1 "><label for="a02">I am applying through an agency.</label><br>
  
   <select name="aid" style="display:none" id="_aid" onChange="document.getElementById('ac_sub').disabled=0;"> 
   <br><br>
   <option value="-1" selected disabled>Select ...</option> 
   		<%
		try{con.Close()}catch(e){}
	con.Open("select * from oa_agent where certIssueDate > DATE_ADD(NOW() ,INTERVAL -1 YEAR) order by cname ");
	while(!con.EOF){ 
		%>
        <option value="<%=con("appid")%>" ><%=con("cname")%></option> 
        <%
		con.MoveNext;  
	}  
		%> 
   </select>
 </td></tr></table><p>&nbsp;</p>
   <input type="submit" value="Continue" disabled id="ac_sub" >
   </div>
   


   <input type="hidden" name="gt" value="../app/?md=pd">
   <input type="hidden" name="md" value="tc"> 
   <input type="hidden" name="id" value="<%=Session("email")%>">
   <input type="hidden" name="remoteip" value="<%=Request.ServerVariables("remote_addr")%>">

   
   
   
   </form>
	<%}else{%>

	<div id="menu" align="left" style="width:170px; border:1px solid #666666; background-image:url(../img/bcg.png); padding:5px; float:left; margin-right:5px ">
    
	<p align="center"><img src="../img/logo.png" width="148" height="71" ><br><br>Your  Reference no.:<br>
<b><%=appRef%></b></p>
	<strong>
	<br>
	<a title="Help" href="../app"><img src="../img/png/24x24/info.png" width="24" height="24"></a>Application Menu</strong> <br>
	<br>
	<%
	var pd=false,pd1=false, pd2=false, pd3=false, pd4=false, pd5=false, pd6=false, pd7=false;
	try{con.Close()}catch(e){}
	con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd1=true}else{pd1=false}try{con.Close()}catch(e){}%>
	<%if(p=="pd"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd1){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="undefined"||p=="pd"){%>class="current"<%}%> href="?md=pd">Personal Information</a><br>
	<%con.Open("select * from oa_programme where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd2=true}else{pd2=false}try{con.Close()}catch(e){}%>
	<%if(p=="pc"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd2){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="pc"){%> class="current" <%}%> href="?md=pc">Course Choice</a><br>
	<%con.Open("select * from oa_educational where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd3=true}else{pd3=false}try{con.Close()}catch(e){}%>
	<%if(p=="edu"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd3){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="edu"){%> class="current" <%}%> href="?md=edu">Education</a><br>
		
		<%con.Open("select * from oa_qualifications where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd3=true}else{pd3=false}try{con.Close()}catch(e){}%>
	<%if(p=="qal"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd3){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="qal"){%> class="current" <%}%> href="?md=qal">Qualifications</a><br>

	
	<%con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){if(con.Fields("wexperience")+""!="null"){pd4=true}else{pd4=false}}else{pd4=false}try{con.Close()}catch(e){}%>
	<%if(p=="emp"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd4){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="emp"){%> class="current" <%}%> href="?md=emp">Employment</a><br>
	<%con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){
	var stro=new String(con.Fields("ps4")+" "+con.Fields("ps3")+" "+con.Fields("ps2")+" "+con.Fields("ps1")+"");
	var wcn=CountWords(stro);

	if(con.Fields("ps1")+""!=""&&con.Fields("ps2")+""!=""&&con.Fields("ps3")+""!=""&&con.Fields("ps4")+""!=""&& wcn ){pd5=true}else{pd5=false}}else{pd5=false}%>
	<%if(p=="st"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd5){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="st"){%> class="current" <%}%> href="?md=st">Statement</a><br>
		<%try{con.Close()}catch(e){}%>
		<%con.Open("select * from oa_referee where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd6=true}else{pd6=false}try{con.Close()}catch(e){}%>
	<%if(p=="ref"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd6){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="ref"){%> class="current" <%}%>href="?md=ref">Reference</a><br>
	<%
	var pd8=false;
	var pd88=false;
		con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){if(con.Fields("photofile")+""!="null"&&con.Fields("photofile")+""!=""){pd8=true; if(con.Fields("photofile")+""=='000.gif'){pd88=true;}}else{pd8=false}}else{pd8=false}try{con.Close()}catch(e){};
	try{
	var fs = Server.CreateObject("Scripting.FileSystemObject");var folder = fs.GetFolder(Server.MapPath("/oa/app/files/oa_doc/"+(Session("email")+"").replace(':','='))); counts=  folder.Files.Count ;
     if(counts>0){
	 	pd7=true; 
	}else{
		pd7=false;
	}
	}catch(e){pd7=false;}
	if(pd88) pd7=true;
	%>


	<%if(p=="doc"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pd7&&pd8){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="doc"){%> class="current" <%}%>href="?md=doc">Supporting Documents</a><br>
	<%pdq=false;con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){if(con.Fields("questionaire")+""!="null"){pdq=true}else{pdq=false}}else{pdq=false}try{con.Close()}catch(e){}%>
	
	<%if(p=="quest"){%><img src="../img/png/16x16/next.png" width="16" height="16"><%}else if(pdq){%><img src="../img/png/16x16/accept_page.png"><%}else{%><img src="../img/png/16x16/delete_page.png"><%}%><a <%if(p=="quest"){%> class="current" <%}%> href="?md=quest">Questionnaire</a><br>

	
	<hr noshade size="1">
	<a <%if(p=="all"){%> class="current" <%}%> href="preview" target="_blank">Application Preview</a>
	<hr noshade size="1">
<%if(pd1&&pd2&&pd3&&pd4&&pd5&&pd6&&pdq&&!Session('freeze')){%><img src="../img/png/24x24/refresh.png" style="margin-bottom:-8px "><%}else if(Session("freeze")){%><img src="../img/png/24x24/accept.png"> <%}else{%><img src="../img/png/16x16/delete.png"><%}%><a <%if(Session("freeze")){%> class="cross" <%}%> href="<%if(pd1&&pd2&&pd3&&pd4&&pd5&&pd6&&!Session('freeze')){%>send.php?md=send&email=<%=Session('email')%><%}else if(Session("freeze")){%>../process<%}else{%>#<%}%>"  >Send Application</a>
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
	var title="",gender="",fn="",mn="",ln="",ad1="",ad2="",city="",zip="",country="",dob1="",dob2="",dob3="",tel1="",tel2="",tel3="",national="",ukeu="",passno="", pex1="",pex2="",pex3="",payment="",pother="",visat="", vex1="",vex2="",vex3="",entr1="",entr2="",entr3="",criminal="",disable="",dother="", height="", head="",chest="", skype;
	var quest=new Array();
	for(var i=0;i<20;i++){quest[i]="";}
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
skype=con.Fields("skype")+"";
if(skype=="null") skype="";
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
		if(obj.options[obj.selectedIndex].value=="Yet to be applied"||obj.options[obj.selectedIndex].value=="Visa not required"){
			for(var i=0;i<obs.length;i++){
				obs[i].disabled=1;
			}
		}else if(obj.options[obj.selectedIndex].value=="Indefinite Visa"){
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
  
  
    <input type="hidden" name="agentID" value="<%=aid%>">
    
	<fieldset><legend>Personal Details</legend>
<table  align="center" cellpadding="1" cellspacing="0">
    <tr valign="top"> 
      <td> <div align="right"><strong>Title&nbsp;</strong></div></td> 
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
      <td > <div align="right"><b>Gender </b></div></td>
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
      <td> <div align="right"><strong>First Name</strong>&nbsp;</div></td> 
      <td> <input name="first_name" type="text" id="first_name" value="<%=fn%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Middle Name&nbsp;</div></td> 
      <td> <input name="middle_name" type="text" id="nc" value="<%=mn%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right"><strong>Family Name</strong>&nbsp;</div></td> 
      <td> <input name="last_name" type="text" id="last_name" value="<%=ln%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right"><strong>Address</strong>&nbsp;</div></td> 
      <td> <input name="address_1" type="text" id="address_1" value="<%=ad1%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Address (line 2) &nbsp;</div></td> 
      <td> <input name="address_2" type="text" id="nc" value="<%=ad2%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right"><strong>City</strong>&nbsp;</div></td> 
      <td> <input name="city" type="text" id="city" value="<%=city%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Zip/Post Code&nbsp;</div></td> 
      <td> <input name="postcode" type="text" id="nc" value="<%=zip%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td><div align="right"><strong>Country of Residence</strong>&nbsp;</div></td> <td>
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
      <td> <div align="right"><strong>Date of Birth</strong>&nbsp;</div></td> 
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
 


    <tr valign="top"> 
      <td> <div align="right"><strong>Telephone (Day)</strong>&nbsp;</div></td> 
      <td> <input name="phone_day"  type="text"  value="<%=tel1%>" size=20 maxlength=255 > </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Telephone (Mob)&nbsp;</div></td> 
      <td> <input name="phone_mob" type="text" id="nc" value="<%=tel2%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Telephone (Eve)&nbsp;</div></td> 
      <td> <input name="phone_eve" type="text" id="nc" value="<%=tel3%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
	<tr valign="top"> 
      <td> <div align="right">Skype Name</div></td> 
      <td> <input name="skype" type="text" id="nc" value="<%=skype%>" size=20 maxlength=255 length=255> </td> 
    </tr> 
</table>
</fieldset><fieldset>
<legend>Personal Status </legend>
<table  align="center" cellpadding="1" cellspacing="0"> 
	<tr valign="top"> 
      <td> <div align="right"><strong>Nationality<br> 
            <span class="style1">(as on Passport)</span></strong>&nbsp;</div></td> 
      <td width="315"> <select name="nationality" size="1" onChange="if(this.options[this.selectedIndex].title=='UK/EU'){eu(true)}else{eu(false)}" id="nat">
	  <option value="-1"> - Select - </option>
	  <option value="222" title="UK/EU" >United Kingdom</option>
		  <%objConn2.MoveFirst();while(!objConn2.EOF ){%>
          <option value="<%=objConn2.Fields("id")%>" title="<%if(objConn2.Fields("cid")+""!="null"){%>UK/EU<%}else{%>International<%}%>" <%if(objConn2.Fields("id")+""==national){%> selected <%}%>><%=objConn2.Fields("countries")%></option>
          <%objConn2.MoveNext;}objConn2.Close();%>
        </select></td> 
    </tr> 
	<tr style="display:none "><td><div align="right"><strong>UK/EC National?</strong>&nbsp;</div></td>
	<td><select  name="euuk" id="euuk"><option value="-1" selected>-- Select --</option><option value="1" <%if(ukeu=="1"){%> selected <%}%>>Yes</option><option value="0" <%if(ukeu=="0"){%> selected <%}%>>No</option></select></td></tr>
		
		<tr valign="top"> 
      <td> <div align="right"><strong>Passport Number</strong>&nbsp;</div></td> 
      <td> <input type="text" name="passno" value="<%=passno%>"> </td> 
    </tr>
		<tr valign="top"> 
      <td><div align="right"><strong>Passport Expiry date</strong>&nbsp;</div></td> 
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
  <%for(var i= d.getYear()-1;i<=d.getYear()+50;i++){%>
  <option value="<%=i%>" <%if(i+""==pex3){%> selected <%}%>><%=i%></option>
  <%}%>
</select></td> 
    </tr> 
</table>
</fieldset>
<fieldset id="visad">
<legend>Visa Details <span class="style1">(International Students Only) </span></legend>
<table align="center" cellpadding="1" cellspacing="0"> 
	
		<tr><td><div align="right" id="vt"><strong>Visa Type</strong>&nbsp;</div></td>
	<td width="315"><select name="visa" id="visa" onChange="visat(this,'vex1');visat(this,'vex2')" >
	<option value="-1">-- select visa type --</option>
	<%if(visat!=""){%><option value="<%=visat%>" selected><%=visat%></option><%}%>
	<option value="Visa not required">Visa not required</option>
	<option value="Yet to be applied">Yet to be applied</option>
	<option value="Student Visa (T4)">Student Visa (T4)</option>
	<option value="Dependent Visa">Dependent Visa</option>
	<option value="Civil Partnership">Civil Partnership</option>
	<option value="Working Visa">Working Visa</option>
	<option value="Working Visa (T1)">Working Visa (T1)</option>
	<option value="Working Visa (T2)">Working Visa (T2)</option>
	<option value="Working Visa (T5)">Working Visa (T5)</option>
	<option value="Indefinite Visa">Indefinite Visa</option>
	<option value="Ancestry Visa">Ancestry Visa</option>
	<option value="Diplomat">Diplomat</option>	
	</select></td></tr>
	<tr id="vex1"><td><div align="right" id="vex"><strong>Visa Expiry</strong>&nbsp;</div></td>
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
      <td> <div align="right"><strong>Last date of entry to the EU</strong><br>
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
</fieldset><fieldset>
<legend>Payment of Fees</legend>
<table  align="center" cellpadding="1" cellspacing="0" width="100%"> 
<tr valign="top">
<td ><strong>Who is expected to pay your fees</strong></td>

      <td >
	  <select name="fee" onClick="if(this.value!='other'){document.getElementById('other').style.display='none';document.getElementById('ov').disabled=1}else{document.getElementById('other').style.display='';document.getElementById('ov').disabled=0}">
	  <option value="-1">-- select --</option>
	  <option value="self" <%if(payment=="self"){%> selected <%}%>>Yourself/Relative</option>
	  <option value="employer"  <%if(payment=="employer"){%> selected <%}%>>Employer</option>
	  <option value="cdl"  <%if(payment=="cdl"){%> selected <%}%>>CDL (Career Development Loan)</option>
	  <option value="other"  <%if(payment=="other"){%> selected <%}%>>Other (please state below)</option>
	  </select>
	   </td> 
    </tr> 
	<tr id="other" <%if(payment!="other"){%> style="display:none " <%}%>><td><div align="right"><strong>Please specify <span class="style1">(other)</span> </strong>&nbsp;</div></td>
	  <td width="315"><input <%if(payment!="other"){%> disabled <%}%> type="text" name="fee_other" id="ov" value="<%=pother%>"></td>
	</tr> 
</table>
</fieldset>

<fieldset>
<legend>Other information </legend>
<p class="style1">Please provide your measurements for the graduation ceremony</p>
<table  align="center" cellpadding="1" cellspacing="0" width="100%"> 
<tr valign="top">
<td align="right" ><strong>Height (cm)</strong></td>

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
	<tr id="xx"><td><div align="right"><strong>Head circumference&nbsp;</strong></div></td>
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
	<tr id="other"><td><div align="right"><strong>Chest</strong>&nbsp;</div></td>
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
</fieldset><br>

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
	<%}else if(tc&&p=="pc"){%>
	<% 
  
if (Session("email") == "" || Session.SessionID!=Session("id")){
Response.Redirect ("login.asp?r=exp");
Response.End;
}


var objProgId = Server.CreateObject("ADODB.Recordset");
		strSource1 = "SELECT concat(programmeindex.prog_sname,' (',Replace(Replace(awards.award_sname,' ',''),'AccesstoHE','Access to HE'), ')') as prg, programmeindex.prog_id  FROM programmeindex join progdesc on prog_id=pid, awards WHERE pub=1 and programmeindex.p_award_id = awards.award_id and dsc=0 group by prg ORDER BY  programmeindex.prog_sname, awards.award_sname ;";
		objProgId.Open (strSource1, strConnect);

//programme selection

		var qry = "SELECT programmeindex.prog_sname, programmeindex.prog_id, awards.award_sname, mode, entry_point, starting_year FROM programmeindex, awards, oa_programme WHERE programmeindex.p_award_id = awards.award_id and oa_programme.prog_id=programmeindex.prog_id and oa_email='"+Session("email")+"'";
		var con = Server.CreateObject("ADODB.Recordset");
		
		var qry5 = "SELECT * from modes";
		var con5 = Server.CreateObject("ADODB.Recordset");
		con5.Open(qry5, strConnect);
		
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
	<legend>Course Choice </legend> 
    <table  align="center" cellpadding="1" cellspacing="0" width="100%">
    <tr valign="top"> 
      <td width="137"> <div align="right"><strong>Course</strong></div></td> 
      <td width="337"> <select name="prog_id" id="prog_id" onChange="if(this.value!='-1'){document.getElementById('smode').disabled=0;document.getElementById('smode').title='';ajax('oa/app/getmode.asp?pid='+this.value,'smode')}" style="width:330px">
        <option value="-1"  selected disabled>-- Select --</option>
        <%
	  while (!objProgId.EOF){
	  if ((objProgId.Fields("prg")+"").indexOf("(PhD)")>=0 || (objProgId.Fields("prg")+"").indexOf("()")>=0){
	  objProgId.MoveNext;
	  continue;
	  }
	  %>
	 <option <%if(cr==objProgId.Fields("prog_id")+""){%> selected <%}%> value='<%=objProgId.Fields("prog_id") %>'><%= objProgId.Fields("prg")%></option>
	  <%objProgId.Movenext;
	  }
	  objProgId.Close;
		%>
      </select> </td> 
    </tr> 
	<tr >
      <td > <div align="right"><strong>Mode&nbsp;of&nbsp;Study</strong></div></td>
      <td >
        <select name="mode" id='smode' disabled>
          <option value="-1" disabled selected>-- Select --</option>
          <%while(!con5.EOF){%>
          <option value="<%=con5('short')%>" <%if(mode==con5('short')+""||mode==con5('equiv')+""||mode==con5('equiv2')+""){%> selected <%}%> ><%=con5("full")%></option>
	    <%con5.MoveNext;}
		try{con5.Close()}catch(e){}
		%>
        </select>
        <script language="javascript">
		if(document.getElementById('prog_id').value!='-1'){
			document.getElementById('smode').disabled=0;
			document.getElementById('smode').title='';
		}else{
			document.getElementById('smode').disabled=1;
			document.getElementById('smode').title='Please select course first';
		}
			
		</script>
      </td>
    </tr>
    <tr valign="top"> 
      <td> <div align="right"><strong>Entry&nbsp;Point&nbsp;(term)</strong>&nbsp;</div></td> 
      <td> <select name="entry_point">
        <option value="-1" disabled selected> - Select -</option>
        <option value="Autumn" <%if(entry=="Autumn"){%> selected <%}%>>Autumn (September)</option>
        <option value="Spring" <%if(entry=="Spring"){%> selected <%}%>>Spring (February)</option>
      </select> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right"><strong> Year</strong>&nbsp;</div></td> 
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
	<legend>Most Recent School Attended</legend>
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
        <td width="29%" >
          <div align="right"><strong> School/College Name</strong></div></td>
        <td width="71%" >
          <input name="school_name" type="text" id="school_name" size=20 maxlength=255 length=255 <%if (saved){ %> value="<%=sch%>" <%}%>>
        </td>
      </tr>
      <tr >
        <td >
          <div align="right"><strong>Address</strong></div></td>
        <td ><input name="address_1" type="text" id="address_122" size=20 maxlength=255 length=255 <%if (saved){ %> value="<%=ad1%>" <%}%>></td>
      </tr>
      <tr >
        <td >
          <div align="right">Address <span class="style1">(line 2)</span></div></td>
        <td ><input name="address_2" type="text" id="nc" size=20 maxlength=255 length=255 <%if (saved){ %> value="<%=ad2%>" <%}%>></td>
      </tr>
      <tr >
        <td >
          <div align="right"><strong>City</strong></div></td>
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
        <td >
          <div align="right"><strong>Country</strong></div></td>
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
        <td >
          <div align="right"><strong>Course</strong></div></td>
        <td ><input type="text" name="programme" <%if (saved){ %> value="<%=prg%>" <%}%>></td>
      </tr>
      <tr >
        <td >
          <div align="right"><strong>Mode&nbsp;of&nbsp;Study</strong></div></td>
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
          <div align="right"><strong>From </strong><span class="style1">(Date)</span></div></td>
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
          <div align="right"><strong>To </strong><span class="style1">(Date)</span></div></td>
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


<br><br>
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
	<legend>Qualification(s) Obtained</legend>
    <table  align="center" cellpadding="1" cellspacing="0" width="100%">
      <tr valign="top">
        <td width="35%" >
          <div align="right"><strong> School/College </strong></div></td>
        <td style="display:block"><input type="hidden" name="educational_id" value="<%=eid%>"><input type="text" name="name" id="nc" readonly style="width:68%" value="<%=school%>"><input type="button" name="ed" onClick="document.location='?md=edu'" value="Edit"></td>
      </tr>
      <tr >
        <td >
          <div align="right"><strong>Examination type</strong></div></td>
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
          <div align="right"><strong>Examination type</strong> <span class="style1">(other)</span></div></td>
        <td ><input name="type_other" disabled type="text" id="ov" size=20 maxlength=50 length=50></td>
      </tr>
      <tr >
        <td >
          <div align="right"><strong>Subject/Exam Name </strong></div></td>
        <td ><input name="name" type="text" id="name" size=20 maxlength=255 length=255></td>
      </tr>
      <tr >
        <td >
          <div align="right"><strong>Grade</strong></div></td>
        <td ><input name="grade" type="text" id="grade" size=4 length=4></td>
      </tr>
      <tr >
        <td >
          <div align="right"><strong>Year of Examination</strong> </div></td>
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
  <div align="left"><img src="../img/png/16x16/info.png" width="16" height="16">You can save more than one qualification</div>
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
	<legend>Work experience <span class="style1">(if applicable)</span></legend>
    <textarea  id="nc" name="wexperience" rows="7" style="width:100%; " ><%=expr%></textarea>
    <input type="checkbox" name="na" <%=check%>  value="checkbox" onClick="if(this.checked){document.getElementById('nc').value='N/A';document.getElementById('exex').style.display='none'}else{document.getElementById('nc').value='';document.getElementById('exex').style.display=''}"> Not Applicable
</fieldset>

<br><br>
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
	<legend>Personal Statement <span class="style1">(minimum 400 words) </span><br>
	<strong class="current">- Word Count:</strong> <span id="wordcount"></span></legend>
	<ol class="style1" style="margin-left:0px; padding-left:10px ">
	<li>Your reasons for choosing the award/course of study</li>
    <textarea id="ps1" name="ps1" rows="5" style="width:100%; " onChange="CountWords(1, 0)" onKeyPress="onchange()" ><%=ps1%></textarea><br><br>
	<li>The knowledge, skills and positions of responsibility you have obtained through your work and/or education, which may be relevant to your chosen course</li>
    <textarea id="ps2" name="ps2" rows="5" style="width:100%; "  onChange="CountWords(1, 0)" onKeyPress="onchange()" ><%=ps2%></textarea><br><br>
	<li>The challenges facing you in your studies, work or personal career development</li>
    <textarea id="ps3" name="ps3" rows="5" style="width:100%; "  onChange="CountWords(1, 0)" onKeyPress="onchange()" ><%=ps3%></textarea><br><br>
	<li>Your future career plans</li>
    <textarea id="ps4" name="ps4" rows="5" style="width:100%; "  onChange="CountWords(1, 0)" onKeyPress="onchange()" ><%=ps4%></textarea><br><br>
	</ol>
	</fieldset>
	<fieldset><legend>Additional Information</legend>
	  Do you have any criminal convictions? 
      <select name="na" id="na" onChange="if(this.value!='Yes'){document.getElementById('znc2').style.display='none';document.getElementById('znc').value='No'}else{document.getElementById('znc2').style.display='';document.getElementById('znc').value=''}">
          <option value="-1" <%if(ps5==""){%>selected<%}%> disabled>-- Select --</option>
          <option <%if(ps5!="No" && ps5!=""){%>selected<%}%>>Yes</option>
          <option <%if(ps5=="No"){%>selected<%}%>>No</option>
        </select>
      <br>
	<span class="style1" id="znc2" <%if(ps5=="No" || ps5==""){%> style="display:none"<%}%>>
	 (please state if you selected YES) 
    <textarea id="znc" name="ps5" rows="3" style="width:100%; " ><%=ps5%></textarea>
    </span><br>
    <br>
    Do you have any disability needs? <select name="na2" id="na2" onChange="if(this.value!='Yes'){document.getElementById('znc3').style.display='none';document.getElementById('znc1').value='No'}else{document.getElementById('znc3').style.display='';document.getElementById('znc1').value=''}">
          <option value="-1" <%if(ps6==""){%>selected<%}%> disabled>-- Select --</option>
          <option <%if(ps6!="No" && ps6!=""){%>selected<%}%>>Yes</option>
          <option <%if(ps6=="No"){%>selected<%}%>>No</option>
        </select><br>
    <span class="style1" id="znc3" <%if(ps6=="No" || ps6==""){%> style="display:none"<%}%>>
	 (please state if you selected YES) 
    <textarea id="znc1" name="ps6" rows="3" style="width:100%; " ><%=ps6%></textarea><br>
   
	</span>
</fieldset>
<br>
	<div align="center">
<input name="reset" type="reset" value="&nbsp;Cancel&nbsp;" onClick="CountWords(1, 0)">
<input name="save" type="submit" id="wcsav"  value=" Save " onclick="">
<script language="javascript">CountWords(1, 0)</script>
</div>
</form>
 <%if(!pd1){%><script language="javascript">setTimeout("alert('Please complete - Personal Information - section first'); document.location='../app/?md=pd'",500)</script><%}%>
<%}else if(tc&&p=="ref"){%>
<form  name="frm" id="frm" action="_ref.asp" method="post" onSubmit="return check()">
<fieldset>
	<legend>Referee(s) </legend>
    <table  align="center" cellpadding="1" cellspacing="0" width="100%">
      <tr valign="top">
        <td width="29%" >
          <div align="right"><strong> Referee Name</strong></div></td>
        <td width="71%" ><input name="name" type="text" id="name2" size=50 maxlength=50 length=255>
        </td>
      </tr>
	  <tr >
        <td >
          <div align="right"><strong> Relationship</strong></div></td>
        <td  ><input name="relationship" type="text" id="relationship" size=20 maxlength=20 length=50>
        </td>
      </tr>
	    <tr >
        <td >
          <div align="right"><strong> Address</strong></div></td>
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
          <div align="right"><strong> City</strong></div></td>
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
        <td >
          <div align="right"><strong> Country</strong></div></td>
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
        <td >
          <div align="right"><strong> Phone</strong></div></td>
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
<div style="background-color:#FFFFCC; border:1px solid #999999; width:500px "><img src="../img/png/16x16/info.png" width="16" height="16">You can save more than one referee </div>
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
		gender=objConn.Fields("gender")+"";
		fle=(objConn.Fields("photofile")+"").replace(/null/g,"").replace(':','=');
			if(objConn.Fields("doc")+""=="1"){
				doc="1";
			}
		}else{
		fle=""
		gender="";
		}
		}catch(e){}
%>
<fieldset><legend><img src="../img/png/16x16/info.png">Info</legend><p style="font-size:90% ">In Addition to your application you also need to attach documents listed below.</p><ul class="style1" style="padding-left:10px; margin-left:10px; "><li>Passport size photography</li><li>Qualifications obtained to date e.g. copies of certificates, academic transcripts etc.</li>
  <li>Proof of address (driving licence, bank statement, bill etc) </li>
  <li>Copy of your passport / visa </li>
  <li>For international applicants, proof of proficiency in English e.g. IELTS, TOEFL, Cambridge Examinations or other (<a href="http://www.lcuck.ac.uk/?pg=prospective/english" target="_blank">see the full list</a>).

   </li>
  </ul> <p  class="style1">We cannot process your application for admission unless we have received   your qualifications and passport copies. <br>
    If you have difficulty submitting your documents on-line please e-mail   us on <a href="mailto:admissions@lcuck.ac.uk">admissions@lcuck.ac.uk</a></p>
</fieldset>
<p>&nbsp;</p>
<!--<p>
  <input type="checkbox" name="checkbox2" value="checkbox" id="checkbox1" onClick="if(this.checked){document.getElementById('submit').disabled=0;document.getElementById('image').style.display='none';document.getElementById('image2').style.display='none'}else{document.getElementById('submit').disabled=1;document.getElementById('image').style.display='';document.getElementById('image2').style.display=''}">
  
  I will bring orginals during the enrollment week. <br>
  <input type="button" name="Submit" value="Submit" id="submit" disabled onClick="sdsub()">
  <br>
</p>
-->
<fieldset id="image">
	<legend><b>Your picture</b></legend> 
    <div class="style1" style='background-color:#ffc; border:1px solid #888; position:relative'><img src="../img/png/16x16/info.png" alt="" width="16" height="16" style=''><strong>(Accepted formats: JPG, GIF; Max File Size: 250Kb) </strong><br>
	<b>Note:</b> Your passport size photo is compulsory; we will use it to produce your Student ID card. If you need to crop/reduce size of your photo you may use one of the free online services (e.g. <a href="http://www.picresize.com" target="_blank">http://www.picresize.com</a>) or software on your computer  (e.g. Paint, Photoshop etc.)<br>
	<b>Please <u>do not upload your documentation here</u>, only photos are accepted!</b><br>	
	To upload your supporting documents please use section below.</div>
    <br>
	<%if(fle==""){%><%if(gender=="Male"){%><%=gender%><img src="_sys/male.png" width="128" height="128" style="float:left"><%}else if(gender=="Female"){%><img src="_sys/female.png" width="128" height="128" style="float:left"><%}%>
    <form action="files/upload_file.php?id=<%=Session("email")%>"  method="post"  name="image" enctype='multipart/form-data' >
						<strong>Photo file :</strong>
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
var folder = fs.GetFolder(Server.MapPath("/oa/app/files/oa_doc/"+(Session("email")+"").replace(':','=')));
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
<br>
<br>
<br>
<fieldset id="image2">
  <legend><strong>Your supporting document (s) </strong></legend>
<div class="style1" style='background-color:#ffc; border:1px solid #888; position:relative'><img src="../img/png/16x16/info.png" alt="" width="16" height="16" style=''><strong>(Accepted formats: RTF, DOC, DOCX, PDF, JPG; Max File Size: 5 MB, Max Total Size 10 MB)</strong><br>
<b>Note: </b> <u>Please upload your <em><u>supporting </u></em> documents only. You must upload at least one document to continue with your application.</u><b> <br>
Do not upload your picture here</b>.
To upload you picture please use section above. </div> <br>

    
	<% var siz=0;
	try{siz=Math.round(folder.Size / 1024)}catch(e){siz=0}
	if(siz<12000){%><form action="files/upload_file.php?id=<%=Session("email")%>&doc=1"  method="post" name="image"  enctype='multipart/form-data' >
						<strong>File to upload:</strong>
	                    <input type="file" name="file" id="file"  onChange="javascript:document.getElementById('uf').disabled=false" >
							<input id="uf" type="submit" name="submit" value="Upload file"  disabled > 
 </form>
 <%}else{%>
 <p><img src="../img/png/16x16/warning.png" width="16" height="16">You have used all available space for your documents.</p>
 <%}%>
<%if(fle=='000.gif'){%>
  <script language="javascript">
  document.getElementById("checkbox1").checked=1;
  document.getElementById("checkbox1").onclick();
  </script>
  <%}%>
<%if(doc=="1"){%>
<%=allfiles%>
<%}%>
</fieldset>
 <%if(!pd1){%><script language="javascript">setTimeout("alert('Please complete - Personal Information - section first'); document.location='../app/?md=pd'",500)</script><%}%>


<%}else if(tc&&p=="quest"){%>



<% 
try{con.Close()}catch(e){}
	con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);
	if(!con.EOF){
		q=con.Fields("questionaire")+"";
		
		if(q!="null"){
			quest=new String(q).split("|") ;
		}
}

try{con.Close()}catch(e){}
 %>

<form  name="frm" id="frm"  action="../_contact.asp?task=quest" method="post" onSubmit="return check(0)"> 
<fieldset style="width:90% ">
<legend class="style7"><strong>Student Questionnaire* </strong></legend>

<ol>
  <li>
    <div align="left">What made you choose The London College UCK as your higher education institution?<br>
        <textarea name="q1" style="width:100% "><%=quest[0]%></textarea>
        <br>
        <br>
      </div>
  </li>
  <li>
    <div align="left">What is your career objective on completion of course?<br>
        <textarea name="q2" style="width:100% "><%=quest[1]%></textarea>
      </div>
  </li>
  <br>
  <br>

  <li>
    <div align="left">Were you fully informed counsellor / representative about The London College and the programmes offered?<br>
        <strong><span  id="lq3">
        <input name="q3" type="radio" value="1" <%if(quest[2]=="1"){%> checked <%}%>>
        Yes &nbsp;&nbsp;&nbsp;
        <input name="q3" type="radio" value="0" <%if(quest[2]=="0"){%> checked <%}%>> 
        No</span>
        </strong><br>
        <br>
      </div>
  </li>
  <li>
    <div align="left" >Are you aware that The London College will not find you part time work or offer placement services during your course of study?<br>
        <strong><span  id="lq4">
        <input name="q4" type="radio"  value="1" <%if(quest[3]+""=="1"){%> checked <%}%> >
        Yes &nbsp;&nbsp;&nbsp;
        <input name="q4" type="radio" value="0" <%if(quest[3]+""=="0"){%> checked <%}%>>
        No</span> </strong><br>
	
        <br>
      </div>
  </li>
  <li>
    <div align="left" >Are you aware of your fee structure and 


 instalments

 plan?<br>
      <strong><span  id="lq5">
      <input name="q5" type="radio" value="1" <%if(quest[4]=="1"){%> checked <%}%>>
Yes &nbsp;&nbsp;&nbsp;
<input name="q5" type="radio" value="0" <%if(quest[4]=="0"){%> checked <%}%>>
No </span></strong>      <br>
<br>
      </div>
  </li>
  <li>
    <div align="left" >Are you aware that as per the Tier 4 student visa guidelines you are required to demonstrate funds which includes first year of your tuition fees and nine months of living expense i.e &pound;9000 if applying from outside UK or 2 months of living expense i.e &pound;1600 if you are applying within the UK for continuous period of 28 days?<br>
      <strong><span  id="lq6">
      <input name="q6" type="radio" value="1" <%if(quest[5]=="1"){%> checked <%}%>>
Yes &nbsp;&nbsp;&nbsp;
<input name="q6" type="radio" value="0" <%if(quest[5]=="0"){%> checked <%}%>>
No </span></strong>      <br>
<br>
    </div>
  </li>
  <li>
    <div align="left" >Are you aware that the fee paid will only be refunded in case of your visa being refused?<br>
      <strong><span  id="lq7">
      <input name="q7" type="radio" value="1" <%if(quest[6]=="1"){%> checked <%}%>>
Yes &nbsp;&nbsp;&nbsp;
<input name="q7" type="radio" value="0" <%if(quest[6]=="0"){%> checked <%}%>>
No </span></strong>      <br>
<br>
    </div>
  </li>
  <li>
    <div align="left" >      Are you aware that attendance is compulsory and you should maintain a minimum of 90% through  your study at The London College UCK? (Failure to achieve this can lead to your registration on the course being terminated.)<br>
      <strong><span  id="lq8">
      <input name="q8" type="radio" value="1" <%if(quest[7]=="1"){%> checked <%}%>>
Yes &nbsp;&nbsp;&nbsp;
<input name="q8" type="radio" value="0" <%if(quest[7]=="0"){%> checked <%}%>>
No </span></strong>      <br>
<br>
    </div>
  </li>
  <li>
    <div align="left">       Are you aware that you cannot change or defer the course without prior written permission from the college?<br>
      <strong><span  id="lq9">
      <input name="q9" type="radio" value="1" <%if(quest[8]=="1"){%> checked <%}%>>
Yes &nbsp;&nbsp;&nbsp;
<input name="q9" type="radio" value="0" <%if(quest[8]=="0"){%> checked <%}%>>
No</span></strong>      <br>

    <br>
    </div>
  </li>
  <li>
      <div align="left" >        Are you aware that you should have sufficient funds to cover your living expenses and should not rely on any part time jobs
                    for the same? Are you aware that The London College UCK does not encourage students to work part time during weekdays?<br>
                    <strong><span  id="lq11">
                    <input name="q11" type="radio" value="1" <%if(quest[10]=="1"){%> checked <%}%>>
Yes &nbsp;&nbsp;&nbsp;
<input name="q11" type="radio" value="0" <%if(quest[10]=="0"){%> checked <%}%>>
No </span></strong>                    <br>
<br>
      </div>
  </li>
  <li>
    
      <div align="left" >        Are you aware that there is a resit fee for the students who do not clear their modules in the first attempt?<br>
        <strong><span  id="lq12">
        <input name="q12" type="radio" value="1" <%if(quest[11]=="1"){%> checked <%}%>>
Yes &nbsp;&nbsp;&nbsp;
<input name="q12" type="radio" value="0" <%if(quest[11]=="0"){%> checked <%}%>>
No </span></strong>        <br>
<br>
    </div>
  </li>
  <li>
    <div align="left">
            Are you aware that you are required to purchase necessary core text books and a laptop / personal computer for study purposes?<br>
            <strong><span  id="lq13">
<input name="q13" type="radio" value="1" <%if(quest[12]=="1"){%> checked <%}%> >
Yes &nbsp;&nbsp;&nbsp;
<input name="q13" type="radio" value="0" <%if(quest[12]=="0"){%> checked <%}%>>
No </span></strong>            <br>
<br>
      </div>
  </li>
  <li>
    <div align="left" >
   Were you a previous student at The London College UCK?<br>
   <strong><span  id="lq14">
   <input name="q14" type="radio" value="1" <%if(quest[13]=="1"){%> checked <%}%>  onClick="if(this.checked){document.forms[0].q14a.id=''}">
Yes &nbsp;&nbsp;&nbsp;
<input name="q14" type="radio" value="0" <%if(quest[13]=="0"){%> checked <%}%>  onClick="if(this.checked){document.forms[0].q14a.id='nc'}">
No </span></strong>   <strong> </strong> &nbsp;&nbsp;&nbsp;&nbsp; If yes, give details<br> 
<input type="text" name="q14a"  value="<%if(quest[13]=="1"){%><%=quest[14]%><%}%>" <%if(quest[13]=="0"){%> id="nc" <%}%>>
<br>
<br>
      </div>
  </li>
  <li>
    <div align="left">
          Have you ever been refused a visa to any country (including UK)? <br>
        <strong><span  id="lq15">
          <input name="q15" type="radio" value="1" <%if(quest[15]=="1"){%> checked <%}%> onClick="if(this.checked){document.forms[0].q15a.id=''}">
Yes &nbsp;&nbsp;&nbsp;
<input name="q15" type="radio" value="0" <%if(quest[15]=="0"){%> checked <%}%> onClick="if(this.checked){document.forms[0].q15a.id='nc'}">
No </span></strong>      &nbsp;&nbsp;&nbsp;&nbsp;      
          If yes, briefly indicate the reasons for the refusal:<br>
          <input type="text" name="q15a" value="<%if(quest[15]=="1"){%><%=quest[16]%><%}%>">
          <br>
          <br>
      </div>
  </li>
  <li>
      <div align="left">        Are you aware that The London College UCK will inform the relevant immigration and Home Office authorities of your registration, attendance and progression details?<br>
        <strong><span  id="lq16">
        <input name="q16" type="radio" value="1" <%if(quest[17]=="1"){%> checked <%}%>>
Yes &nbsp;&nbsp;&nbsp;
<input name="q16" type="radio" value="0" <%if(quest[17]=="0"){%> checked <%}%>>
No </span></strong> &nbsp;&nbsp;&nbsp;&nbsp; <br>
      </div>
   
  </li>
</ol>
<div align="center"><span class="style7">* <em> All items are compulsory</em></span><br>
    <br>
</div>
<div align="center">
  <input name="reset2" type="reset" value="&nbsp;Cancel&nbsp;">
  <input name="save2" type="submit" value=" Save " onMouseOver="if(document.forms[0].q14[1].checked){document.forms[0].q14a.id='nc'};if(document.forms[0].q15[1].checked){document.forms[0].q15a.id='nc'}">
</div>
</fieldset>
</form>
<%}else if(tc&&p=="sent"){%>
<p>Congratulations. You have successfully submitted your application. Please allow 3 to 4 working days to process your application.</p>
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