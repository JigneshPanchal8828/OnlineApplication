<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>Sending Application</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1"> 
<link href="../uck.css" rel="stylesheet" type="text/css">
</head> 

<body>
Please wait ...
<form action="../" method="post" name="f1">
   <input type="hidden" name="uploadstatus" value="">
</form>


<?php
$dbhost='127.0.0.1:3306';
$dbuser='webmaster';
$dbpass='JcHjG67YW4MF';
$dbname='dev1';

////////////// Do not  edit below/////////
$conn = mysql_connect($dbhost, $dbuser, $dbpass) or die ('Error connecting to mysql');
mysql_select_db($dbname, $conn);



# when this gets moved to the normal directory we need to make sure it doesn't break

$pth = $_SERVER['REQUEST_URI'];
$host=$_SERVER['HTTP_HOST']; 
$host="https://".$host;
$path_info = pathinfo($pth);

$path = $host. $path_info['dirname'];
$path = str_replace("\\","",$path);
if (strlen($path) < 2) {
$path = "/admin/";
}
else {
$path = $path. "/admin/";
}
# email address?

$email = $_REQUEST['email'];


# build email

$headers = "From:  ". $email ."\n";
$headers .= "Bcc:  ". "info@uksrs.com" ."\n";
$headers .="Content-Type: text/html; charset=ISO-8859-1\n ";

ini_set("SMTP","localhost");
ini_set("smtp_port",25);
 

$message = "<html><body><p><b>An application has been completed and ready to fill in.</b></p><p>Please Click link bellow to see the application.<br><a href='https://". "www.lcuck.ac.uk/admin/". "view_application.asp?email=". $email. "'>". "https://www.lcuck.ac.uk/admin/view_application.asp?email=". $email."</a> </p></body></html>";
if(strrpos($email, ":")===false){
	$result=mysql_query("select * from oa_login where oa_email='".$email."'");
	$ag=false;$av=NULL;
while ($row = mysql_fetch_assoc($result)) {
    $av= $row['aid'];
	
}
$result=NULL;
	if(is_null($av)){
		echo("<p>applied trough agent</p>");
	$ext = mail('admissions@lcuck.ac.uk', 'New Online Application (trough agent)', $message, $headers);
	}else{
		$ext = mail('admissions@lcuck.ac.uk', 'New Direct Online Application Submited', $message, $headers);
		echo("<p>applied directly</p>");
	}
	
}else{
	$ext = mail('bursar@lcuck.ac.uk', 'Agent has submitted new online application', $message, $headers);

} 
echo $ext ? "Application submited" : "Submision failed";

