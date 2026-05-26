<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<?php error_reporting(0); ?>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<link href="../../uck.css" rel="stylesheet" type="text/css">
<title>Uploadin Files ...</title>
</head>
<body>
Please wait ...
<form action="<?PHP if($_GET['t']=="cv"||$_GET['cv']=="1"){?>../?md=emp<?php }else{ ?>../?md=doc<?php } ?> " method="post" name="f1">

   <input type="hidden" name="uploadstatus" value="">
</form>
<?php

$fd=$_GET["delp"];
$uploadstatus="";

?>
<?php
function getExtension($str) {
	$i = strrpos($str,".");
	if (!$i) { return ""; }
	 $l = strlen($str) - $i;
	 $ext = substr($str,$i+1,$l);
	 return $ext; 
}


if($fd=="Delete"){
		echo("pdel");
		$link = mysqli_connect('127.0.0.1:3306', 'webpub', 'zD8hVE9Gj6%+HZnNVXJf*kT')
			or die('Could not connect: ' . mysqli_error($link));
		echo 'Connected successfully';
		mysqli_select_db($link,'dev1') or die('Could not select database');
		
		// Performing SQL query
		$query = 'select photofile from oa_contact where oa_email="' . $_GET["id"] . '"';
		$result = mysqli_query($link,$query) or die('Query failed: ' . mysqli_error($link));
		$file="";
		while($row = mysqli_fetch_array($result)){
   			$file = $row['photofile'] . ""; 
		}
		if($file!="000.gif"){
			unlink ("oa_img/" . $file);
			echo ($file . " Deleted<br>");
		}
		$query = 'update oa_contact set photofile=null where oa_email="' . $_GET["id"] . '"';
		$result = mysqli_query($link,$query) or die('Query failed: ' . mysqli_error());
		// Printing results in HTML
		// Free resultset
		mysqli_free_result($result);
		// Closing connection
		mysqli_close($link);
        $uploadstatus="Picture successfully deleted";
}else if($_GET["doc"]!="1"&&$_GET["docdel"]!="1"&&$_GET["t"]!="cv"){
	echo("iupl");
	$fname =strtolower( str_replace(':','=',$_GET["id"]) . "." . getExtension($_FILES["file"]["name"]));
	if (($_FILES["file"]["type"] == "image/gif")|| ($_FILES["file"]["type"] == "image/pjpeg")|| ($_FILES["file"]["type"] == "image/jpeg")&& ($_FILES["file"]["size"] < 250000)){
  		if ($_FILES["file"]["error"] > 0) {$uploadstatus= "Upload Error. Return Code: " . $_FILES["file"]["error"] ;}
  		else{
			echo "Upload: " . $_FILES["file"]["name"] . "<br />";
			echo "Type: " . $_FILES["file"]["type"] . "<br />";
			echo "Size: " . ($_FILES["file"]["size"] / 1024) . " Kb<br />";
			if (file_exists("oa_img/" . str_replace(':','=',$_GET["id"]) . ".gif") || file_exists("oa_img/" . str_replace(':','=',$_GET["id"]) . ".jpg")){ ?>
				<script language="javascript">
					if (confirm("File already Exists. Do you want to overwrite it?")){
					}else{ 
						document.f1.uploadstatus.value="Upload Canceled";
						document.f1.submit(); 
					}
				</script>
				<?php	if(file_exists("oa_img/" . str_replace(':','=',$_GET["id"]) . ".gif") && (str_replace(':','=',$_GET["id"]) . ".gif" != $fname)){
					unlink("oa_img/" . str_replace(':','=',$_GET["id"]) . ".gif");
				}
				if(file_exists("oa_img/" . str_replace(':','=',$_GET["id"]) . ".jpg") && (str_replace(':','=',$_GET["id"]) . ".jpg" != $fname)){
					unlink("oa_img/" . str_replace(':','=',$_GET["id"]) . ".jpg");
				}
				move_uploaded_file($_FILES["file"]["tmp_name"], "oa_img/" . $fname);
				$link = mysqli_connect('127.0.0.1:3306', 'webpub', 'zD8hVE9Gj6%+HZnNVXJf*kT')
				or die('Could not connect: ' . mysqli_error($link));
				echo 'Connected successfully';
				mysqli_select_db($link,'dev1') or die('Could not select database');
			
				// Performing SQL query
				$query = 'UPDATE oa_contact SET photofile="' . $fname . '" where oa_email="' . $_GET["id"] . '"';
				$result = mysqli_query($linki,$query) or die('Query failed: ' . mysqli_error());
				// Printing results in HTML
				// Free resultset
				mysqli_free_result($result);
				// Closing connection
				mysqli_close($link);
			}else{
				move_uploaded_file($_FILES["file"]["tmp_name"],"oa_img/" . $fname);
				echo "Stored in: " . "oa_img/" . $fname;
				$uploadstatus="Upload successfully finished";
				/// DB Update
				$link = mysqli_connect('127.0.0.1:3306', 'webpub', 'zD8hVE9Gj6%+HZnNVXJf*kT') or die('Could not connect: ' . mysqli_error($link));
				echo 'Connected successfully';
				mysqli_select_db($link,'dev1') or die('Could not select database');
			
				// Performing SQL query
				$query = 'UPDATE oa_contact SET photofile="' . $fname . '" where oa_email="' . $_GET["id"] . '"';
				$result = mysqli_query($link,$query) or die('Query failed: ' . mysqli_error($link));
				// Printing results in HTML
				// Free resultset
				mysqli_free_result($result);
				// Closing connection
				mysqli_close($link);
			}
		}
	}else{
	 	if($_FILES["file"]["size"]>250000){
			$uploadstatus="Invalid file. File size exceeds 250Kb limit. Please reduce image size.";
		}else{
			$uploadstatus="Invalid file.";
		}
  	}
}else if($_GET["docdel"]=="1"&&$_GET["cv"]!="1"){
	echo("delete");
	unlink ("oa_doc/" .str_replace(':','=',$_GET["id"])."/". $_GET["fdoc"]);
	$uploadstatus="File deleted successfully";
}else if($_GET["docdel"]=="1"&&$_GET["cv"]=="1"){
	echo("delete");
	unlink ("oa_cv/" .str_replace(':','=',$_GET["id"])."/". $_GET["fdoc"]);
	$uploadstatus="File deleted successfully";
}else if($_GET["t"]=="cv"){
// upload cv
echo("cv-upl");
	$fname =strtolower( str_replace(':','=',$_GET["id"]) . "." . getExtension($_FILES["file"]["name"]));
	if (($_FILES["file"]["type"] == "application/msword")|| ($_FILES["file"]["type"] == "application/vnd.openxmlformats-officedocument.wordprocessingml.document")|| ($_FILES["file"]["type"] == "application/pdf")&& ($_FILES["file"]["size"] < 2000000))
  {
  if ($_FILES["file"]["error"] > 0) {$uploadstatus= "Upload Error. Return Code: " . $_FILES["file"]["error"] ;}
  else{
    echo "Upload: " . $_FILES["file"]["name"] . "<br />";
    echo "Type: " . $_FILES["file"]["type"] . "<br />";
    echo "Size: " . ($_FILES["file"]["size"] / 1024) . " Kb<br />";
	mkdir("oa_cv/" . str_replace(':','=',$_GET["id"]),0777);
	if (file_exists("oa_cv/" . str_replace(':','=',$_GET["id"]) ."/".$_FILES["file"]["name"]))
      { ?>
<script language="javascript">
if (confirm("File already Exists. Do you want to overwrite it?")){
	}else{ 
		document.f1.uploadstatus.value="Upload Canceled";
		document.f1.submit(); 
	}
</script>
<?php	
	 move_uploaded_file($_FILES["file"]["tmp_name"], "oa_cv/" .str_replace(':','=',$_GET["id"])."/". $_FILES["file"]["name"]);
		
		// Performing SQL query
		// Printing results in HTML
		// Free resultset
		// Closing connection
    }
    else
      {
       move_uploaded_file($_FILES["file"]["tmp_name"], "oa_cv/" .str_replace(':','=',$_GET["id"])."/". $_FILES["file"]["name"]);
		$uploadstatus="File uploaded successfully";
      }
    }
  }
else
  {
	 	if($_FILES["file"]["size"]>2000000){
		$uploadstatus="Invalid file. File size exceeds 2000KB limit. Please reduce image size.";
		}else{
		$uploadstatus="Invalid file.";
		}
  }

}else{

// file upload
//
//
//
//

	$fname =strtolower( str_replace(':','=',$_GET["id"]) . "." . getExtension($_FILES["file"]["name"]));
	if (($_FILES["file"]["type"] == "application/msword")|| ($_FILES["file"]["type"] == "application/vnd.openxmlformats-officedocument.wordprocessingml.document")|| ($_FILES["file"]["type"] == "image/pjpeg")|| ($_FILES["file"]["type"] == "image/jpeg") || ($_FILES["file"]["type"] == "application/pdf")&& ($_FILES["file"]["size"] < 7000000))
  {
  if ($_FILES["file"]["error"] > 0) {$uploadstatus= "Upload Error. Return Code: " . $_FILES["file"]["error"] ;}
  else{
    echo "Upload: " . $_FILES["file"]["name"] . "<br />";
    echo "Type: " . $_FILES["file"]["type"] . "<br />";
    echo "Size: " . ($_FILES["file"]["size"] / 1024) . " Kb<br />";

	mkdir("oa_doc/" . str_replace(':','=',$_GET["id"]),0777);
	if (file_exists("oa_doc/" . str_replace(':','=',$_GET["id"]) ."/".$_FILES["file"]["name"]))
      { ?>
<script language="javascript">
if (confirm("File already Exists. Do you want to overwrite it?")){
	}else{ 
		document.f1.uploadstatus.value="Upload Canceled";
		document.f1.submit(); 
	}
</script>
<?php	
	 
	 move_uploaded_file($_FILES["file"]["tmp_name"], "oa_doc/" .str_replace(':','=',$_GET["id"])."/". $_FILES["file"]["name"]);
	 $link = mysqli_connect('127.0.0.1:3306', 'webpub', 'zD8hVE9Gj6%+HZnNVXJf*kT')
			or die('Could not connect: ' . mysqli_error($link));
		echo 'Connected successfully';
		mysqli_select_db($link,'dev1') or die('Could not select database');
		
		// Performing SQL query
		$query = 'UPDATE oa_contact SET doc="1" where oa_email="' . $_GET["id"] . '"';
		$result = mysqli_query($link,$query) or die('Query failed: ' . mysqli_error($link));
		// Printing results in HTML
		// Free resultset
		mysqli_free_result($result);
		// Closing connection
		mysqli_close($link);
    }
    else
      {
       move_uploaded_file($_FILES["file"]["tmp_name"], "oa_doc/" .str_replace(':','=',$_GET["id"])."/". $_FILES["file"]["name"]);
	 $link = mysqli_connect('127.0.0.1:3306', 'webpub', 'zD8hVE9Gj6%+HZnNVXJf*kT')
			or die('Could not connect: ' . mysqli_error($link));
		echo 'Connected successfully';
		mysqli_select_db($link,'dev1') or die('Could not select database');
		
		// Performing SQL query
		$query = 'UPDATE oa_contact SET doc="1" where oa_email="' . $_GET["id"] . '"';
		$result = mysqli_query($link,$query) or die('Query failed: ' . mysqli_error($link));
		
		// Printing results in HTML
		// Free resultset
		mysqli_free_result($link,$result);
		// Closing connection
		mysqli_close($link);
		$uploadstatus="File uploaded successfully";
      }
    }
  }
else
  {
	 	if($_FILES["file"]["size"]>5000000){
		$uploadstatus="Invalid file. File size exceeds 5000KB limit. Please reduce image/file size.";
		}else{
		$uploadstatus="Invalid file.";
		}
  }
}
?>
<script language="javascript">
	document.f1.uploadstatus.value="<?php echo $uploadstatus;?>";
  document.f1.submit();
</script>
</body>
</html>
