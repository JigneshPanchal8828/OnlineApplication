<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>


<%
if (Session("id")==Session.SessionID && Session("email")+""!="undefined"&&Session("email")+""!="" ){
}else{
Response.Redirect("../../../?r=exp")
}
%>
<%var p=Request.QueryString("md")+"";
var con = Server.CreateObject("ADODB.Recordset");
%>
<%
function zero(obj1,obj2,obj3){
	o1=(obj1.length==1)? "0"+obj1 : (obj1.length==0)? "" : obj1;
	o2=(obj2.length==1)? "0"+obj2 : (obj2.length==0)? "" : obj2;
	o3=(obj3.length==1)? "0"+obj3 : (obj3.length==0)? "" : obj3;
	if((o1+o2+o3).length==0){
		return "";
	}else{
		return o1+"/"+o2+"/"+o3;
	}
}%>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head><!-- #include file="header-admin.inc" -->
<link href='oa2.css' rel='stylesheet' type='text/css'>
<title>UCK, Online Application</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">

<style type="text/css">
p{
margin:3px 0px 3px 0px; font-size:80%;
}
ul{
margin-top:0px; margin-bottom:0px; padding-bottom:0px; padding-top:0px;
}
li{
font-size:90%;
}
blockquote{
margin-top:0px; margin-bottom:0px; padding-bottom:0px; padding-top:0px;
}
td{
vertical-align:middle;
font-size:90%;
}
table{
border:1px solid #666666;
border-collapse:collapse;
font-size:92%;
background-color:#FFFFFF;
width:90%;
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
padding:8px; margin-left:10px;  width:90%;
}
#menu a:hover{color:#0099FF; text-decoration:underline}
.current{
	color:#FF0000
}
fieldset{
	width:98%;
}
legend{
font-size:90%;
}
.style9 {font-size: 80%; font-style: italic; font-weight: bold; }
</style>
</head>
<body style="font-family:Arial, Helvetica, sans-serif; text-align:center"> 
<%try{%>
<h4>Application Preview</h4>
<!-- #include file="ssl-js.inc" -->
<div id="cont" align="center">
	<%// Personal Information
	var title="",gender="",fn="",mn="",ln="",ad1="",ad2="",city="",zip="",country="",dob1="",dob2="",dob3="",tel1="",tel2="",tel3="",national="",ukeu="",passno="", pex1="",pex2="",pex3="",payment="",pother="",visat="", vex1="",vex2="",vex3="",entr1="",entr2="",entr3="",criminal="",disable="",dother="",referredval="";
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
referredval=con.Fields("referred")+"";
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
		if(obj.options[obj.selectedIndex].value=="Yet to be applied"){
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
	<fieldset><legend><strong>Personal Details</strong></legend>
<table  align="center" cellpadding="1" cellspacing="0" border="1">
    <tr valign="top"> 
      <td width="180" bgcolor="#EEEEEE"> <div align="right"><strong>Title&nbsp;</strong></div></td> 
      <td><%=title%></td> 
    </tr> 
	<tr >
      <td bgcolor="#EEEEEE" > <div align="right"><strong>Gender </strong></div></td>
      <td ><%=gender%></td>
    </tr>
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>First Name&nbsp;</strong></div></td> 
      <td><%=fn%></td> 
    </tr> 
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Middle Name&nbsp;</strong></div></td> 
      <td><%=mn%></td> 
    </tr> 
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Family Name&nbsp;</strong></div></td> 
      <td><%=ln%></td> 
    </tr> 
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Address&nbsp;</strong></div></td> 
      <td><%=ad1%></td> 
    </tr> 
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Address (line 2) &nbsp;</strong></div></td> 
      <td><%=ad2%></td> 
    </tr> 
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>City&nbsp;</strong></div></td> 
      <td><%=city%></td> 
    </tr> 
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Zip/Post Code&nbsp;</strong></div></td> 
      <td><%=zip%></td> 
    </tr> 
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"><div align="right"><strong>Country of Residence&nbsp;</strong></div></td><td><%=country%></td>
    </tr>
		<tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Date of Birth <span class="style1">(dd/mm/yyyy)&nbsp;</span></strong></div></td> 
      <td><%=zero(dob1,dob2,dob3)%></td> 
    </tr>
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Telephone (Day)&nbsp;</strong></div></td> 
      <td><%=tel1%></td> 
    </tr> 
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Telephone (Mob)&nbsp;</strong></div></td> 
      <td><%=tel2%></td> 
    </tr> 
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Telephone (Eve)&nbsp;</strong></div></td> 
      <td><%=tel3%></td> 
    </tr> 
</table>
</fieldset><fieldset>
<legend><strong>Personal Status </strong></legend>
<table  align="center" cellpadding="1" cellspacing="0" border="1"> 
	<tr valign="top"> 
      <td width="180" bgcolor="#EEEEEE"> <div align="right"><strong>Nationality<br> 
            <span class="style1">(as on Passport)</span></strong>&nbsp;</div></td>
	<%
	qry="select * from oa_countries where id="+national+";";
	var con = Server.CreateObject("ADODB.Recordset");		
	con.Open(qry,strConnect);
	if(!con.EOF){
		national=con.Fields("countries")+"";
	}
	try{con.Close()}catch(e){}
	%>
			 
      <td><%=national%></td> 
    </tr> 
	<tr style="display:none "><td bgcolor="#EEEEEE"><div align="right"><strong>UK/EC National?</strong>&nbsp;</div></td>
	<td><%if(ukeu=="1"){%> Yes <%}else{%>No<%}%></td></tr>
	<tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Passport Number</strong>&nbsp;</div></td> 
      <td><%=passno%></td> 
    </tr>
		<tr valign="top"> 
      <td bgcolor="#EEEEEE"><div align="right"><strong>Passport Expiry date</strong>&nbsp;</div></td> 
      <td><%=zero(pex1,pex2,pex3)%></td> 
    </tr> 
</table>
</fieldset>
<fieldset id="visad">
<legend><strong>Visa Details</strong> <span class="style1">(International Students Only) </span></legend>
<table align="center" cellpadding="1" cellspacing="0" border="1"> 
	
		<tr><td width="180" bgcolor="#EEEEEE"><div align="right" id="vt"><strong>Visa Type&nbsp;</strong></div></td>
	<td><%=visat%></td></tr>
	<tr id="vex1"><td bgcolor="#EEEEEE"><div align="right" id="vex"><strong>Visa Expiry&nbsp;</strong></div></td>
	<td><%=zero(vex1,vex2,vex3)%></td></tr>
    <tr valign="top" id="vex2"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Last date of entry to the EU</strong><br>
          <span class="style9">(excluding holidays)</span></div></td> 
     <td><%=zero(entr1,entr2,entr3)%></td>
    </tr> 
</table>
</fieldset>

<fieldset>
<legend><strong>Referred</strong></legend>
<table  align="center" cellpadding="1" cellspacing="0" border="1">
<tr valign="top">
   <td width="180" bgcolor="#EEEEEE"> <div align="right"><strong>Who referred you to this college?&nbsp;</strong></div></td> 
  <td><%=referredval%></td> 
</tr> 
</table>
</fieldset>

<fieldset>
<legend><strong>Payment of Fees</strong></legend>
<table  align="center" cellpadding="1" cellspacing="0" border="1" > 
<tr valign="top">
<td width="210" bgcolor="#eeeeee" ><strong>Who is expected to pay your fees</strong></td>
      <td><%=payment%></td> 
    </tr> 
	<tr id="other" <%if(payment!="other"){%> style="display:none " <%}%>><td bgcolor="#eeeeee"><div align="right"><strong>Please specify <span class="style1">(other)</span> </strong>&nbsp;</div></td>
	  <td><%if(payment!="other"){%> <%=pother%> <%}%></td>
	</tr> 
</table>
</fieldset>



	
<%
try{con.Close();}catch(e){}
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
var objProgId = Server.CreateObject("ADODB.Recordset");
		strSource1 = "SELECT concat(programmeindex.prog_sname,' (',Replace(Replace(awards.award_sname,' ',''),'AccesstoHE','Access to HE'), ')') as prg, programmeindex.prog_id  FROM programmeindex, awards WHERE programmeindex.prog_id='"+cr+"' and programmeindex.publish=1 and programmeindex.p_award_id = awards.award_id group by prg ORDER BY  programmeindex.prog_sname, awards.award_sname ;";
		objProgId.Open (strSource1, strConnect);
		if(!objProgId.EOF){
			cr=objProgId.Fields("prg")+"";
		}
		try{objProgId.Close()}catch(e){}
//programme selection
%>
	<fieldset>
	<legend><strong>Course Choice </strong></legend>
    <table  align="center" cellpadding="1" cellspacing="0"  border="1">
    <tr valign="top"> 
      <td width="180" bgcolor="#EEEEEE"><div align="right"><strong>Course</strong></div></td> 
      <td><%=cr%> </td> 
    </tr> 
	<tr >
      <td bgcolor="#EEEEEE" > <div align="right"><strong>Mode&nbsp;of&nbsp;Study</strong></div></td>
      <td ><%=mode%>
      </td>
    </tr>
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong>Entry&nbsp;Point&nbsp;(term)</strong>&nbsp;</div></td> 
      <td> <%=entry%></td> 
    </tr> 
    <tr valign="top"> 
      <td bgcolor="#EEEEEE"> <div align="right"><strong> Year</strong>&nbsp;</div></td> 
      <td> <%=year%></td> 
    </tr> 
</table>
	</fieldset>
	

<%try{con.Close()}catch(e){}con.Open("select * from oa_educational where oa_email='"+Session("email")+"';",strConnect);if(!con.EOF){pd=true}else{pd=false}try{con.Close()}catch(e){}%>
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
    <table  align="center" cellpadding="1" cellspacing="0"  border="1">
      <tr valign="top">
        <td width="180" bgcolor="#eeeeee" >
        <div align="right"><strong> School/College Name</strong></div></td>
        <td ><%=sch%></td>
      </tr>
      <tr>
        <td bgcolor="#eeeeee">
        <div align="right"><strong>Address</strong></div></td>
        <td><%=ad1%></td>
      </tr>
      <tr>
        <td bgcolor="#eeeeee">
        <div align="right"><strong>Address <span class="style1">(line 2)</span></strong></div></td>
        <td ><%=ad2%></td>
      </tr>
      <tr >
        <td bgcolor="#eeeeee" >
        <div align="right"><strong>City</strong></div></td>
        <td ><%=ct%></td>
      </tr>
      <tr >
        <td bgcolor="#eeeeee">
        <div align="right"><strong>County</strong></div></td>
        <td ><%=cou%></td>
      </tr>
      <tr >
        <td bgcolor="#eeeeee" >
        <div align="right"><strong>Zip / Postal Code</strong></div></td>
        <td ><%=pc%></td>
      </tr>
      <tr >
        <td bgcolor="#eeeeee" >
        <div align="right"><strong>Country</strong></div></td>
        <td ><%=cnt%></td>
      </tr>
      <tr >
        <td bgcolor="#eeeeee" >
        <div align="right"><strong>Course</strong></div></td>
        <td ><%=prg%></td>
      </tr>
      <tr >
        <td bgcolor="#eeeeee" >
        <div align="right"><strong>Mode&nbsp;of&nbsp;Study</strong></div></td>
        <td ><%=md%></td>
      </tr>
      <tr >
	  <td bgcolor="#eeeeee" >
        <div align="right"><strong>From <span class="style1">(Date)</span></strong></div></td>
        <td><%=zero(fd[0],fd[1],fd[2])%></td>
      </tr>
      <tr >
        <td bgcolor="#eeeeee" >
        <div align="right"><strong>To <span class="style1">(Date)</span></strong></div></td>
        <td><%=zero(td[0],td[1],td[2])%></td>
      </tr>
  </table>
</fieldset>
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
<fieldset>
	<legend><strong>Saved Qualifications </strong></legend>
    <%

objConn1 = Server.CreateObject("ADODB.Recordset");

var strSource = "select count(oa_email) from oa_qualifications where oa_email = '" + Session("email") + "'";

		objConn1.Open( strSource, strConnect);		
		if(parseInt((objConn1.Fields("count(oa_email)")+""),10) < 1){
		Response.Write ("<p>No qualifications submitted.</p>");
		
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
		 
		
		Response.Write( "<table align='center' border='1' cellpadding='1' cellspacing='0'><tr><td width='180' bgcolor='#eeeeee'  align='right'><b>School Name</b></td><td>" + objListEd.Fields("school_name") + "</td></tr>");
		Response.Write ("<tr><td bgcolor='#eeeeee' align='right'><b>Exam Name</b></td><td>" + objListEd.Fields("name") + "</td></tr>");
		Response.Write ("<tr><td bgcolor='#eeeeee' align='right'><b>Exam Type</b></td><td>" + strExamType + "</td></tr>");
		Response.Write ("<tr><td bgcolor='#eeeeee' align='right'><b>Grade</b></td><td>" + objListEd.Fields("grade") + "</td></tr>");
		Response.Write ("<tr><td bgcolor='#eeeeee' align='right'><b>Year</b></td><td>" + objListEd.Fields("year") + "</td></tr>");		
		Response.Write ("</table><br>");
		
		objListEd.MoveNext;
		}
		
		objListEd.Close();
		}
		%>


</fieldset>


	<%
	var expr="None", check="";
	con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);
	if(!con.EOF){
		vexp=con.Fields("wexperience")+"";
		if(vexp!="null"){
			expr=vexp;
		}
		
	}
	try{con.Close()}catch(e){}
	%>