if($ext){


$result=mysql_query("select * from oa_programme where oa_email='".$email."'");

$mode="";
$term="";
$year="";

while ($row = mysql_fetch_assoc($result)) {
    $mode= $row['mode'];
    $term= $row['entry_point'];
    $year= $row['starting_year'];
}
$result=NULL;
// Arrays definition
$xterms=array(); 
$xterms[0]=array(); // [year] [quarter]
$xterms[0][0]=array("Sep 21, 2009","Sep 28, 2009");
$xterms[0][1]=array("Jan 5, 2009","Jan 12, 2009");
$xterms[0][2]=array("Apr 20, 2009","Apr 27, 2009");
$xterms[0][3]=array("Jul 13, 2009","Jul 13, 2009");
$xterms[1]=array(); // [year] [quarter]
$xterms[1][0]=array("Sep 27, 2010","Oct 4, 2010");
$xterms[1][1]=array("Jan 11, 2010","Jan 18, 2010");
$xterms[1][2]=array("Apr 26, 2010","May 3, 2010");
$xterms[1][3]=array("Jul 19, 2010","Jul 19, 2010");
$xterms[2]=array(); // [year] [quarter]
$xterms[2][0]=array("Sep 26, 2011","Oct 3, 2011");
$xterms[2][1]=array("Jan 17, 2011","Jan 24, 2011");
$xterms[2][2]=array("May 2, 2011","May 9, 2011");
$xterms[2][3]=array("Jul 25, 2011","Jul 25, 2011");
$xterms[3]=array(); // [year] [quarter]
$xterms[3][0]=array("Sep 24, 2012","Oct 1, 2012");
$xterms[3][1]=array("Jan 16, 2012","Jan 23, 2012");
$xterms[3][2]=array("Apr 30, 2012","May 7, 2012");
$xterms[3][3]=array("Jul 23, 2012","Jul 23, 2012");
$xterms[4]=array(); // [year] [quarter]
$xterms[4][0]=array("Sep 23, 2013","Sep 30, 2013");
$xterms[4][1]=array("Jan 14, 2013","Jan 21, 2013");
$xterms[4][2]=array("Apr 29, 2013","May 6, 2013");
$xterms[4][3]=array("Jul 22, 2013","Jul 22, 2013");
$xterms[5]=array(); // [year] [quarter]
$xterms[5][0]=array("Sep 22, 2014","Sep 29, 2014");
$xterms[5][1]=array("Jan 13, 2014","Jan 20, 2014");
$xterms[5][2]=array("Apr 28, 2014","May 5, 2014");
$xterms[5][3]=array("Jul 21, 2014","Jul 21, 2014");
$xterms[6]=array(); // [year] [quarter]
$xterms[6][0]=array("Sep 21, 2015","Sep 28, 2015");
$xterms[6][1]=array("Jan 12, 2015","Jan 19, 2015");
$xterms[6][2]=array("Apr 27, 2015","May 4, 2015");
$xterms[6][3]=array("Jul 20, 2015","Jul 20, 2015");
$xterms[7]=array(); // [year] [quarter]
$xterms[7][0]=array("Sep 26, 2016","Oct 3, 2016");
$xterms[7][1]=array("Jan 11, 2016","Jan 18, 2016");
$xterms[7][2]=array("Apr 25, 2016","May 2, 2016");
$xterms[7][3]=array("Jul 18, 2016","Jul 18, 2016");

$terms=array("Autumn" => 0, "Winter" => 1, "Spring" => 2, "Summer" => 3);
$years=array("2009"=>0,"2010"=>1,"2011"=>2,"2012"=>3,"2013"=>4,"2014"=>5,"2015"=>6,"2016"=>7);
// Country (OS/HOmE)
$result=mysql_query("select * from oa_programme join oa_contact on oa_programme.oa_email=oa_contact.oa_email join programmeindex on programmeindex.prog_id=oa_programme.prog_id where oa_programme.oa_email='".$email."'");
$eu=0;
$sponsor="";
$fee="";

while ($row = mysql_fetch_assoc($result)) {
    $eu= $row['euuk'];
	$sponsor=$row['payment'];
	if($eu){
		if($sponsor=="self"){
			if($mode=="Full Time" || $mode=="Full Time - Sandwich" || $mode=="Sandwich"){
				$fee=$row['fees_uk'];
			}else if($mode=="Part Time"){
				$fee=$row['fees_uk_pt'];
			}else if($mode=="Distance Learning" || $mode=="Distance Learning (Full Time)" || $mode=="Distance Learning (Part Time)"){
				$fee=$row['fees_uk_dl'];
			}
		}
	}else{
		if($sponsor=="self"){
			if($mode=="Full Time" || $mode=="Full Time - Sandwich" || $mode=="Sandwich"){
				$fee=$row['fees_os'];
			}else if($mode=="Part Time"){
				$fee=$row['fees_os_pt'];
			}else if($mode=="Distance Learning" || $mode=="Distance Learning (Full Time)" || $mode=="Distance Learning (Part Time)"){
				$fee=$row['fees_os_dl'];
			}
		}
	}
}
$result=NULL;

if($fee!=""){$fee="&pound;".$fee;}

mysql_query("insert into oa_progress(oa_email,sub_date,paymentagr,enrolment,commencement,fee) values('".$email."','".date("F j, Y, g:i a")."','','".($xterms[$years[$year]][$terms[$term]][0])."','".($xterms[$years[$year]][$terms[$term]][1])."','".$fee."');",$conn) or mysql_query("update oa_progress set sub_date='".date("F j, Y, g:i a")."', commencement='".($xterms[$years[$year]][$terms[$term]][0])."',enrolment='".($xterms[$years[$year]][$terms[$term]][1])."', fee='".$fee."'  where oa_email='".$email."';",$conn);
mysql_query("update oa_login set oa_login.response='False' where oa_email='".$email."';",$conn) or die();

}

$uploadstatus="Application has been sent.";

?>
</body>
</html>
<script language="javascript">
	document.f1.uploadstatus.value="<?php echo $uploadstatus;?>";
	setTimeout('document.f1.submit();',3000);
</script>