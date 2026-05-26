<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<link href="../../uck.css" rel="stylesheet" type="text/css">
<title>Uploading Files ...</title>
</head>
<body>
Please wait ...
<form action="https://www.lcuck.ac.uk/filestore/?id=<?php echo $_GET["id"] ?>&pin=<?php echo $_GET["pin"] ?>" method="post" name="f1">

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


if($_GET["docdel"]=="1"){
	echo("delete");
	unlink ("ucas/" .$_GET["id"]."/". $_GET["fdoc"]);
	$uploadstatus="File deleted successfully";
}else{
	echo("pupl");
// file upload
//
//
//
//

	$fname =strtolower( $_GET["id"] . "." . getExtension($_FILES["file"]["name"]));
	if (($_FILES["file"]["type"] == "application/msword")|| ($_FILES["file"]["type"] == "application/vnd.openxmlformats-officedocument.wordprocessingml.document")|| ($_FILES["file"]["type"] == "image/pjpeg")|| ($_FILES["file"]["type"] == "image/jpeg") || ($_FILES["file"]["type"] == "application/pdf")&& ($_FILES["file"]["size"] < 5000000))
  {
  if ($_FILES["file"]["error"] > 0) {$uploadstatus= "Upload Error. Return Code: " . $_FILES["file"]["error"] ;}
  else{
    echo "Upload: " . $_FILES["file"]["name"] . "<br />";
    echo "Type: " . $_FILES["file"]["type"] . "<br />";
    echo "Size: " . ($_FILES["file"]["size"] / 1024) . " Kb<br />";
	mkdir("ucas/" . $_GET["id"],0777);
	if (file_exists("ucas/" . $_GET["id"] ."/".$_FILES["file"]["name"]))
      { ?>
<script language="javascript">
if (confirm("File already Exists. Do you want to overwrite it?")){
	}else{ 
		document.f1.uploadstatus.value="Upload Canceled";
		document.f1.submit(); 
	}
</script>
<?php	
	 move_uploaded_file($_FILES["file"]["tmp_name"], "ucas/" .$_GET["id"]."/". $_FILES["file"]["name"]);
    }
    else
      {
       move_uploaded_file($_FILES["file"]["tmp_name"], "ucas/" .$_GET["id"]."/". $_FILES["file"]["name"]);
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
