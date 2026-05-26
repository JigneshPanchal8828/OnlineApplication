<%@LANGUAGE="JAVASCRIPT" CODEPAGE="1252"%><option selected disabled>-- Select --</option><%
var sc = "Driver={MySQL ODBC 8.0 Unicode Driver}; Server=localhost; Database=dev1; UID=webmaster; PWD=JcHjG67YW4MF; Option=3"
var pid=Request.QueryString("pid")+""; 
var con = Server.CreateObject("ADODB.Recordset");
var qry="select short,full from modes  join progdesc on mid=mode where pid="+pid+";";
con.Open(qry,sc);


while(!con.EOF){
	Response.Write("<option value='"+con('short')+"'>"+con('full')+"</option>");
con.MoveNext;	
}%>