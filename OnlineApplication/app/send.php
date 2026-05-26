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

$conn = mysqli_connect($dbhost, $dbuser, $dbpass) or die ('Error connecting to mysql');
mysqli_select_db($conn,$dbname);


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

$headers = "From: Online Application <". substr($email,0,strrpos($email, ":")) .">\n";
$headers .= "Bcc:  ". "info@uksrs.com" ."\n";
$headers .="Content-Type: text/html; charset=ISO-8859-1\n ";

ini_set("SMTP","15.0.0.103");
ini_set("smtp_port",25);


$message = "<html><body><p><b>An application has been completed and ready to fill in.</b></p><p>Please Click link bellow to see the application.<br><a href='https://". "administration.lcuck.ac.uk?go=oa%3fatype=uck%26proc=na%26id=". $email. "'>". "view application - ". $email."</a> </p></body></html>";
/*
if(strrpos($email, ":")===false){
	$result=mysqli_query($conn,"select * from oa_login left join oa_agent on appid=aid where oa_email='".$email."' ");
	$ag=false;$av=NULL;$cn="";
while ($row = mysqli_fetch_assoc($result)) {
    $av= $row['aid'];
	$cn=$row['cname'];
	
}
$result=NULL;
	if(!is_null($av)){
		echo("<p>applied through agent</p>");
	$ext = mail('administration@lcuck.ac.uk', 'New Online Application (agent: '.$cn.')', $message, $headers);
	}else{
		$ext = mail('administration@lcuck.ac.uk', 'New Direct Online Application Submited', $message, $headers);
		echo("<p>applied directly</p>");
	}
	
}else{
	$ext = mail('administration@lcuck.ac.uk','Agent has submitted new online application', $message, $headers);

} 
*/
$ext = mail('administration@lcuck.ac.uk', 'New Online Application', $message, $headers);
echo $ext ? "Application submited" : "Submision failed";

if($ext){



////////////// Do not  edit below/////////
$conn = mysqli_connect($dbhost, $dbuser, $dbpass) or die ('Error connecting to mysql');
mysqli_select_db($conn,$dbname);

$result=mysqli_query( $conn,"select * from oa_programme where oa_email='".$email."'");

$mode="";
$term="";
$year="";

while ($row = mysqli_fetch_assoc($result)) {
    $mode= $row['mode'];
    $term= $row['entry_point'];
    $year= $row['starting_year'];
}
$result=NULL;
// Arrays definition

// Country (OS/HOmE)
$result=mysqli_query($conn,"select * from oa_programme join oa_contact on oa_programme.oa_email=oa_contact.oa_email join programmeindex on programmeindex.prog_id=oa_programme.prog_id where oa_programme.oa_email='".$email."'");
$eu=0;
$sponsor="";
$fee="";

while ($row = mysqli_fetch_assoc($result)) {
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

mysqli_query($conn,"insert into oa_progress(oa_email,sub_date,paymentagr,enrolment,commencement,fee) values('".$email."','".date("F j, Y, g:i a")."','','".$year." ".$term."','".$year." ".$term."','".$fee."');") or mysqli_query($conn,"update oa_progress set sub_date='".date("F j, Y, g:i a")."', commencement='".$year." ".$term."',enrolment='".$year." ".$term."', fee='".$fee."'  where oa_email='".$email."';");
mysqli_query($conn,"update oa_login set oa_login.response='False' where oa_email='".$email."';") or die();

}

$uploadstatus="Application has been sent.";

?>
</body>
</html>
<script language="javascript">
	document.f1.uploadstatus.value="<?php echo $uploadstatus;?>";
	setTimeout('document.f1.submit();',3000);
</script>