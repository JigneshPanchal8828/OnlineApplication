<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%>



<%
if (Session("id")==Session.SessionID && Session("email")+""!="undefined" ){
Response.Redirect("view_contact.asp")
}
if (Session("email")+""=="undefined" ){
Response.Redirect("everify.asp")
}
%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head><!-- #include file="header-admin.inc" -->
<title>Sign Up</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">

</head>
<style type="text/css">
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
</style>
<script type="text/javascript" language="javascript" src="oa_check/check1.js"></script>
<script  type="text/javascript" language="javascript">
function validate(){
	try{
	document.getElementById("email").value=rpl(document.getElementById("email").value+"");
	document.getElementById("first_name").value=rpl(document.getElementById("first_name").value+"");
	document.getElementById("middle_name").value=rpl(document.getElementById("middle_name").value+"");
	document.getElementById("last_name").value=rpl(document.getElementById("last_name").value+"");
	document.getElementById("address_1").value=rpl(document.getElementById("address_1").value+"");
	document.getElementById("address_2").value=rpl(document.getElementById("address_2").value+"");
	document.getElementById("city").value=rpl(document.getElementById("city").value+"");
	document.getElementById("postcode").value=rpl(document.getElementById("postcode").value+"");
	document.getElementById("phone_day").value=rpl(document.getElementById("phone_day").value+"");
	document.getElementById("phone_mob").value=rpl(document.getElementById("phone_mob").value+"");
	
	}catch(e){
		return false;
	}
	return true;
}
function eu(obj){
	o=obj.value;
	if((o=="1")||(o=="-1")){
		document.getElementById('visa').disabled=true;
		document.getElementById('vexd').disabled=true;
		document.getElementById('vexm').disabled=true;
		document.getElementById('vexy').disabled=true;
		document.getElementById('vex').style.fontWeight='';
		document.getElementById('vt').style.fontWeight='';
	}else{
		document.getElementById('visa').disabled=false;
		if(document.getElementById('visa').value=="Yet to be applied"){
		document.getElementById('vexd').disabled=true;
		document.getElementById('vexm').disabled=true;
		document.getElementById('vexy').disabled=true;
		document.getElementById('vex').style.fontWeight='';
		}else{
		document.getElementById('vexd').disabled=false;
		document.getElementById('vexm').disabled=false;
		document.getElementById('vexy').disabled=false;
		document.getElementById('vex').style.fontWeight='bold';
		}

		document.getElementById('vt').style.fontWeight='bold';
	}
		
}

