<%
	strConnect = "Driver={MySQL ODBC 8.0 Unicode Driver}; Server=localhost; Database=dev1; UID=webpub; PWD=zD8hVE9Gj6%+HZnNVXJf*kT; Option=3"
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
	
	Response.Write ("<link href='../uck.css' rel='stylesheet' type='text/css'>")
	
%>
 