<fieldset>
	<legend><strong>Work experience </strong></legend><p>
   <%=expr%></p>
</fieldset>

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
         upcv+=("<li><a href='../files/oa_cv/"+Session("email")+"/" +fl+"'  target='_blank'>"+fl+"</a>");
		
     upcv+="</ul>";
	 } 
	 }catch(e){upcv="";}  
	
%>
<fieldset>
	<legend><strong>Curriculum Vitae (CV)</strong></legend>
	<p>
	  <%fle="";%>
	  <%if(upcv.length==0){%>
		Not Submitted
      <%}else{%>
      <%=allfiles+upcv%>
      <%}%>
    </p>
</fieldset>
 
<%
var ps1="None",ps2="None",ps3="None",ps4="None",ps5="None",ps6="None";
con.Open("select * from oa_contact where oa_email='"+Session("email")+"';",strConnect);
if(!con.EOF){
	ps1=(con.Fields("ps1")+"").replace(/null/g,"").replace(/NULL/g,"");
	ps2=(con.Fields("ps2")+"").replace(/null/g,"").replace(/NULL/g,"");
	ps3=(con.Fields("ps3")+"").replace(/null/g,"").replace(/NULL/g,"");
	ps4=(con.Fields("ps4")+"").replace(/null/g,"").replace(/NULL/g,"");
	ps5=(con.Fields("criminal")+"").replace(/null/g,"").replace(/NULL/g,"");
	ps6=(con.Fields("disablility")+"").replace(/null/g,"").replace(/NULL/g,"");
}
if(ps1=="")ps1="None";
if(ps2=="")ps2="None";
if(ps3=="")ps3="None";
if(ps4=="")ps4="None";
if(ps5=="")ps5="None";
if(ps6=="")ps6="None";
try{con.Close()}catch(e){}
%>
<fieldset>
	<legend><strong>Personal Statement</strong></legend>
	<ol style="margin-left:0px; padding-left:10px ">
	<li  class="style1">Your reasons for choosing the award/course of study</li>
    <ul><li><%=ps1%></li></ul><br>
	<li  class="style1">The knowledge, skills and positions of responsibility you have obtained through your work and/or education, which may be relevant to your chosen course</li>
    <ul><li><%=ps2%></li></ul><br>
	<li  class="style1">The challenges facing you in your studies, work or personal career development</li>
    <ul><li><%=ps3%></li></ul><br>
	<li  class="style1">Your future career plans</li>
    <ul><li><%=ps4%></li></ul>
	</ol>
  </fieldset>
	<fieldset><legend><strong>Additional Information</strong></legend>
	<ul><li  class="style1">Criminal Convictions</li> 
    <ul><li><%=ps5%></li></ul><br>
	<li  class="style1">Disability needs </li> 
    <ul><li><%=ps6%></li></ul>
	</ul>