function rpl(str){
	str+="";
	str=str.replace(/–/g,"-");
	str=str.replace(/"/g,"\"");
	str=str.replace(/™/g,"");
	str=str.replace(/#/g,"<br>");
	str=str.replace(/\'/g,"\\'");
	str=str.replace(/\—/g,"-");
	str=str.replace(/\‘/g,"\\'");
	str=str.replace(/\’/g,"\\'");
	str=str.replace(/·/g,"|");
	str=str.replace(/•/g,"|");
	str=str.replace(//g,"|");
	str=str.replace(/“/g,"\"");
	str=str.replace(/”/g,"\"");
	str=str.replace(/&<br>145;/g,"\\'");
	str=str.replace(/&<br>146;/g,"\\'");
	str=str.replace(/à/g,"&agrave;");
	str=str.replace(/ô/g,"&ocirc;");
	str=str.replace(/é/g,"&eacute;");
return str;
}

</script>
<body style="font-family:Arial, Helvetica, sans-serif "> 
<!-- #include file="ssl-js.inc" -->
<%if(Session("email")+""=="undefined"){%>
<p>We need to veryfy your e-mail address before completing  application. Please provide your email address below.</p>
<%}%>
<h4 align="center"> Create your own account by completing the online application below </h4>
<div style="background-color:#FFFFCC; border:1px solid #dddddd" >
    
            <p align="center"><b>This admissions form is intended for prospective students to make formal application for admission.</b>
			
               <br><em>You must complete <strong>all bolded</strong> fields in the following form, otherwise your application may not be considered.</em></p>
</div>
<div align="center">
    <font face="Verdana, Arial, Helvetica, sans-serif"><br>
<p align="center">
<fieldset style="width:600px" ><legend><b>Sign Up</b></legend>
<form name="register"  action="contact.asp?task=register" method="post" onSubmit="return validate()"> 
<table ID="CONTENT_TABLE" align="center" cellpadding="1" cellspacing="0" bgcolor="#FFFFFF"> 
    <tr valign="top">
      <td align="right" ><strong>Email Address</strong>&nbsp;</td>
      <td><input name="email" type="text" id="email" ></td>
    </tr>
    <tr valign="top">
      <td><div align="right"><strong>Password</strong>&nbsp;</div></td>
      <td><input name="pass1" type="password" id="pass1" ></td>
    </tr>
    <tr valign="top">
      <td><div align="right"><strong>Verify Password&nbsp;</strong></div></td>
      <td><input name="pass2" type="password" id="pass2"></td>
    </tr>
    <tr valign="top"> 
      <td> <div align="right"><strong>Title&nbsp;</strong></div></td> 
      <td> <select name="title" id="title"> 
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
      <td > <div align="right"><b>Gender (Male/Female)</b> </div></td>
      <td >
        <select name="gender" id="gender">
          <option value="Male" >Male</option>
          <option value="Female" >Female</option>
        </select>
      </td>
    </tr>
    <tr valign="top"> 
      <td> <div align="right"><strong>First Name</strong>&nbsp;</div></td> 
      <td> <input name="first_name" type="text" id="first_name" value="" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Middle Name&nbsp;</div></td> 
      <td> <input name="middle_name" type="text" id="middle_name" value="" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right"><strong>Family Name</strong>&nbsp;</div></td> 
      <td> <input name="last_name" type="text" id="last_name" value="" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right"><strong>Address Line 1</strong>&nbsp;</div></td> 
      <td> <input name="address_1" type="text" id="address_1" value="" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Address Line 2&nbsp;</div></td> 
      <td> <input name="address_2" type="text" id="address_2" value="" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right"><strong>City</strong>&nbsp;</div></td> 
      <td> <input name="city" type="text" id="city" value="" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Zip/Post Code&nbsp;</div></td> 
      <td> <input name="postcode" type="text" id="postcode" value="" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td><div align="right"><strong>Country of Residence</strong>&nbsp;</div></td> <td>
        <%
	 var qry="select * from oa_countries order by countries ASC";
	  objConn2 = Server.CreateObject("ADODB.Recordset");
		objConn2.Open( qry, strConnect);
	  %>
        <select name="country" size="1">
		<option value="-1" selected> - Select - </option>
		<option value="United Kingdom">United Kingdom</option>
		  <% while(!objConn2.EOF ){ %>
          <option value="<%=objConn2.Fields("countries")%>"><%=objConn2.Fields("countries")%></option>
          <%objConn2.MoveNext()}%>
        </select>
    </tr> 
		<tr valign="top"> 
      <td> <div align="right"><strong>Date of Birth</strong>&nbsp;</div></td> 
      <td> Date: 
        <select name="dobd" id="dobd">
		<option value="-1" selected>---</option>
          <%for(var i=1;i<=31;i++){if(i<10){%>
          <option value="<%=i%>"><%="0"+i %></option>
          <%}else{%>
          <option value="<%=i%>"><%= i %></option>
          <%}}%>
        </select>
Month:
<select name="dobm" id="dobm">
<option value="-1" selected>---</option>
  <%for(var i=1;i<=12;i++){if(i<10){%>
  <option value="<%=i%>"><%="0"+i %></option>
  <%}else{%>
  <option value="<%=i%>"><%=i%></option>
  <%}}%>
</select>
Year:
<select name="doby" id="doby">
		<option value="-1" selected>-----</option>
  <%d=new Date();for(var i= d.getYear()-75;i<=d.getYear()-15;i++){%>
  <option value="<%=i%>"><%=i%></option>
  <%}%>
</select>
</td> 
    </tr> 
	<tr valign="top"> 
      <td> <div align="right"><strong>Nationality (as on Passport)</strong>&nbsp;</div></td> 
      <td> <select name="nationality" size="1">
	  <option value="-1" selected> - Select - </option>
	  <option value="United Kingdom">United Kingdom</option>
		  <%objConn2.MoveFirst();while(!objConn2.EOF ){%>
          <option value="<%=objConn2.Fields("countries")%>"><%=objConn2.Fields("countries")%></option>
          <%objConn2.MoveNext;}objConn2.Close();%>
        </select></td> 
    </tr> 
	<tr><td><div align="right"><strong>Are You UK/EC National?</strong>&nbsp;</div></td>
	<td><select name="euuk" onChange="eu(this)" id="euuk"><option value="-1" selected>-- Select --</option><option value="1">Yes</option><option value="0">No</option></select></td></tr>
		
		<tr valign="top"> 
      <td> <div align="right"><strong>Passport Number</strong>&nbsp;</div></td> 
      <td> <input type="text" name="passno"> </td> 
    </tr>
		<tr valign="top"> 
      <td><div align="right"><strong>Passport Expiry date</strong>&nbsp;</div></td> 
      <td>Date: 
        <select name="passd" id="passd">
		<option value="-1" selected>---</option>
          <%for(var i=1;i<=31;i++){if(i<10){%>
          <option value="<%=i%>"><%="0"+i %></option>
          <%}else{%>
          <option value="<%=i%>"><%= i %></option>
          <%}}%>
        </select>
Month:
<select name="passm" id="passm">
<option value="-1" selected>---</option>
          <%for(var i=1;i<=12;i++){if(i<10){%>
          <option value="<%=i%>"><%="0"+i %></option>
          <%}else{%>
          <option value="<%=i%>"><%= i %></option>
          <%}}%>
</select>
Year:
<select name="passy" id="passy">
		<option value="-1" selected>-----</option>
  <%for(var i= d.getYear();i<=d.getYear()+50;i++){%>
  <option value="<%=i%>"><%=i%></option>
  <%}%>
</select></td> 
    </tr> 
	
		<tr><td><div align="right" id="vt">Visa Type&nbsp;</div></td>
	<td><select name="visa" id="visa" disabled onChange="eu(document.getElementById('euuk'))">
	<option value="-1" selected>-- select visa type --</option>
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
	<tr><td><div align="right" id="vex">Visa Expiry&nbsp;</div></td>
	<td>Date:
      <select name="vexd" id="vexd" disabled>
       <option value="-1" selected>---</option>
          <%for(var i=1;i<=31;i++){if(i<10){%>
          <option value="<%=i%>"><%="0"+i %></option>
          <%}else{%>
          <option value="<%=i%>"><%= i %></option>
          <%}}%>
      </select>
Month:
<select name="vexm" id="vexm" disabled>
  <option value="-1" selected>---</option>
          <%for(var i=1;i<=12;i++){if(i<10){%>
          <option value="<%=i%>"><%="0"+i %></option>
          <%}else{%>
          <option value="<%=i%>"><%= i %></option>
          <%}}%>
</select>
Year:
<select name="vexy" id="vexy" disabled>
  <option value="-1" selected>-----</option>
  <%for(var i= d.getYear();i<=d.getYear()+50;i++){%>
  <option value="<%=i%>"><%=i%></option>
  <%}%>
</select></td></tr>
 


    <tr valign="top"> 
      <td> <div align="right"><strong>Telephone (Day)</strong>&nbsp;</div></td> 
      <td> <input name="phone_day"  type="text" id="phone_day" value="" size=20 maxlength=255 > </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Telephone (Mob)&nbsp;</div></td> 
      <td> <input name="phone_mob" type="text" id="phone_mob" value="" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td> <div align="right">Telephone (Eve)&nbsp;</div></td> 
      <td> <input name="phone_eve" type="text" id="phone_eve" value="" size=20 maxlength=255 length=255> </td> 
    </tr> 
    <tr valign="top"> 
      <td colspan="2" align="center" height="50px"> <div align="right"></div>
              <input name="reset" type="reset" value="&nbsp;Cancel&nbsp;">&nbsp;&nbsp;<input name="next" type="submit" value="&nbsp;Sign Me Up&nbsp;" onclick="return checkform()"> </td> 
    </tr> 
 
</table> 
 </form> </fieldset>
</p>
</font>
</div>
</body>
</html>