</fieldset>
<fieldset>
	<legend><strong>Saved Referee(s) </strong></legend>
    <%

objConn1 = Server.CreateObject("ADODB.Recordset");

		var strSource = "select count(oa_email) from oa_referee where oa_email = '" + Session("email") + "'";

		objConn1.Open (strSource, strConnect)
		
		if(parseInt(objConn1.Fields("count(oa_email)")+"",10) < 1 ){
		Response.Write ("<p>No Referees submitted.</p>");
		
		}else{
		
		objConn1.Close();
		
		objListEd = Server.CreateObject("ADODB.Recordset");
		strSource = "select * from oa_referee where oa_email = '" + Session("email") + "'";

		objListEd.Open (strSource, strConnect)
		
		while(!objListEd.EOF){
		
		Response.Write ("<table align='center' border='1' cellpadding='1' cellspacing='0'><tr><td width='180' bgcolor='#eeeeee'  align='right'><b>Referee Name</b></td><td>" + objListEd.Fields("name") + "</td></tr>");
		Response.Write( "<tr><td bgcolor='#eeeeee' align='right'><b>Relationship</b></td><td>" + objListEd.Fields("relationship") + "</td></tr>");
		Response.Write ("<tr><td bgcolor='#eeeeee' align='right'><b>Address 1</b></td><td>" + objListEd.Fields("address_1") + "</td></tr>");
		Response.Write( "<tr><td bgcolor='#eeeeee' align='right'><b>Address 2</b></td><td>" + objListEd.Fields("address_2") + "</td></tr>");
		Response.Write ("<tr><td bgcolor='#eeeeee' align='right'><b>City:</b></td><td>" + objListEd.Fields("city") + "</td></tr>");
		Response.Write ("<tr><td bgcolor='#eeeeee' align='right'><b>Postcode/Zip</b></td><td>" + objListEd.Fields("postcode") + "</td></tr>");
		Response.Write ("<tr><td bgcolor='#eeeeee' align='right'><b>Country</b></td><td>" + objListEd.Fields("country") + "</td></tr>");
		Response.Write ("<tr><td bgcolor='#eeeeee' align='right'><b>Phone</b></td><td>" + objListEd.Fields("phone") + "</td></tr>");
		Response.Write ("<tr><td bgcolor='#eeeeee' align='right'><b>Fax</b></td><td>" + objListEd.Fields("fax") + "</td></tr>");
		Response.Write ("<tr><td bgcolor='#eeeeee' align='right'><b>Email</b></td><td>" + objListEd.Fields("email") + "</td></tr>");
		Response.Write("</table><br><br>");
		
		objListEd.MoveNext;
		}
		
		objListEd.Close();


		}
		

		
%>
</fieldset>
</form>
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
<fieldset>
	<legend><strong>Your picture</strong></legend> 
	
	  <%if(fle==""){%>
	<p>Not Uploaded</p>
    
							<%}else{%>
							<img src="../files/oa_img/<%=fle%>" width="150px"><br>
							
							<%}%>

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
         allfiles+=("<li><a href='../files/oa_doc/"+Session("email")+"/" +fl+"'  target='_blank'>"+fl+"</a>");
     }   
allfiles+=("</ul>");
}catch(e){}
}
%>
<fieldset>
<legend><strong>Supporting document(s) </strong></legend> 
    
	<% var siz=0;
	try{siz=Math.round(folder.Size / 1024)}catch(e){siz=0}
	
if(doc=="1"){%>
<%=allfiles%>
<%}else{%>
<p>Not Uploaded</p>
<%}%>
</fieldset>
</div> 
   <%}catch(e){%>
   <h3><img src="../../img/png/24x24/warning.png">Incomplete Application</h3>
   <%}%>
</body>
</html>

